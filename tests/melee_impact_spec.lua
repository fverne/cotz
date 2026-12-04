local postDamage
SERVER = true
SWEP = {}
AddCSLuaFile = function() end
Vector = function(x, y, z) return {x, y, z} end
game = {SinglePlayer = function() return false end}
bit = {bor = function() return 0 end}
hook = {Add = function(event, _, callback)
	assert(event == "PostEntityTakeDamage")
	postDamage = callback
end}
IsValid = function(entity) return entity ~= nil end

for i, material in ipairs({
	"FLESH", "BLOODYFLESH", "ALIENFLESH", "ANTLION", "METAL", "GRATE", "VENT",
	"COMPUTER", "WOOD", "GLASS", "SAND", "DIRT",
}) do
	_G["MAT_" .. material] = i
end

dofile("lua/weapons/cw_cotz_melee_base/shared.lua")

local owner = {}
local blood, decals = 0, 0
function SWEP:GetOwner() return owner end
function SWEP:GetMeleeHitSounds() return {} end
function SWEP:createBloodEffect() blood = blood + 1 end
function SWEP:FireImpactBullet(_, living)
	assert(living)
	decals = decals + 1
end
function SWEP:getDealtDamage() return 10 end
SWEP.DamageForce = 0

local damageMethods = {}
function damageMethods:SetDamage(amount) self.amount = amount end
function damageMethods:GetDamage() return self.amount end
function damageMethods:SetInflictor(inflictor) self.inflictor = inflictor end
function damageMethods:GetInflictor() return self.inflictor end
function damageMethods:SetAttacker() end
function damageMethods:SetDamageType() end
function damageMethods:SetDamagePosition() end
function damageMethods:SetDamageForce() end
DamageInfo = function() return setmetatable({}, {__index = damageMethods}) end

local target = {}
function target:IsPlayer() return true end
function target:TakeDamageInfo(damage)
	if self.cancel then return end

	damage:SetDamage(self.damageAfterScaling)
	postDamage(self, damage, self.wasDamageTaken)
end

local trace = {Entity = target, Normal = 1}
target.cancel = true
SWEP:ApplyMeleeHit(trace)
assert(blood == 0 and decals == 0, "cancelled damage leaves no blood or decal")

target.cancel = false
target.damageAfterScaling, target.wasDamageTaken = 0, true
SWEP:ApplyMeleeHit(trace)
assert(blood == 0 and decals == 0, "damage scaled to zero leaves no blood or decal")

target.damageAfterScaling, target.wasDamageTaken = 10, false
SWEP:ApplyMeleeHit(trace)
assert(blood == 0 and decals == 0, "rejected damage leaves no blood or decal")

SERVER = false
target.wasDamageTaken = true
SWEP:ApplyMeleeHit(trace)
assert(blood == 0 and decals == 0, "client prediction leaves no blood or decal")

SERVER = true
SWEP:ApplyMeleeHit(trace)
assert(blood == 1 and decals == 1, "confirmed damage produces blood and a decal once")
