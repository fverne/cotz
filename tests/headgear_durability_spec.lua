-- Run from the addon root: luatex --luaonly tests/headgear_durability_spec.lua
local checks = 0
local function check(condition, message)
	checks = checks + 1
	assert(condition, message)
end

local function readSource(path)
	local file = assert(io.open(path))
	local source = file:read("*a")
	file:close()

	return source
end

local function loadMethod(path, signature, environment)
	local source = readSource(path)
	local first = assert(source:find(signature, 1, true))
	local last = assert(source:find("\nend", first, true)) + 3
	local method = source:sub(first, last):gsub("!=", "~="):gsub("!", "not ")
	assert(load(method, "@" .. path, "t", environment))()
end

SERVER = true
hook = {Run = function() end}
math.Clamp = function(value, minimum, maximum) return math.max(minimum, math.min(maximum, value)) end
IsValid = function(value) return type(value) == "table" and not value.invalid end
local damageNames = {
	"BULLET", "SLASH", "CLUB", "CRUSH", "FALL", "SHOCK", "BURN", "ACID", "BLAST", "DROWN",
	"POISON", "NERVEGAS", "SLOWBURN", "RADIATION", "SONIC", "AIRBOAT",
}
DMG_GENERIC = 0
for index, name in ipairs(damageNames) do _G["DMG_" .. name] = 2 ^ (index - 1) end
ix = {util = {GetMaterial = function() end}, temp = {Corpses = {}}}
PLUGIN = {}
dofile("gamemodes/ix_cotz/plugins/suits/sv_filters.lua")
dofile("gamemodes/ix_cotz/plugins/suits/sh_resistances.lua")
dofile("gamemodes/ix_cotz/plugins/suits/sh_durability.lua")
ITEM = {}
local gearPath = "gamemodes/ix_cotz/schema/items/base/sh_gear.lua"
local gearSource = readSource(gearPath)
local prefixEnd = assert(gearSource:find("ITEM.miscSlots", 1, true)) - 1
assert(load(gearSource:sub(1, prefixEnd), "@gear/base", "t", _G))()
for _, method in ipairs({"getBR", "getFBR", "getRadProt"}) do
	loadMethod(gearPath, "function ITEM:" .. method .. "(", _G)
end
ITEM.__index = ITEM
function ITEM:GetData(key, default)
	local value = self.data[key]
	if value == nil then return default end

	return value
end
function ITEM:SetData(key, value) self.data[key] = value end
local function gear(flags, durability)
	flags.data = {equip = true, durability = durability}

	return setmetatable(flags, ITEM)
end

local helmet = gear({isHelmet = true, br = 0.2, fbr = 4, radProt = 0.5}, 100)
local mask = gear({isGasmask = true}, 100)
local combined = gear({isHelmet = true, isGasmask = true}, 100)
local suit = gear({isBodyArmor = true, isHelmet = true}, 100)
local backpack = gear({isBackpack = true}, 100)
local spare = gear({isHelmet = true}, 100)
spare.data.equip = false
local unlimited = gear({isHelmet = true}, 100)
unlimited.data.unlimitedDurability = true
local items = {helmet, mask, combined, suit, backpack, spare, unlimited}
local inventory = {GetItems = function() return items end}
local character = {
	GetInventory = function() return inventory end,
	GetData = function(_, _, default) return default end,
}
local client = {
	Alive = function() return true end,
	GetCharacter = function() return character end,
	RecalculateResistances = function(self) self.recalculations = (self.recalculations or 0) + 1 end,
	IsPlayer = function() return true end,
	GetLocalVar = function(_, _, default) return default end,
	GetNWFloat = function() return 1 end,
	GetNWInt = function() return 0 end,
	getPercentageRadResist = function() return 1 end,
	getFlatRadResist = function() return 0 end,
}
local world = {IsPlayer = function() return false end, IsNPC = function() return false end}
local function hit(damageType, amount, attacker)
	local info = {damageType = damageType, damage = amount}
	function info:IsDamageType(flag) return math.floor(self.damageType / flag) % 2 == 1 end
	function info:GetDamageType() return self.damageType end
	function info:GetDamage() return self.damage end
	function info:GetAttacker() return attacker or world end
	function info:GetDamageCustom() return 0 end
	ix.util.DamageHeadgear(client, info)
end

for _, damageType in ipairs({DMG_BULLET, DMG_SLASH, DMG_CLUB, DMG_GENERIC}) do
	hit(damageType, 100, client)
end
check(helmet.data.durability == 99 and mask.data.durability == 99, "Combat wears helmets and masks slowly")
check(combined.data.durability == 99, "Combined headgear wears once per hit")
check(suit.data.durability == 100 and backpack.data.durability == 100, "Other equipment is unaffected")
check(spare.data.durability == 100 and unlimited.data.durability == 100, "Only vulnerable equipped gear wears")
for _, damageType in ipairs({DMG_BURN, DMG_ACID, DMG_SONIC, DMG_AIRBOAT}) do
	hit(damageType, 100)
end
check(helmet.data.durability == 95, "Environmental damage wears headgear faster")
hit(DMG_RADIATION, 100)
hit(DMG_RADIATION + DMG_BURN, 100)
check(helmet.data.durability == 95 and mask.data.durability == 95, "Radiation never wears headgear")
hit(DMG_SHOCK + DMG_BURN, 100)
check(helmet.data.durability == 94, "Combined environmental flags wear only once")
hit(DMG_FALL, 100)
hit(DMG_FALL + DMG_BURN, 100)
hit(DMG_BULLET, 0)
hit(DMG_BULLET, -100)
check(helmet.data.durability == 94, "Falling and nonpositive damage do not wear gear")
hit(DMG_GENERIC, 100, client)
check(helmet.data.durability == 93.75, "Generic punches use combat wear")
hit(DMG_GENERIC, 100)
check(helmet.data.durability == 92.75, "Generic environmental effects use environmental wear")
ix.temp.Corpses[client] = {}
hit(DMG_BULLET, 100)
check(helmet.data.durability == 92.75, "Protected corpses do not wear headgear")
ix.temp.Corpses[client] = nil
helmet.data.durability = nil
hit(DMG_BULLET, 100)
check(helmet.data.durability == 99.75, "Existing gear without condition starts at full durability")
helmet.data.durability = 40
check(helmet:GetDurabilityScale() == 0.5, "Protection scales below 80 percent")
check(helmet:getBR() == 0.1 and helmet:getFBR() == 2, "Tooltip ballistic values scale with condition")
check(helmet:getRadProt() == 0.25, "Radiation protection scales with condition")
hit(DMG_BURN, 100000)
check(helmet.data.durability == 0 and helmet:getBR() == 0, "Broken headgear gives no protection")
helmet.data.durability = 100
check(helmet:GetDurabilityScale() == 1 and helmet.canRepair, "Repairs restore full protection")
check(backpack:GetDurabilityScale() == 1, "Other gear keeps its original protection")
check(client.recalculations > 0, "Wear refreshes cached player resistances")

local playerMeta = {}
FindMetaTable = function() return playerMeta end
ix.util.Include = function() end
ix.config = {Add = function() end, Get = function(_, default) return default end}
PLUGIN = {}
local suitsPath = "gamemodes/ix_cotz/plugins/suits/sh_plugin.lua"
local suitsSource = readSource(suitsPath)
suitsSource = suitsSource:gsub("!=", "~="):gsub("!", "not ")
assert(load(suitsSource, "@" .. suitsPath, "t", _G))()
-- The Looted melee perk lives in sv_meleeperk.lua and is covered by suit_variants_spec.
PLUGIN.ApplyMeleePerk = function() end
client.GetNWFloat = function() return 1 end
client.GetNWInt = function() return 0 end
client.getEquippedBodyArmor = function() return nil end
local saved = helmet.data.durability
local blocked = {
	GetAttacker = function()
		return {IsPlayer = function() return true end, GetLocalVar = function(_, _, default) return default end}
	end,
	SetDamage = function() end,
}
PLUGIN:EntityTakeDamage(client, blocked)
check(helmet.data.durability == saved, "Disabled PVP cannot wear equipment")
-- Area artifacts such as Flash and Moonlight spare players this rule protects.
local function arenaPlayer(inArena)
	return {GetLocalVar = function(_, key, default) if key == "inArena" then return inArena end return default end}
end
local outsider, fighter, rival = arenaPlayer(false), arenaPlayer(true), arenaPlayer(true)
check(ix.suits.CanPlayerHarmPlayer(outsider, outsider), "Artifact users still harm themselves")
check(not ix.suits.CanPlayerHarmPlayer(outsider, fighter), "Friendly players are protected with PVP disabled")
check(ix.suits.CanPlayerHarmPlayer(fighter, rival), "Arena opponents may still be harmed")
local originalGet = ix.config.Get
ix.config.Get = function(key, default) if key == "disablePVP" then return false end return default end
check(ix.suits.CanPlayerHarmPlayer(outsider, fighter), "Enabled PVP permits player harm")
ix.config.Get = originalGet
setmetatable(client, {__index = playerMeta})
items = {helmet, backpack}
helmet.data.durability = 40
check(math.abs(client:getPercentageBulletRes() - 0.9) < 0.000001, "Player bullet resistance uses condition")
check(client:getFlatBulletRes() == 2, "Player flat resistance uses condition")

local suitsPlugin = PLUGIN
local function overrideDamage(damageType)
	return {
		value = 100,
		GetDamage = function(self) return self.value end,
		SetDamage = function(self, value) self.value = value end,
		GetDamageType = function() return damageType end,
		GetDamageCustom = function(self) return self.custom or 0 end,
		IsDamageType = function(_, flag) return damageType == flag end,
		GetAttacker = function() return world end,
	}
end

ix.plugin = {list = {}}
MOVETYPE_NOCLIP = 8
client.GetMoveType = function() return 0 end
client.getPercentageRadResist = function() return 1 end
client.getFlatRadResist = function() return 0 end
client.hasGeiger = function() return false end
client.addRadiation = function() end
PLUGIN = {}
loadMethod("gamemodes/ix_cotz/plugins/radiation/sh_plugin.lua", "function PLUGIN:EntityTakeDamage(", _G)
helmet.data.durability = 100
local radiation = overrideDamage(DMG_RADIATION)
suitsPlugin:EntityTakeDamage(client, radiation)
PLUGIN:EntityTakeDamage(client, radiation)
check(helmet.data.durability == 100 and radiation.value == 0, "Radiation never wears gear")
helmet.data.durability = 100
radiation.value = 100
PLUGIN:EntityTakeDamage(client, radiation)
suitsPlugin:EntityTakeDamage(client, radiation)
check(helmet.data.durability == 100, "Radiation immunity is independent of hook order")
PLUGIN = {}
loadMethod("gamemodes/ix_cotz/plugins/psyhealth/sh_plugin.lua", "function PLUGIN:EntityTakeDamage(", _G)
client.DamagePsyHealth = function() end
client.GetPsyHealth = function() return 100 end
helmet.data.durability = 100
local psychic = overrideDamage(DMG_SONIC)
suitsPlugin:EntityTakeDamage(client, psychic)
PLUGIN:EntityTakeDamage(client, psychic)
check(helmet.data.durability == 99 and psychic.value == 0, "Psychic effects wear gear once before health override")
-- Compare actual condition loss against suits with substantial percentage and flat protection.
client.getEquippedBodyArmor = function() return suit end
items = {helmet, suit}
client.GetNWFloat = function() return 0.2 end
client.GetNWInt = function() return 10 end
for _, damageType in ipairs({DMG_BULLET, DMG_SLASH, DMG_BURN, DMG_ACID, DMG_CRUSH, DMG_BLAST}) do
	helmet.data.durability = 100
	suit.data.durability = 100
	local damage = overrideDamage(damageType)
	suitsPlugin:EntityTakeDamage(client, damage)
	-- Ballistic, rupture and impact are combat stats: percentage then flat, rather than anomaly flat-then-percentage.
	local combat = damageType == DMG_BULLET or damageType == DMG_SLASH or damageType == DMG_CRUSH
		or damageType == DMG_BLAST
	check(damage.value == (combat and 10 or 18), "Percentage and flat resistance apply to damage type: " .. damageType)
	local headgearWear = 100 - helmet.data.durability
	local suitWear = 100 - suit.data.durability
	local ratio = combat and 0.45 or 0.5
	check(suitWear > 0 and math.abs(headgearWear / suitWear - ratio) < 0.000001,
		"Headgear wears slower than suits after protection: " .. damageType)
end
-- An artifact's cost to its own user is still mitigated, but wears nothing.
for _, damageType in ipairs({DMG_BULLET, DMG_BURN, DMG_SHOCK}) do
	helmet.data.durability, suit.data.durability = 100, 100
	local damage = overrideDamage(damageType)
	damage.custom = ix.suits.DAMAGE_NO_WEAR
	suitsPlugin:EntityTakeDamage(client, damage)
	check(damage.value == (damageType == DMG_BULLET and 10 or 18), "Protection still reduces artifact self-harm")
	check(helmet.data.durability == 100 and suit.data.durability == 100, "Artifact self-harm wears nothing")
end
suit.isAirTank = true
function suit:GetFilterCondition() return self:GetData("filterCondition", 100) end
for _, remaining in ipairs({100, 1, 0.001, 0}) do
	suit.data.filterCondition = remaining
	for _, damageType in ipairs({DMG_BULLET, DMG_SLASH, DMG_BURN, DMG_ACID, DMG_CRUSH, DMG_BLAST}) do
		suit.data.durability = 100
		local damage = overrideDamage(damageType)
		suitsPlugin:EntityTakeDamage(client, damage)
		local combat = damageType == DMG_BULLET or damageType == DMG_SLASH or damageType == DMG_CRUSH
			or damageType == DMG_BLAST
		check(damage.value == (combat and 10 or 18), "Tank wear immunity preserves incoming health damage")
		check(suit.data.durability < 100,
			"Suit wears regardless of remaining tank air: " .. remaining .. "/" .. damageType)
	end
end
suit.isAirTank = nil
helmet.data.durability = 100
client.GetNWInt = function() return 100 end
suitsPlugin:EntityTakeDamage(client, overrideDamage(DMG_BULLET))
check(helmet.data.durability == 100, "Fully blocked damage does not wear headgear")
-- Hits absorbed by an artifact wear neither the suit nor headgear.
PLUGIN = {}
loadMethod("gamemodes/ix_cotz/plugins/helperplugins/sh_artifacthelperplugin.lua",
	"function PLUGIN:CotzArtifactAbsorbDamage(", _G)
local artifactPlugin = PLUGIN
local originalHookRun = hook.Run
hook.Run = function(name, ...)
	if name == "CotzArtifactAbsorbDamage" then return artifactPlugin:CotzArtifactAbsorbDamage(...) end
end
local now = 100
CurTime = function() return now end
os.time = function() return now end
local function artifact(fields)
	fields.data = {}
	fields.GetData = ITEM.GetData
	fields.SetData = ITEM.SetData

	return fields
end
local carried = {}
inventory.HasItem = function(_, uniqueID) return carried[uniqueID] end
ix.chat = {Send = function() end}
ParticleEffect, Vector, Angle, Color = function() end, function() return 0 end, function() end, function() end
SCREENFADE = {IN = 1}
timer = {Simple = function() end}
client.Health = function() return 100 end
client.GetPos = function() return 0 end
client.GodEnable = function() end
client.ScreenFade = function() end
client.EmitSound = function() end
client.GetNWFloat = function() return 1 end
client.GetNWInt = function() return 0 end
local function absorbedHit(damageType, amount)
	helmet.data.durability, suit.data.durability = 100, 100
	local damage = overrideDamage(damageType)
	damage.value = amount
	suitsPlugin:EntityTakeDamage(client, damage)

	return damage.value, helmet.data.durability == 100 and suit.data.durability == 100
end
carried.artifact_capacitor = artifact({absorbCooldown = 5})
local taken, unworn = absorbedHit(DMG_SHOCK, 50)
check(taken == 0 and unworn, "Capacitor absorption wears no equipment")
taken, unworn = absorbedHit(DMG_SHOCK, 50)
check(taken == 50 and not unworn, "Shock on cooldown damages and wears equipment")
carried.artifact_halo = artifact({saveChance = 100, saveCooldown = 15, invulnerabilityDuration = 5})
taken, unworn = absorbedHit(DMG_BULLET, 50)
check(taken == 50 and not unworn, "Survivable hits do not trigger Halo")
client.GetNWFloat = function() return 0.5 end
taken, unworn = absorbedHit(DMG_BULLET, 150)
check(taken == 75 and not unworn, "Halo judges lethality after suit protection")
client.GetNWFloat = function() return 1 end
taken, unworn = absorbedHit(DMG_BULLET, 150)
check(taken == 0 and unworn, "A Halo save wears no equipment")
now = 104
taken, unworn = absorbedHit(DMG_SLASH, 20)
check(taken == 0 and unworn, "Hits during Halo invulnerability wear no equipment")
now = 106
taken, unworn = absorbedHit(DMG_SLASH, 20)
check(taken == 20 and not unworn, "Wear resumes after Halo invulnerability")
hook.Run = originalHookRun

-- The Halo cases above wear both pieces, so reset each before checking safe-zone preservation.
helmet.data.durability, suit.data.durability = 100, 100
hook.Run = function(name)
	if name == "ShouldBlockSafeZoneDamage" then return true end
end
for _, entry in ipairs({
	{suitsPath, DMG_BULLET},
	{"gamemodes/ix_cotz/plugins/radiation/sh_plugin.lua", DMG_RADIATION},
	{"gamemodes/ix_cotz/plugins/psyhealth/sh_plugin.lua", DMG_SONIC},
}) do
	PLUGIN = {}
	loadMethod(entry[1], "function PLUGIN:EntityTakeDamage(", _G)
	local damage = overrideDamage(entry[2])
	check(PLUGIN:EntityTakeDamage(client, damage) == true and damage.value == 0,
		"Hideout safe zones block damage before custom effects: " .. entry[1])
	check(helmet.data.durability == 100 and suit.data.durability == 100,
		"Hideout safe zones preserve headgear and suit condition")
end
print("Headgear durability checks passed:", checks)
