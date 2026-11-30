AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
include("STALKERNPCBaseVars.lua")

local MODEL = "models/aranha/aranha.mdl"
local HULL = Vector(18, 18, 45)
local BITE_DAMAGE = 30
local BITE_REACH_SLACK = 8
local POUNCE_DAMAGE = 35
local POUNCE_REACH = 72
local WEB_SPEED = 900
local WEB_ORIGIN_FORWARD, WEB_ORIGIN_UP = 48, 30
local WEB_MIN_RANGE, WEB_MAX_RANGE = 300, 900

ENT.PainSoundEnabled = true
ENT.PainSound.name = "Stalker.Huntsman.Pain"
ENT.PainSound.min = 1
ENT.PainSound.max = 3

ENT.DieSoundEnabled = true
ENT.DieSound.name = "Stalker.Huntsman.Die"
ENT.DieSound.min = 1
ENT.DieSound.max = 1

ENT.MeleeSoundEnabled = false

ENT.IdlingSoundEnabled = true
ENT.IdlingSound.name = "Stalker.Huntsman.Idle"
ENT.IdlingSound.min = 1
ENT.IdlingSound.max = 4

ENT.ChasingSoundEnabled = true
ENT.ChasingSound.name = "Stalker.Huntsman.Chase"
ENT.ChasingSound.min = 1
ENT.ChasingSound.max = 4
ENT.ChasingSound.chance = 20

ENT.SNPCClass = "C_MONSTER_PLAYERFOCUS"
ENT.PoachingType = "huntsmanspider"
ENT.IdleSequence = "idle"

ENT.hp = 450
ENT.hpvar = 50

ENT.FBR = 8
ENT.FBRAP = 8
ENT.BR = 20

ENT.MeleeAttackDistance = 40
ENT.MinRangeDist = 0
ENT.MaxRangeDist = 1200

ENT.CanClimb = true
ENT.ClimbSpeed = 160
ENT.ClimbDropDamage = POUNCE_DAMAGE

ENT.navigationLeapRange = 420
ENT.navigationLeapMinRange = 150
ENT.navigationLeapAimHeight = 96
ENT.navigationLeapSpeed = 1.5

-- The model has a single still sequence, so attacks are timed here and shown by the procedural legs.
ENT.Abilities = {
	{
		name = "bite",
		triggerOnly = true,
		whileClimbing = true,
		cooldown = 1.4,
		phases = {
			{duration = 0.25, method = "HuntsmanRear"},
			{duration = 0.35, method = "HuntsmanBite"},
		},
	},
	{
		name = "pounce",
		navigationLeap = "long",
		meleeRange = "outside",
		minRange = ENT.navigationLeapMinRange,
		maxRange = ENT.navigationLeapRange,
		chance = 0.4,
		cooldown = 6,
		recovery = 0.5,
		phases = {
			{duration = 0.35, method = "HuntsmanRear"},
			{duration = 0.2, leap = "long", method = "HuntsmanPounce"},
			{duration = 0, untilGrounded = true, maxDuration = 3},
		},
	},
	{
		name = "web",
		canUse = "HuntsmanCanWeb",
		meleeRange = "outside",
		minRange = WEB_MIN_RANGE,
		maxRange = WEB_MAX_RANGE,
		chance = 0.3,
		cooldown = 14,
		initialCooldown = 4,
		recovery = 0.5,
		phases = {
			{duration = 0.5, method = "HuntsmanWindUpWeb"},
			{duration = 0.4, method = "HuntsmanSpitWeb"},
		},
	},
}

function ENT:Initialize()
	self.Model = MODEL
	self:STALKERNPCInit(HULL, MOVETYPE_STEP)
	self:SetBloodColor(BLOOD_COLOR_YELLOW)
	self:SetSkin(0)

	self:SetHealth(self.hp + math.random(-self.hpvar, self.hpvar))
	self:SetMaxHealth(self:Health())
end

-- The base calls this when the enemy is in reach; the bite replaces its sequence-timed melee.
function ENT:STALKERNPCMeleePlay()
	self:STALKERNPCTriggerAbility("bite")
end

local function rear(actor, seconds)
	actor:SetNW2Float("cotzLegReachUntil", CurTime() + seconds)
end

function ENT:HuntsmanRear()
	rear(self, 0.55)
	self:EmitSound("Stalker.Huntsman.Melee" .. math.random(1, 3))
end

function ENT:HuntsmanBite(enemy)
	if not enemy or not self:Visible(enemy)
		or self:STALKERNPCEnemyInMeleeRange(enemy, 0, self.MeleeAttackDistance + BITE_REACH_SLACK) ~= 2 then
		self:EmitSound("Stalker.Dog.Miss1")
		return
	end

	local info = DamageInfo()
	info:SetDamage(BITE_DAMAGE)
	info:SetDamageType(DMG_SLASH)
	info:SetAttacker(self)
	info:SetInflictor(self)
	info:SetDamagePosition(enemy:WorldSpaceCenter())
	enemy:TakeDamageInfo(info)
	self:EmitSound("Stalker.Claw.Hit")
	if enemy:IsPlayer() then enemy:ViewPunch(Angle(math.random(-8, 8), math.random(-8, 8), 0)) end
end

function ENT:HuntsmanPounce(enemy)
	self:STALKERNPCStartPounce(enemy, POUNCE_DAMAGE, POUNCE_REACH)
end

function ENT:HuntsmanCanWeb(enemy)
	return enemy:IsPlayer() and not self.cotzUnreachableRecovery
		and enemy:GetNW2Float("cotzWebbedUntil", 0) <= CurTime()
end

function ENT:HuntsmanWindUpWeb(enemy)
	rear(self, 0.7)
	self:EmitSound("Stalker.Huntsman.Chase" .. math.random(3, 4))
	if enemy then self:SetAngles(Angle(0, (enemy:GetPos() - self:GetPos()):Angle().y, 0)) end
end

function ENT:HuntsmanSpitWeb(enemy)
	if not enemy or not self:Visible(enemy) then return end

	local origin = self:GetPos() + self:GetForward() * WEB_ORIGIN_FORWARD + Vector(0, 0, WEB_ORIGIN_UP)
	local web = ents.Create("ent_huntsman_web")
	if not IsValid(web) then return end
	web:SetPos(origin)
	web:SetAngles((self:STALKERNPCPredictAim(enemy, origin, WEB_SPEED) - origin):Angle())
	web.Speed = WEB_SPEED
	web:SetOwner(self)
	web:Spawn()
	self:EmitSound("npc/antlion_grub/agrub_squish3.wav")
end
