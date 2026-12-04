-- COTZ melee base, built on Spy's cw_melee_base. Primary fire is the only attack input: a tap releases the
-- quick (primary) attack, and holding it past ChargeWindow winds up the heavy (secondary) attack, which is
-- released with the button. Viewmodels with charge_begin and charge_loop animations play them while the swing
-- is held; others hold their slash_secondary animation ChargeHoldTime into the sequence until release.
AddCSLuaFile()

SWEP.Base = "cw_melee_base"
SWEP.PrintName = "COTZ melee base"
SWEP.Spawnable = false
SWEP.AdminSpawnable = false
SWEP.IsMelee = true

-- cw_base reads these on every weapon but does not default them.
SWEP.ClumpSpread = 0
SWEP.SpreadPerShot = 0
SWEP.SpreadCooldown = 0.25
SWEP.Recoil = 0
SWEP.Damage = 0
SWEP.FireDelay = 1
SWEP.ZoomAmount = 20
SWEP.IronsightPos = Vector(0, 0, 0)
SWEP.IronsightAng = Vector(0, 0, 0)
SWEP.SprintPos = Vector(0, 0, 0)
SWEP.SprintAng = Vector(0, 0, 0)

-- No magazine, as on the TFA, Anomaly and GAMMA melee weapons this base replaced.
SWEP.Primary = {ClipSize = -1, DefaultClip = -1, Automatic = true, Ammo = ""}

SWEP.AimingEnabled = false
SWEP.CanRestOnObjects = false
SWEP.FireSound = false
SWEP.FireSoundSuppressed = false
SWEP.Shell = false
SWEP.UseHands = true
SWEP.DrawTraditionalWorldModel = false

SWEP.ChargeWindow = 0.3
SWEP.ChargeHoldTime = 0.25

SWEP.PrimaryAttackDamageType = DMG_SLASH
SWEP.SecondaryAttackDamageType = DMG_SLASH
SWEP.PrimaryAttackDamageWindow = 0.1
SWEP.SecondaryAttackDamageWindow = 0.1

-- cw_melee_base rotates these with the view, which turns them into invalid boxes at most angles; this base
-- traces them unrotated.
SWEP.PrimaryHitAABB = {Vector(-10, -10, -10), Vector(10, 10, 10)}
SWEP.SecondaryHitAABB = {Vector(-10, -10, -10), Vector(10, 10, 10)}

-- Flesh hits use the attack's own list, then PlayerHitSounds. World hits use MaterialHitSounds by surface
-- material (an empty list is silent), then MiscHitSounds.
SWEP.MaterialHitSounds = {}

local SP = game.SinglePlayer()

local CHARGE_IDLE = 0
local CHARGE_PRESSED = 1
local CHARGE_WINDING = 2
local CHARGE_HELD = 3

local MIN_SWING_STAMINA = 20
local MIN_LOOP_TIME = 0.1
-- Covers the hit hull's half-diagonal, so the decal trace reaches the surface the hull touched.
local SURFACE_DECAL_REACH = 24
local DEFAULT_BLUNT_DECAL = "Impact.Concrete"
local IMPACT_BULLET_SLACK = 20

local FLESH_MATERIALS = {
	[MAT_FLESH] = true,
	[MAT_BLOODYFLESH] = true,
	[MAT_ALIENFLESH] = true,
	[MAT_ANTLION] = true,
}

-- Blunt hits mark surfaces like the TFA melee base's bullet path did; blades use ImpactDecal.
local MATERIAL_DECALS = {
	[MAT_METAL] = "Impact.Metal",
	[MAT_GRATE] = "Impact.Metal",
	[MAT_VENT] = "Impact.Metal",
	[MAT_COMPUTER] = "Impact.Metal",
	[MAT_WOOD] = "Impact.Wood",
	[MAT_GLASS] = "Impact.Glass",
	[MAT_SAND] = "Impact.Sand",
	[MAT_DIRT] = "Impact.Sand",
}

local AIM_TRACE_MASK = bit.bor(MASK_SHOT, CONTENTS_GRATE)
local hitTrace = {}
local impactBullet = {Damage = 0, Force = 0, Tracer = 0, Num = 1, Spread = Vector(0, 0, 0)}
local EFFECTS_ONLY = {effects = true, damage = false}
local pendingLivingHits = {}

-- Living targets take melee damage from DamageMeleeTarget; their impact bullet only places the model decal.
local function effectsOnly()
	return EFFECTS_ONLY
end

if SERVER then
	hook.Add("PostEntityTakeDamage", "cotz/melee/confirm-impact", function(entity, damage, wasDamageTaken)
		if not wasDamageTaken or damage:GetDamage() <= 0 then return end

		local hit = pendingLivingHits[damage:GetInflictor()]
		if hit and hit.entity == entity then
			hit.dealtDamage = true
		end
	end)
end

-- Animations, sounds and swing bookkeeping run once per command: on the server, and in the client's first
-- prediction pass. Single-player clients do not predict; the server's sendWeaponAnim drives them.
local function isEffectPass()
	return IsFirstTimePredicted() and not (SP and CLIENT)
end

function SWEP:SetupDataTables()
	baseclass.Get("cw_base").SetupDataTables(self)

	-- cw_base uses Int 0-1 and Float 0, 4 and 5. MeleeChargeTime is the press time while pressed, and
	-- otherwise when the current charge animation ends.
	self:NetworkVar("Int", 2, "MeleeCharge")
	self:NetworkVar("Float", 6, "MeleeChargeTime")
end

function SWEP:IndividualInitialize()
	if SERVER then
		self:SetWeaponWear(100)
	end
end

function SWEP:Deploy()
	self:ResetMeleeAttack()
	local deployed = baseclass.Get("cw_base").Deploy(self)
	if isEffectPass() then
		self.meleeIdleAt = CurTime() + self:GetDeployTime() / self.DrawSpeed
	end

	return deployed
end

function SWEP:Holster(weapon)
	self:ResetMeleeAttack()

	return baseclass.Get("cw_base").Holster(self, weapon)
end

function SWEP:Reload()
end

function SWEP:ResetMeleeAttack()
	self:SetMeleeCharge(CHARGE_IDLE)
	self:EndMeleeAttack()
	self.meleeIdleAt = nil
end

function SWEP:EndMeleeAttack()
	self.attackDamageTime = nil
	-- The stamina refund belongs to the swing that spent it; the suits melee perk takes it on a hit.
	self.cotzSwingStamina = nil
end

function SWEP:HasSwingStamina()
	if not (ix and ix.plugin.Get("stm")) then return true end

	return self:GetOwner():GetLocalVar("stm", 0) >= MIN_SWING_STAMINA
end

function SWEP:SpendSwingStamina()
	self.cotzSwingStamina = nil
	if not (ix and ix.plugin.Get("stm")) then return end

	local staminaUse = ix.config.Get("punchStamina")
	self:GetOwner():ConsumeStamina(staminaUse)
	self.cotzSwingStamina = staminaUse
end

function SWEP:HasChargeAnimations()
	return self.Animations.charge_begin ~= nil and self.Animations.charge_loop ~= nil
end

function SWEP:GetMeleeSequence(animation)
	local sequence = self.Animations[animation]

	return istable(sequence) and sequence[1] or sequence
end

-- The engine viewmodel carries the same model as CW's clientside one, so both realms read the same timings.
function SWEP:GetMeleeSequenceDuration(animation)
	local sequence = self:GetMeleeSequence(animation)
	local viewModel = self:GetOwner():GetViewModel()
	if not sequence or not IsValid(viewModel) then return 0 end

	local sequenceID = viewModel:LookupSequence(sequence)
	if sequenceID < 0 then return 0 end

	return viewModel:SequenceDuration(sequenceID)
end

function SWEP:GetHoldCycle()
	local duration = self:GetMeleeSequenceDuration("slash_secondary")
	if duration <= 0 then return 0 end

	return math.min(self.ChargeHoldTime / duration, 1)
end

function SWEP:PlayMeleeAnimation(animation, cycle)
	cycle = cycle or 0
	self:sendWeaponAnim(animation, 1, cycle)
	self.meleeIdleAt = CurTime() + self:GetMeleeSequenceDuration(animation) * (1 - cycle)
end

-- playAnim skips sound tables when a sequence starts part-way through, so a held swing's sounds are scheduled
-- here, from its release.
function SWEP:ResumeMeleeSounds(animation)
	local sounds = self.Sounds[self:GetMeleeSequence(animation)]
	if not sounds then return end

	self.CurSoundTable = sounds
	self.CurSoundEntry = 1
	self.SoundTime = CurTime() - self.ChargeHoldTime
	self.SoundSpeed = 1
end

function SWEP:PrimaryAttack()
	if self:GetMeleeCharge() ~= CHARGE_IDLE or not self:canAttack() then return end
	if not self:HasSwingStamina() then return end

	self:SetMeleeCharge(CHARGE_PRESSED)
	self:SetMeleeChargeTime(CurTime())
end

function SWEP:SecondaryAttack()
end

function SWEP:IndividualThink()
	if SP and CLIENT then return end

	self:ThinkMeleeCharge()
	self:ThinkMeleeHit()
	self:ThinkMeleeIdle()
end

function SWEP:ThinkMeleeCharge()
	local charge = self:GetMeleeCharge()
	if charge == CHARGE_IDLE then return end

	if not self:canFireWeapon(3) then
		self:CancelMeleeCharge()
		return
	end

	local held = self:GetOwner():KeyDown(IN_ATTACK)
	local now = CurTime()
	if charge == CHARGE_PRESSED then
		if not held then
			self:ReleaseMeleeAttack(false)
		elseif now - self:GetMeleeChargeTime() >= self.ChargeWindow then
			self:BeginMeleeWindup()
		end
	elseif charge == CHARGE_WINDING then
		-- As with the TFA melee base, letting go during the windup releases the swing once it is wound up.
		if now >= self:GetMeleeChargeTime() then
			self:HoldMeleeWindup()
		end
	elseif not held then
		self:ReleaseMeleeAttack(true)
	elseif self:HasChargeAnimations() and now >= self:GetMeleeChargeTime() then
		self:LoopMeleeCharge()
	end
end

function SWEP:CancelMeleeCharge()
	self:SetMeleeCharge(CHARGE_IDLE)
	if isEffectPass() and self.Animations.idle then
		self:sendWeaponAnim("idle")
	end
end

function SWEP:BeginMeleeWindup()
	self:SetMeleeCharge(CHARGE_WINDING)
	if self:HasChargeAnimations() then
		self:SetMeleeChargeTime(CurTime() + self:GetMeleeSequenceDuration("charge_begin"))
		if isEffectPass() then
			self:PlayMeleeAnimation("charge_begin")
		end

		return
	end

	self:SetMeleeChargeTime(CurTime() + self.ChargeHoldTime)
	if not isEffectPass() then return end

	self:PlayMeleeAnimation("slash_secondary")
	self:removeCurSoundTable()
end

-- Without charge animations, the client's HoldMeleeWindupPose stops the viewmodel on the hold frame.
function SWEP:HoldMeleeWindup()
	self:SetMeleeCharge(CHARGE_HELD)
	self:SetMeleeChargeTime(CurTime())
end

function SWEP:LoopMeleeCharge()
	local duration = math.max(self:GetMeleeSequenceDuration("charge_loop"), MIN_LOOP_TIME)
	self:SetMeleeChargeTime(CurTime() + duration)
	if isEffectPass() then
		self:sendWeaponAnim("charge_loop")
	end
end

function SWEP:ReleaseMeleeAttack(heavy)
	self:SetMeleeCharge(CHARGE_IDLE)

	local prefix = heavy and "Secondary" or "Primary"
	local recovery = CurTime() + self[prefix .. "AttackDelay"]
	self:SetNextPrimaryFire(recovery)
	self:SetNextSecondaryFire(recovery)
	self.ReloadWait = recovery
	if not isEffectPass() then return end

	if SERVER then
		self:SpendSwingStamina()
	end

	local resumed = heavy and not self:HasChargeAnimations()
	local cycle = resumed and self:GetHoldCycle() or 0
	local impactTime = self[prefix .. "AttackImpactTime"]
	if resumed then
		impactTime = math.max(impactTime - self.ChargeHoldTime, 0)
	end

	self:beginAttack(impactTime, self[prefix .. "AttackDamageWindow"], self[prefix .. "AttackDamage"],
		self[prefix .. "AttackRange"], self[prefix .. "HitAABB"])
	self.attackDamageType = self[prefix .. "AttackDamageType"]
	self.attackHitSounds = self[prefix .. "AttackHitSounds"] or self.PlayerHitSounds

	local animation = heavy and "slash_secondary" or "slash_primary"
	self:PlayMeleeAnimation(animation, cycle)
	if resumed then
		self:ResumeMeleeSounds(animation)
	end

	self:GetOwner():SetAnimation(PLAYER_ATTACK1)
end

function SWEP:ThinkMeleeIdle()
	local idleAt = self.meleeIdleAt
	if not idleAt or CurTime() < idleAt or not isEffectPass() then return end

	self.meleeIdleAt = nil
	if self:GetMeleeCharge() ~= CHARGE_IDLE or not self.Animations.idle then return end

	self:sendWeaponAnim("idle")
end

function SWEP:ThinkMeleeHit()
	local impactAt = self.attackDamageTime
	if not impactAt or not isEffectPass() then return end

	local now = CurTime()
	if now < impactAt then return end

	if now > impactAt + self.attackDamageTimeWindow then
		self:EndMeleeAttack()
		return
	end

	local trace = self:TraceMeleeHit()
	if not trace.Hit or trace.HitSky then return end

	self:ApplyMeleeHit(trace)
	self:EndMeleeAttack()
end

function SWEP:TraceMeleeHit()
	local owner = self:GetOwner()
	local start = owner:GetShootPos()
	hitTrace.start = start
	hitTrace.endpos = start + owner:GetAimVector() * self.attackRange
	hitTrace.mins = self.attackAABB[1]
	hitTrace.maxs = self.attackAABB[2]
	hitTrace.filter = owner

	if SERVER then
		owner:LagCompensation(true)
	end

	-- A wide swing can clip a table edge before reaching the prop under the crosshair.
	hitTrace.mask = AIM_TRACE_MASK
	local trace = util.TraceLine(hitTrace)
	if not trace.Hit then
		hitTrace.mask = MASK_SHOT_HULL
		trace = util.TraceHull(hitTrace)
	end

	if SERVER then
		owner:LagCompensation(false)
	end

	return trace
end

function SWEP:GetMeleeHitSounds(trace, living)
	local entity = trace.Entity
	local npcSounds = living and entity:IsNPC() and self.NPCHitSounds[entity:GetClass()]
	if npcSounds then return npcSounds end
	if living or FLESH_MATERIALS[trace.MatType] then return self.attackHitSounds end

	return self.MaterialHitSounds[trace.MatType] or self.MiscHitSounds
end

function SWEP:ApplyMeleeHit(trace)
	local entity = trace.Entity
	local living = IsValid(entity) and (entity:IsPlayer() or entity:IsNPC() or entity:IsNextBot())
	local sounds = self:GetMeleeHitSounds(trace, living)
	if #sounds > 0 then
		self:emitSoundFromList(sounds)
	end

	if living then
		if SERVER then
			self:DamageMeleeTarget(entity, trace, true)
		end

		return
	elseif IsValid(entity) then
		self:FireImpactBullet(trace, false)
	elseif SERVER then
		self:LeaveMeleeDecal(trace)
	end

	if SERVER and IsValid(entity) then
		self:DamageMeleeTarget(entity, trace, false)
	end
end

-- Bullet impacts give entity hits the engine's material decals, including studio-model decals on NPCs.
function SWEP:FireImpactBullet(trace, living)
	impactBullet.Src = trace.StartPos
	impactBullet.Dir = trace.Normal
	impactBullet.Distance = self.attackRange + IMPACT_BULLET_SLACK
	impactBullet.Callback = living and effectsOnly or nil
	self:GetOwner():FireBullets(impactBullet)
end

-- World hits get their decal from the server, so every player sees it. A hull trace stops with its centre
-- short of the surface it touched, so the decal trace reaches past HitPos.
function SWEP:LeaveMeleeDecal(trace)
	local decal = self.attackDamageType == DMG_SLASH and self.ImpactDecal
		or MATERIAL_DECALS[trace.MatType] or DEFAULT_BLUNT_DECAL
	util.Decal(decal, trace.HitPos + trace.HitNormal, trace.HitPos - trace.HitNormal * SURFACE_DECAL_REACH,
		self:GetOwner())
end

function SWEP:DamageMeleeTarget(entity, trace, living)
	local damage = DamageInfo()
	damage:SetDamage(self:getDealtDamage(entity))
	damage:SetAttacker(self:GetOwner())
	damage:SetInflictor(self)
	damage:SetDamageType(self.attackDamageType)
	damage:SetDamagePosition(trace.HitPos)
	if living then
		damage:SetDamageForce(trace.Normal * self.DamageForce)
		local hit = {entity = entity}
		local previousHit = pendingLivingHits[self]
		pendingLivingHits[self] = hit
		entity:TakeDamageInfo(damage)
		pendingLivingHits[self] = previousHit

		if hit.dealtDamage then
			self:createBloodEffect(entity, trace)
			self:FireImpactBullet(trace, true)
		end

		return
	end

	entity:TakeDamageInfo(damage)

	local physics = entity:GetPhysicsObject()
	if IsValid(physics) then
		physics:AddVelocity(trace.Normal * self.PushVelocity)
	end
end

-- The NMRiH ports' damage multiplier now applies to every melee weapon on this base.
function SWEP:getDealtDamage(entity)
	local damage = baseclass.Get("cw_melee_base").getDealtDamage(self, entity)
	local multiplier = GetConVar("sv_tfa_nmrih_melee_multiplier")
	if not multiplier then return damage end

	return damage * multiplier:GetFloat()
end

if CLIENT then
	-- Plays the windup at normal speed and stops it on the frame that would pass ChargeHoldTime, so it reaches
	-- the hold pose without overshooting or waiting for the next tick.
	function SWEP:HoldMeleeWindupPose()
		local charge = self:GetMeleeCharge()
		if charge ~= CHARGE_WINDING and charge ~= CHARGE_HELD then return end
		if self:HasChargeAnimations() then return end

		local viewModel = self.CW_VM
		if not IsValid(viewModel) or viewModel:GetPlaybackRate() == 0 then return end

		local windup = viewModel:LookupSequence(self:GetMeleeSequence("slash_secondary"))
		local duration = viewModel:SequenceDuration()
		if viewModel:GetSequence() ~= windup or duration <= 0 then return end

		local holdCycle = math.min(self.ChargeHoldTime / duration, 1)
		local nextCycle = viewModel:GetCycle() + FrameTime() * viewModel:GetPlaybackRate() / duration
		if nextCycle < holdCycle then return end

		viewModel:SetCycle(holdCycle)
		viewModel:SetPlaybackRate(0)
	end

	function SWEP:drawViewModel()
		self:HoldMeleeWindupPose()
		baseclass.Get("cw_base").drawViewModel(self)
	end

	-- cw_melee_base draws its spread circle as a crosshair; COTZ melee weapons keep the shared CW HUD.
	function SWEP:DrawHUD()
		baseclass.Get("cw_base").DrawHUD(self)
	end
end
