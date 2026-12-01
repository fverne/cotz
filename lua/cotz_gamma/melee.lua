-- Shared setup for generated GAMMA melee SWEPs. The swing follows cw_anomaly_melee_base: a delayed,
-- lag-compensated hull trace validated against the owner and character that started it.
AddCSLuaFile("cotz_gamma/extra_ports.lua")

local EXTRA_PORTS = include("cotz_gamma/extra_ports.lua")

local HULL_MIN = Vector(-10, -10, -10)
local HULL_MAX = Vector(10, 10, 10)
local HIT_SOUND = "weapons/flaymi/stalker/anomaly/axe/hurt4.wav"
local WORLD_HIT_SOUND = "weapons/flaymi/stalker/anomaly/axe/impact_wpn_large_asphalt2.wav"

return function(weapon, config)
	local soundPath = "cotz/gamma/" .. config.slug .. "/"
	local soundName = "COTZ_GAMMA_" .. string.upper(config.slug) .. "_"

	for field, value in pairs(config.tuning) do
		weapon[field] = value
	end
	weapon.Base = "cw_base"
	weapon.PrintName = config.name
	weapon.Author = config.author
	weapon.Category = EXTRA_PORTS[config.slug] and "GAMMA Weapons (Extra Ports)" or "GAMMA Weapons"
	weapon.Spawnable = true
	weapon.AdminOnly = true
	weapon.Primary = {ClipSize = -1, DefaultClip = -1, Automatic = false, Ammo = ""}
	weapon.FireModes = {"semi"}
	weapon.ViewModel = "models/cotz/gamma/view/" .. config.slug .. ".mdl"
	weapon.WorldModel = "models/cotz/gamma/world/" .. config.slug .. ".mdl"
	weapon.ViewModelFOV = config.fov
	weapon.AimViewModelFOV = config.fov
	weapon.ViewModelFlip = false
	weapon.UseHands = true
	-- The viewmodel animates GAMMA's hand rig, so cotz_gamma_pm swaps in the matching c_hands.
	weapon.CotzGammaHands = true
	weapon.AimingEnabled = false
	weapon.CanCustomize = false
	weapon.CanRestOnObjects = false
	weapon.SprintingEnabled = true
	weapon.IsMelee = true
	weapon.FireSound = false
	weapon.FireSoundSuppressed = false
	weapon.Shell = false
	weapon.DeployTime = config.deploy
	weapon.HolsterTime = config.holster
	weapon.Animations = table.Copy(config.animations)
	weapon.Attachments = {}
	weapon.MeleeAttacks = config.attacks

	weapon.Sounds = {}
	for _, name in ipairs(config.cues) do
		local cue = soundName .. string.upper(name)
		CustomizableWeaponry:addReloadSound(cue, soundPath .. name .. ".wav")
		weapon.Sounds[name] = {{time = 0, sound = cue}}
	end

	function weapon:Initialize()
		baseclass.Get("cw_base").Initialize(self)
		if SERVER then
			self:SetWeaponWear(100)
		end
	end

	function weapon:Reload()
	end

	function weapon:StartGammaSwing(secondary)
		if CurTime() < self:GetNextPrimaryFire() or self.GammaSwing then return end
		if not self:canFireWeapon(1) or not self:canFireWeapon(2) or not self:canFireWeapon(3) then return end

		local owner = self:GetOwner()
		if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() then return end

		local attack = secondary and self.MeleeAttacks.secondary or self.MeleeAttacks.primary
		local readyAt = CurTime() + math.max(attack.duration, attack.Delay)
		self:SetNextPrimaryFire(readyAt)
		self:SetNextSecondaryFire(readyAt)

		if IsFirstTimePredicted() then
			self:sendWeaponAnim(secondary and "stab" or "fire")
		end

		if SERVER then
			owner:SetAnimation(PLAYER_ATTACK1)
			self.GammaSwing = {
				at = CurTime() + attack.Delay,
				owner = owner,
				character = owner.GetCharacter and owner:GetCharacter(),
				attack = attack,
			}
		end
	end

	function weapon:PrimaryAttack()
		self:StartGammaSwing(false)
	end

	function weapon:SecondaryAttack()
		self:StartGammaSwing(true)
	end

	function weapon:IndividualThink()
		local swing = self.GammaSwing
		if not SERVER or not swing or CurTime() < swing.at then return end

		self.GammaSwing = nil
		local owner = self:GetOwner()
		if not IsValid(owner) or owner ~= swing.owner or not owner:Alive() or owner:GetActiveWeapon() ~= self then
			return
		end
		if owner.GetCharacter and owner:GetCharacter() ~= swing.character then return end

		owner:LagCompensation(true)
		local trace = util.TraceHull({
			start = owner:GetShootPos(),
			endpos = owner:GetShootPos() + owner:GetAimVector() * swing.attack.Length,
			filter = owner,
			mins = HULL_MIN,
			maxs = HULL_MAX,
			mask = MASK_SHOT_HULL,
		})
		owner:LagCompensation(false)
		if not trace.Hit then return end

		local flesh = trace.MatType == MAT_FLESH or trace.MatType == MAT_BLOODYFLESH
		self:EmitSound(flesh and HIT_SOUND or WORLD_HIT_SOUND)
		if not IsValid(trace.Entity) then return end

		local damage = DamageInfo()
		damage:SetAttacker(owner)
		damage:SetInflictor(self)
		damage:SetDamage(swing.attack.Damage)
		damage:SetDamageType(DMG_SLASH)
		damage:SetDamagePosition(trace.HitPos)
		damage:SetDamageForce(owner:GetAimVector() * swing.attack.Damage)
		trace.Entity:TakeDamageInfo(damage)
	end

	if CLIENT then
		weapon.DrawTraditionalWorldModel = false
		weapon.WM = weapon.WorldModel
		weapon.WMPos = config.holdPos
		weapon.WMAng = config.holdAng
		weapon.ViewModelMovementScale = 0.8
	end
end
