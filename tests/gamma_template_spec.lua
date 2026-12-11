-- Loads real GAMMA and ZONA SWEP configs through cotz_weapons/firearm.lua with CW stubs: the Ammo slot follows the
-- calibre's registered variants, chained shotgun sequences play their second clip's sound, suppressors carry their
-- third-person shift, and each gun loads its own pack's model.
local load, registered = dofile("tests/helpers/cw_weapons.lua")

ix = {}
dofile("gamemodes/ix_cotz/schema/libs/sh_weapontables.lua")
local ammoDirectory = "gamemodes/ix_cotz/schema/items/newammo/"

local expectedSlots = {
	["12 Gauge"] = {SG = "am_slugrounds", TR = "am_trishot", DT = "am_dartrounds", MG = "am_magnumbuck"},
	["12 Gauge -SG-"] = {},
	["23x75MM"] = {SG = "am_slugrounds"},
	["20x70MM"] = {},
	["Gauss Battery"] = {},
	["OG-7B Rocket"] = {},
	["40MM"] = {},
	[".700 Nitro Express"] = {},
}
local bulletVariants = {HP = "am_hollowpoint", AP = "am_armorpiercing"}

local function checkBox(id, ammo)
	local file = assert(io.open(ammoDirectory .. "sh_" .. id .. ".lua"))
	local source = file:read("*a")
	file:close()
	assert(source:match('ITEM%.ammo%s*=%s*"([^"]+)"') == ammo, id .. " has the wrong ammo type")
end

local function checkAmmo(class, weapon)
	if weapon.Base ~= "cw_base" then return end

	local ammo = weapon.Primary.Ammo
	assert(CustomizableWeaponry.ammoTypes[ammo], class .. " uses unregistered ammo " .. ammo)
	local base = ammo:gsub(" %-%w+%-$", "")
	local box = assert(ix.weapontables.ammotypes[base], class .. " has no inventory ammo mapping").uID
	checkBox(box .. (ammo:match(" %-(%w+)%-$") or ""):lower(), ammo)
	local expected = expectedSlots[ammo] or bulletVariants
	local slot = weapon.Attachments["+reload"]
	local count = 0
	for subtype, attachment in pairs(expected) do
		local variant = ammo .. " -" .. subtype .. "-"
		assert(CustomizableWeaponry.ammoTypes[variant], class .. " is missing " .. variant)
		assert(slot and string.find(table.concat(slot.atts, " "), attachment, 1, true), class .. " missing " .. attachment)
		checkBox(box .. subtype:lower(), variant)
		count = count + 1
	end
	assert((slot and #slot.atts or 0) == count, class .. " has unexpected ammunition choices")
end

local shotgun = load("cw_cotz_gamma_mp153")
local slot = shotgun.Attachments["+reload"]
assert(slot and slot.header == "Ammo", "12 gauge ports get an Ammo slot")
assert(table.concat(slot.atts, " ") == "am_slugrounds am_trishot am_dartrounds am_magnumbuck",
	"12 gauge offers the registered shotgun variants")
local start = shotgun.Sounds.reload_start_empty
assert(start and start[#start].sound == "COTZ_GAMMA_MP153_RELOAD_START_EMPTY_2",
	"the empty start plays the first shell's sound")
assert(registered.COTZ_GAMMA_MP153_RELOAD_START_EMPTY_2, "the first shell's cue is registered")

local rifle = load("cw_cotz_gamma_ak5c_bas")
assert(table.concat(rifle.Attachments["+reload"].atts, " ") == "am_hollowpoint am_armorpiercing",
	"5.56 ports offer HP and AP")
local suppressor = rifle.AttachmentModelsVM[rifle.Attachments[1].atts[1]]
assert(suppressor.worldShift and suppressor.worldShift.x > 0, "the suppressor carries its third-person shift")

local noVariants = load("cw_cotz_zona_toz106")
assert(noVariants.Primary.Ammo == "20x70MM" and not noVariants.Attachments["+reload"],
	"the TOZ-106 takes only 20-gauge buckshot")
local stakeout = load("cw_cotz_gamma_ithacam37_stakeout_20x70")
assert(stakeout.Primary.Ammo == "20x70MM" and not stakeout.Attachments["+reload"],
	"the GAMMA Stakeout keeps its own chambering")
assert(not CustomizableWeaponry.ammoTypes[".45 ACP -41-"])
assert(not CustomizableWeaponry.ammoTypes[".300 Win Mag"])
assert(load("cw_cotz_gamma_m98b").Primary.Ammo == ".338 Lapua")
local saigaTwelve = load("cw_cotz_gamma_saiga12s")
local saigaSix = load("cw_cotz_gamma_saiga12s_m1")
local saigaTwenty = load("cw_saiga410")
assert(saigaTwelve.ViewModel == saigaSix.ViewModel and saigaSix.ViewModel == saigaTwenty.ViewModel)
assert(saigaTwelve.WorldModel == saigaSix.WorldModel and saigaSix.WorldModel == saigaTwenty.WorldModel)
-- Ported damage follows the original COTZ gun of the same calibre and type (the 12-gauge Saiga-12 is 45).
assert(saigaTwelve.Damage == 45 and saigaSix.Damage == 45 and saigaTwenty.Damage == 32)
assert(saigaTwelve.Primary.ClipSize == 12 and saigaSix.Primary.ClipSize == 6 and saigaTwenty.Primary.ClipSize == 8)
assert(saigaTwelve.FireDelay == 0.3333333 and saigaSix.FireDelay == 0.24 and saigaTwenty.Primary.Ammo == "20x70MM")

ITEM = {}
dofile("gamemodes/ix_cotz/schema/items/newweapons/sh_saiga12.lua")
local saiga = load(ITEM.class)
local legacySaiga = load("cw_saiga12")
assert(ITEM.name == "Saiga-12" and saiga.PrintName == ITEM.name and legacySaiga.PrintName == ITEM.name)
assert(ITEM.model == saiga.WorldModel and legacySaiga.WorldModel == saiga.WorldModel)
assert(saiga.ViewModel == "models/cotz/gamma/view/c_vepr.mdl" and legacySaiga.ViewModel == saiga.ViewModel)
assert(saiga.Primary.ClipSize == 6 and not saiga.Chamberable and legacySaiga.Primary.ClipSize == 6)
assert(ITEM.limitStoredAmmo and saiga.FireDelay == 0.24 and legacySaiga.FireDelay == saiga.FireDelay)

local ppsh = load("cw_cotz_zona_ppsh_bas")
assert(ppsh.Damage == 39 and ppsh.Primary.ClipSize == 71 and ppsh.FireModes[1] == "auto")
assert(load("cw_cotz_gamma_beretta").FireDelay == 0.08)
assert(load("cw_cotz_gamma_beretta_9x18").Damage == 50)
assert(load("cw_cotz_gamma_remington700_archangel").Damage == 220)

CW_IDLE = 0
CW_AIMING = 2
local aps = load("cw_cotz_gamma_aps")
aps.dt = {State = CW_AIMING}
aps.Clip1 = function() return 5 end
local viewModel = {
	cycle = 0,
	GetSequence = function() return 0 end,
	GetSequenceName = function(self) return self.sequence end,
	GetCycle = function(self) return self.cycle end,
	ResetSequence = function(self, sequence) self.sequence = sequence end,
	SetPlaybackRate = function(self, rate) self.rate = rate end,
}
aps.sendWeaponAnim = function(self, name)
	viewModel.sequence = self.Animations[name]
end
aps:fireAnimFunc()
assert(viewModel.sequence == "fire_aim")
aps:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == "fire_aim", "holding aim lets the shot animation finish")
viewModel.cycle = 1
aps:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == "idle_aim" and viewModel.rate == 0, "holding aim returns to aimed idle")

aps.dt.State = CW_IDLE
viewModel.cycle = 0
aps:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == "idle" and viewModel.rate == 1, "releasing aim while idle lowers the viewmodel")

aps.dt.State = CW_AIMING
aps:fireAnimFunc()
aps.dt.State = CW_IDLE
viewModel.cycle = 0.5
aps:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == "idle" and viewModel.rate == 1, "releasing aim mid-shot returns to hip idle immediately")

viewModel.sequence = aps.Animations.reload
viewModel.cycle = 1
aps:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == aps.Animations.reload, "the reload retains its final pose at the hip")

local sig = load("cw_cotz_gamma_sig220_u2p2g0r")
sig.dt = {State = CW_AIMING}
sig.Clip1 = function() return 1 end
sig.sendWeaponAnim = aps.sendWeaponAnim
sig:fireAnimFunc()
assert(viewModel.sequence == sig.Animations.fire_aim_last)
sig.Clip1 = function() return 0 end
sig.dt.State = CW_IDLE
viewModel.cycle = 0.5
sig:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == sig.Animations.idle_empty and viewModel.rate == 1,
	"releasing aim during the last shot returns to empty hip idle immediately")

local benelli = load("cw_cotz_gamma_benelli_m1014")
benelli.dt = {State = CW_IDLE}
benelli.Clip1 = function() return 2 end
benelli.sendWeaponAnim = aps.sendWeaponAnim
benelli:fireAnimFunc()
assert(viewModel.sequence == benelli.Animations.fire_aim, "the Benelli shares its hip and aimed shot clip")
benelli:suppressIdleSwayWhileAiming(viewModel)
assert(viewModel.sequence == benelli.Animations.fire, "the shared clip continues playing during hip fire")

local adar = load("cw_cotz_zona_adar2_15")
assert(adar.Primary.Ammo == "5.56x45MM" and adar.Primary.ClipSize == 30 and adar.FireModes[1] == "semi")
assert(adar.Damage == 75 and adar.AimSpread == 0.005 and adar.HipSpread == 0.12)

local replacements = {
	{class = "cw_remmsr", donor = "dvl10", ammo = ".338 Lapua", clip = 10,
		damage = 550, aim = 0.005, hip = 0.1, velocity = 18, maxSpread = 0.9, spreadPerShot = 0.007},
	{class = "cw_w9422357", donor = "k98", ammo = ".357 Magnum", clip = 5,
		damage = 160, aim = 0.005, hip = 0.13, velocity = 3, maxSpread = 0.4, spreadPerShot = 0.007},
}
local donorFields = {
	"ViewModel", "WorldModel", "ReloadTime", "ReloadTime_Empty", "ReloadHalt", "ReloadHalt_Empty",
	"ReloadStartTime", "InsertShellTime", "ReloadFinishWait", "FireDelay", "Recoil", "Chamberable",
}
for _, spec in ipairs(replacements) do
	local replacement = load(spec.class)
	local donor = load("cw_cotz_gamma_" .. spec.donor)
	checkAmmo(spec.class, replacement)
	assert(replacement.Primary.Ammo == spec.ammo and replacement.Primary.ClipSize == spec.clip, spec.class)
	assert(replacement.Damage == spec.damage and replacement.AimSpread == spec.aim, spec.class)
	assert(replacement.HipSpread == spec.hip and replacement.VelocitySensitivity == spec.velocity, spec.class)
	assert(replacement.MaxSpreadInc == spec.maxSpread and replacement.SpreadPerShot == spec.spreadPerShot, spec.class)
	assert(replacement.SpreadCooldown == 0.2, spec.class)
	for _, field in ipairs(donorFields) do
		assert(replacement[field] == donor[field], spec.class .. " should keep the donor's " .. field)
	end
end

local classDirectory = "lua/weapons/"
local weaponCategories = {}
for class in lfs.dir(classDirectory) do
	local file = io.open(classDirectory .. class .. "/shared.lua")
	if file then
		local source = file:read("*a")
		file:close()
		local pack = class:match("^cw_cotz_(%a+)_")
		local usesTemplate = source:find('include("cotz_weapons/firearm.lua")(SWEP', 1, true)
		if pack == "gamma" or pack == "zona" then
			local weapon = load(class)
			weaponCategories[class] = weapon.Category
			if pack == "gamma" or usesTemplate then checkAmmo(class, weapon) end
			if usesTemplate then
				assert(weapon.ViewModel:find("/" .. pack .. "/", 1, true), class .. " loads another pack's model")
			end
		end
		local donorClass = source:match('include%("weapons/(cw_cotz_gamma_[%w_]+)/shared%.lua"%)')
		if donorClass then
			local donor, replacement = load(donorClass), load(class)
			checkAmmo(class, replacement)
			assert(replacement.Base == "cw_base" and replacement.CotzGammaHands, class)
			assert(replacement.ViewModel == donor.ViewModel and replacement.WorldModel == donor.WorldModel, class)
			for action, sequence in pairs(donor.Animations) do
				assert(replacement.Animations[action] == sequence, class .. " " .. action)
			end
			assert(replacement.FireSound == donor.FireSound and replacement.ReloadSpeed == donor.ReloadSpeed, class)
			assert(replacement.Damage > 0, class)
		end
	end
end
for _, folder in ipairs({"newweapons", "miscweapons"}) do
	local directory = "gamemodes/ix_cotz/schema/items/" .. folder .. "/"
	for name in lfs.dir(directory) do
		if name:match("^sh_gamma_.*%.lua$") and not name:match("^sh_gamma_knife[5-8]%.lua$")
			and name ~= "sh_gamma_grizzly_full_auto.lua" then
			local file = assert(io.open(directory .. name))
			local source = file:read("*a")
			file:close()
			local class = assert(source:match('ITEM%.class%s*=%s*"([^"]+)"'))
			local category = assert(source:match('ITEM%.category%s*=%s*"([^"]+)"'))
			local weaponCategory = assert(weaponCategories[class], name .. " has no weapon configuration")
			-- A rebased item's category can keep its source pack while the SWEP uses the winning pack.
			assert(category:gsub("^%u+ Weapons", "Weapons") == weaponCategory:gsub("^%u+ Weapons", "Weapons"),
				name .. " category differs from " .. class)
		end
	end
end
assert(load("cw_cotz_zona_mp5_tan").Category == "ZONA Weapons (9x19mm)")
assert(noVariants.Category == "ZONA Weapons (20 Gauge)")

local knife = load("cw_cotz_gamma_knife6")
assert(knife.DeployReadyTimes.draw == 0.8 and knife.DeployTime == 1.1)
assert(load("cw_cotz_gamma_pm").DeployReadyTimes.draw < 0.8)
local vityaz = load("cw_cotz_zona_vityaz")
assert(vityaz.DeployReadyTimes.draw < vityaz.DeployTime)
local rex = load("cw_cotz_gamma_mp412")
assert(rex.DeployReadyTimes.draw_empty < rex.DeployTime_Empty)

local rechambered = load("cw_cotz_gamma_bizon_762x25")
assert(rechambered.Primary.Ammo == "7.62x25MM")
assert(rechambered.Primary.ClipSize == 45 and math.abs(60 / rechambered.FireDelay - 494) < 0.01)
local automatic = load("cw_cotz_gamma_beretta_full_auto")
assert(automatic.FireModes[1] == "semi" and automatic.FireModes[2] == "auto")
assert(not automatic.Primary.Automatic, "the Beretta conversion starts in semi-auto")
assert(math.abs(60 / automatic.FireDelay - 1105) < 0.01)
local slug = load("cw_cotz_gamma_toz106_12x76")
assert(slug.Primary.Ammo == "12 Gauge -SG-" and slug.Shots == 1 and slug.FireModes[1] == "bolt")

for _, spec in ipairs({
	{class = "cw_cotz_zona_eft_mp7", base = "cw_cotz_gamma_mp7", ammo = "9x19MM", clip = 40, damage = 46},
	{class = "cw_cotz_zona_ak74u_m1_isg", base = "cw_cotz_gamma_ak74u_m1_isg", ammo = "5.45x39MM", clip = 30,
		damage = 78},
}) do
	local conversion, base = load(spec.class), load(spec.base)
	assert(conversion.ViewModel == base.ViewModel and conversion.WorldModel == base.WorldModel, spec.class)
	assert(conversion.Primary.Ammo == spec.ammo and conversion.Primary.ClipSize == spec.clip, spec.class)
	assert(conversion.Damage == spec.damage and conversion.FireModes[1] == "auto", spec.class)
	checkAmmo(spec.class, conversion)
end

local includePath = include
include = function(path)
	return includePath(path == "sh_sounds.lua" and "weapons/cw_ragingbull/sh_sounds.lua" or path)
end
CLIENT = false
local ragingBull = load("cw_ragingbull")
CLIENT = true
include = includePath
checkAmmo("cw_ragingbull", ragingBull)
assert(ragingBull.Primary.Ammo == ".44 Magnum" and ragingBull.Primary.ClipSize == 6 and ragingBull.Damage == 160)

local steppeEagle = load("cw_cotz_gamma_desert_eagle_nimble")
assert(steppeEagle.Primary.Ammo == ".357 Magnum" and steppeEagle.Primary.ClipSize == 12)
dofile("lua/weapons/cw_base/sh_stats.lua")
steppeEagle.FireMode = "2burst"
assert(steppeEagle:GetFireModeDelay() == 60 / 1500)
steppeEagle.FireDelayMult = 1.5
assert(steppeEagle:GetFireModeDelay() == 60 / 1500 * 1.5)
steppeEagle.FireMode = "semi"
assert(steppeEagle:GetFireModeDelay() == steppeEagle.FireDelay)

local k98 = load("cw_cotz_gamma_k98_mauser_kit")
assert(k98.CotzFixedScope.zoom == 5 and k98.CotzFixedScope.reticle:find("/k98_mauser_kit/", 1, true))
assert(load("cw_cotz_gamma_fnx45_custom").CotzFixedScope.zoom == 1)

local deagle = load("cw_deagle")
assert(deagle.Primary.Ammo == ".50 AE" and deagle.Primary.ClipSize == 7 and deagle.Damage == 180)
local an94 = load("cw_cotz_gamma_abakan")
assert(an94.FireModes[3] == "2burst" and an94.FireModeDelays["2burst"] == 60 / 1800)
local sks = load("cw_sks")
assert(sks.Primary.Ammo == "7.62x39MM" and sks.Primary.ClipSize == 10)
assert(sks.DeployReadyTimes.draw < sks.DeployTime)
local sks545 = load("cw_saigasport545")
assert(sks545.Primary.Ammo == "5.45x39MM" and sks545.Primary.ClipSize == 10)
local mts255 = load("cw_lax410s")
assert(mts255.Primary.ClipSize == 5 and mts255.Primary.Ammo == "20x70MM" and not mts255.Chamberable)
local vssk = load("cw_cotz_gamma_vssk")
assert(vssk.Primary.Ammo == "12.7x55mm" and vssk.Primary.ClipSize == 5 and vssk.Damage == 650)
assert(load("cw_cotz_gamma_l96a1m").Primary.Ammo == ".338 Lapua", "AWSM uses .338 Lapua")
assert(load("cw_m1911chic").FireModes[1] == "auto" and SWEP.Damage == 70 and SWEP.Primary.Ammo == ".45 ACP")
local microUzi = load("cw_cotz_zona_uzi_micro")
local sten = load("cw_sten")
assert(sten.ViewModel == microUzi.ViewModel and sten.WorldModel == microUzi.WorldModel)
assert(sten.Damage == 41 and sten.Primary.ClipSize == 32)
for _, pair in ipairs({
	{"cw_sterling", "cw_cotz_gamma_uzi_mini"},
	{"cw_ar159mm", "cw_cotz_gamma_udp9"},
}) do
	local replacement, donor = load(pair[1]), load(pair[2])
	for _, field in ipairs({"Damage", "Recoil", "AimSpread", "HipSpread"}) do
		assert(replacement[field] == donor[field], pair[1] .. " differs from donor: " .. field)
	end
	assert(replacement.Primary.ClipSize == donor.Primary.ClipSize, pair[1] .. " magazine capacity")
end
assert(math.abs(microUzi.FireDelay - 60 / 1200) < 0.00001)

-- One fire-mode rule for both packs: single-fire guns at 40 rpm or less are bolt actions, faster ones semi-automatic.
local expectedModes = {
	cw_cotz_zona_svd = "semi", cw_cotz_zona_eft_ak50 = "semi", cw_cotz_zona_colt1911_camo = "semi",
	cw_cotz_zona_remington700_bas = "bolt", cw_cotz_zona_welrod = "bolt", cw_cotz_zona_eft_rsh12 = "double",
}
for class, mode in pairs(expectedModes) do
	local modes = load(class).FireModes
	assert(#modes == 1 and modes[1] == mode, class .. " should be " .. mode)
end

local doubleBarrel = load("cw_cotz_zona_toz34")
assert(doubleBarrel.FireModes[1] == "break" and doubleBarrel.FireModes[2] == "2burst")
doubleBarrel.FireMode = "2burst"
doubleBarrel.Recoil_Orig = doubleBarrel.Recoil
doubleBarrel.Clip1 = function() return 2 end
doubleBarrel:IndividualThink()
assert(doubleBarrel.AmmoPerShot == 2 and doubleBarrel.Shots == 18)
doubleBarrel.Clip1 = function() return 1 end
doubleBarrel:IndividualThink()
assert(doubleBarrel.AmmoPerShot == 1 and doubleBarrel.Shots == 9)
