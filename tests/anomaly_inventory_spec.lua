local PREFIX = "gamemodes/ix_cotz/schema/"
local OPTIC = "md_gamma_uh2"

Material = function(path) return path end
Vector = function(...) return {...} end
Angle = Vector
IsValid = function(entity) return entity ~= nil end
istable = function(value) return type(value) == "table" end
isnumber = function(value) return type(value) == "number" end
L = function(value) return value end
include = function(path) return dofile("lua/" .. path) end
hook = {Add = function() end}
SortedPairs = pairs
string.StartWith = function(value, prefix) return value:sub(1, #prefix) == prefix end
function table.Copy(value)
	if type(value) ~= "table" then return value end
	local copy = {}
	for key, child in pairs(value) do copy[key] = table.Copy(child) end
	return copy
end

function table.HasValue(values, wanted)
	for _, value in pairs(values) do
		if value == wanted then return true end
	end
	return false
end

local PROFILES = include("cotz/weapon_attachment_profiles.lua")
local poses = include("cotz/weapon_attachment_poses.lua")

ix = {item = {list = {}}, weight = {Update = function() end}, util = {GetMaterial = Material}}
dofile(PREFIX .. "libs/sh_weapontables.lua")

local function loadItem(directory, name)
	ITEM = {}
	dofile(directory .. name)
	return ITEM
end

local function loadBase(name)
	local file = assert(io.open(PREFIX .. "items/base/" .. name))
	local source = file:read("*a"):gsub("!=", "~="):gsub("!", "not "):gsub("&&", "and")
		:gsub("||", "or"):gsub("//", "--")
	file:close()
	ITEM = {functions = {}, Hook = function() end}
	assert(load(source))()
	return ITEM
end

local base = loadBase("sh_newweapons.lua")
local buckshot = {Primary = {Ammo = "20x70MM"}}
weapons = {Get = function() return buckshot end}
game = {
	GetAmmoID = function(name) return name end,
	GetAmmoName = function(id) return id end,
}
local oldAmmo = {
	previousAmmo = ".45 ACP",
	data = {ammo = 3, equip = true},
	GetOwner = function() end,
	GetData = function(self, key, fallback) return self.data[key] or fallback end,
	SetData = function(self, key, data) self.data[key] = data end,
}
setmetatable(oldAmmo, {__index = base})
local returned = 0
local inventory = {
	GetItemsByUniqueID = function() return {} end,
	Add = function(_, id, _, data)
		assert(id == "45acp", "a stored .45 load returns its original rounds")
		returned = returned + data.quantity
		return true
	end,
}
local character = {GetInventory = function() return inventory end}
local client = {
	GetCharacter = function() return character end,
	GetWeapon = function() return buckshot end,
	EmitSound = function() end,
}
oldAmmo:ConvertStoredAmmo(client, buckshot)
assert(oldAmmo:GetData("ammo") == 0 and oldAmmo:GetAmmoType() == "20x70MM")
oldAmmo:SetData("ammo", 2)
oldAmmo:SetData("ammoType", "41")
oldAmmo:ConvertStoredAmmo(client, buckshot)
assert(returned == 3 and oldAmmo:GetData("ammo") == 2 and oldAmmo:GetAmmoType() == "20x70MM")

local alreadyBuckshot = table.Copy(oldAmmo)
alreadyBuckshot.previousAmmo = ".45 ACP"
alreadyBuckshot.data.gammaAmmoConverted = nil
setmetatable(alreadyBuckshot, {__index = base})
alreadyBuckshot:ConvertStoredAmmo(client, buckshot)
assert(returned == 3 and alreadyBuckshot:GetData("ammo") == 2 and alreadyBuckshot:GetData("ammoType") == nil)

local contender = {Primary = {Ammo = ".45 ACP"}}
weapons.Get = function() return contender end
assert(oldAmmo:GetAmmoSubtype("20x70MM") == "41")
assert(oldAmmo:GetAmmoType() == "20x70MM", "the Contender preserves loaded buckshot across calibre migration")
weapons.Get = function() return buckshot end
assert(oldAmmo:GetAmmoSubtype("20x70MM") == nil, "dedicated shotguns save their default chambering")

local sks = {Primary = {Ammo = "7.62x39MM", ClipSize = 10}, Chamberable = false}
weapons.Get = function() return sks end
local savedSKS = table.Copy(oldAmmo)
savedSKS.previousAmmo = nil
savedSKS.limitStoredAmmo = true
savedSKS.data = {ammo = 28, ammoType = "AP", equip = true}
setmetatable(savedSKS, {__index = base})
inventory.Add = function(_, id, _, data)
	assert(id == "762x39ap")
	returned = returned + data.quantity
	return true
end
savedSKS:PrepareStoredAmmo(client, sks)
assert(savedSKS:GetData("ammo") == 10 and returned == 21)
savedSKS:PrepareStoredAmmo(client, sks)
assert(savedSKS:GetData("ammo") == 10 and returned == 21, "restoring again cannot refund the same rounds")

local sks545 = {Primary = {Ammo = "5.45x39MM", ClipSize = 10}, Chamberable = false}
weapons.Get = function() return sks545 end
local interimSKS = table.Copy(savedSKS)
interimSKS.previousConvertedAmmo = "7.62x39MM"
interimSKS.data.gammaAmmoConverted = true
setmetatable(interimSKS, {__index = base})
interimSKS:PrepareStoredAmmo(client, sks545)
assert(returned == 31 and interimSKS:GetData("ammo") == 0 and interimSKS:GetAmmoType() == "5.45x39MM")
interimSKS:SetData("ammo", 4)
interimSKS:PrepareStoredAmmo(client, sks545)
assert(returned == 31 and interimSKS:GetData("ammo") == 4, "keep a load from the new calibre")
local originalSKS = table.Copy(savedSKS)
originalSKS.previousConvertedAmmo = "7.62x39MM"
setmetatable(originalSKS, {__index = base})
originalSKS:PrepareStoredAmmo(client, sks545)
assert(returned == 31 and originalSKS:GetAmmoType() == "5.45x39MM -AP-")

local ragingBull = {Primary = {Ammo = ".44 Magnum"}}
weapons.Get = function() return ragingBull end
local savedRagingBull = loadItem(PREFIX .. "items/newweapons/", "sh_taurusragingbull.lua")
local refunded = 0
inventory.Add = function(_, id, _, data)
	assert(id == "357magnumap")
	refunded = refunded + data.quantity
	return true
end
savedRagingBull.GetOwner = oldAmmo.GetOwner
savedRagingBull.GetData = oldAmmo.GetData
savedRagingBull.SetData = oldAmmo.SetData
setmetatable(savedRagingBull, {__index = base})
for _, marker in ipairs({true, ".357 Magnum"}) do
	savedRagingBull.data = {ammo = 12, ammoType = "AP", gammaAmmoConverted = marker}
	savedRagingBull:PrepareStoredAmmo(client, ragingBull)
	assert(savedRagingBull:GetData("ammo") == 0 and savedRagingBull:GetAmmoType() == ".44 Magnum")
end
for _, data in ipairs({{ammo = 6, ammoType = "AP"}, {ammo = 6, ammoType = "AP", gammaAmmoConverted = ".44 Magnum"}}) do
	savedRagingBull.data = data
	savedRagingBull:PrepareStoredAmmo(client, ragingBull)
	assert(savedRagingBull:GetData("ammo") == 6 and savedRagingBull:GetAmmoType() == ".44 Magnum -AP-")
end
assert(refunded == 24)

local firearmCount, reskinCount = 0, 0
local classes, anomalyHardware, standardHardware = {}, {}, {}
local archivedItems = "archive/items/anomaly/"
local archivedWeapons = "archive/weapons/anomaly/"
local firearmItems = {}
local liveItems = PREFIX .. "items/newweapons/"
local liveAttachments = PREFIX .. "items/attachments/"
for file in lfs.dir(liveItems) do
	assert(not file:match("^sh_debug_cw_anomaly_"), "Unexpected Anomaly debug weapon " .. file)
	assert(not file:match("^sh_anomaly_"), "Anomaly item still loads " .. file)
	firearmItems[file] = liveItems
end
for file in lfs.dir(archivedItems) do
	if file:match("^sh_anomaly_") then firearmItems[file] = archivedItems end
end
for file in lfs.dir(archivedWeapons) do
	if file:match("^cw_") then
		local liveWeapon = "lua/weapons/" .. file:gsub("%.lua$", "")
		assert(not lfs.attributes(liveWeapon) and not lfs.attributes(liveWeapon .. ".lua"),
			"Anomaly SWEP still loads " .. file)
	end
end
for file, directory in pairs(firearmItems) do
	if file:match("^sh_.*%.lua$") and not file:match("^sh_debug_") then
		local firearm = setmetatable(loadItem(directory, file), {__index = base})
		firearm.uniqueID = file:match("^sh_(.*)%.lua$")
		local sourceClass = PROFILES.GetSourceClass(firearm.class, firearm.model)
		assert(PROFILES.weapons[sourceClass], file)
		local isReskin = file:match("^sh_anomaly_reskin_")
		local isStandalone = not isReskin and file:match("^sh_anomaly_")
		local profile = PROFILES.GetForModel(firearm.class, firearm.model)
		local suppressor = profile and profile.suppressor
		-- GAMMA guns also take the suppressors GAMMA unlocks through technicians.
		local suppressors = PROFILES.GetSuppressors(firearm.class, firearm.model)
		classes[firearm.class] = true
		classes[sourceClass] = true
		local declaredAttachments, declaredCanAttach = firearm.validAttachments, firearm.canAttach
		local extra = table.HasValue(firearm.validAttachments, "md_foregrip")
		firearm:OnRegistered()
		if profile then
			assert(firearm.canAttach == (#firearm.validAttachments > 0), file)
		else
			assert(firearm.validAttachments == declaredAttachments and firearm.canAttach == declaredCanAttach, file)
		end
		assert(table.HasValue(firearm.validAttachments, "md_foregrip") == extra, file)
		if isReskin then
			assert(firearm.category == "Anomaly Reskins" and firearm.noBusiness and sourceClass ~= firearm.class, file)
			assert(profile and profile.anomalyModel, file)
			local weapon = assert(io.open(archivedWeapons .. firearm.class .. "/shared.lua"))
			local source = weapon:read("*a")
			weapon:close()
			assert(source:find('SWEP.Category = "Anomaly Reskins"', 1, true), file)
			assert(source:find('SWEP.AdminOnly = true', 1, true), file)
			assert(firearm.pacData[1].children[1].self.Arguments == firearm.class .. "@@0", file)
			reskinCount = reskinCount + 1
		elseif isStandalone then
			assert(firearm.noBusiness and firearm.anomalyInventoryAttachments, file)
			assert(firearm.price > 0 and firearm.unloadedweight > 0, file)
			assert(lfs.attributes(archivedWeapons .. firearm.class .. ".lua", "mode") == "file", file)
			firearmCount = firearmCount + 1
		elseif firearm.uniqueID == "gamma_pm" then
			assert(firearm.category == "GAMMA Weapons (9x18mm)" and firearm.weaponCategory == "secondary", file)
			assert(firearm.noBusiness and firearm.anomalyInventoryAttachments, file)
			assert(firearm.canAttach and #firearm.validAttachments == 1 and suppressor == "md_tundra9mm", file)
		elseif firearm.uniqueID == "gamma_vityaz" then
			assert(firearm.category == "GAMMA Weapons (9x19mm)" and firearm.weaponCategory == "primary", file)
			assert(firearm.canAttach and firearm.anomalyInventoryAttachments and #firearm.validAttachments >= 3, file)
			assert(table.HasValue(firearm.validAttachments, "md_gamma_ekp8_18"), file)
			assert(suppressor == "md_tundra9mm", file)
		end

		local muzzleCount = 0
		for _, id in ipairs(firearm.validAttachments) do
			if isStandalone then
				assert(not id:match("^cw_anomaly_"), file .. " uses pack-only hardware " .. id)
				assert(poses.weapons[firearm.class][id], file .. " needs a CW placement for " .. id)
				anomalyHardware[id] = true
			else
				standardHardware[id] = true
			end
			local definition = assert(ix.weapontables.attachments[id], id)
			local hardware = loadItem(liveAttachments, "sh_" .. definition.uID .. ".lua")
			assert(hardware.attachName == id and hardware.attachSlot == definition.slot, file)
			if profile and definition.slot == 2 then
				assert(table.HasValue(suppressors, id), file)
				muzzleCount = muzzleCount + 1
			end
		end
		if profile then
			assert(muzzleCount == #suppressors, file)
			for _, id in ipairs(PROFILES.GetSights(firearm.class, firearm.model)) do
				assert(not ix.weapontables.attachments[id] or table.HasValue(firearm.validAttachments, id),
					file .. " missing " .. id)
			end
		end
	end
end
assert(firearmCount == 82)
assert(reskinCount == 61)
for id in pairs(anomalyHardware) do
	assert(standardHardware[id], id .. " must also be available on a regular CW firearm")
end
for class in pairs(PROFILES.weapons) do
	if not classes[class] then
		local weapon = assert(io.open("lua/weapons/" .. class .. "/shared.lua"), class)
		weapon:close()
	end
end

assert(not PROFILES.GetForModel("cw_mp5", "models/srp/weapons/w_mp5.mdl"))
assert(PROFILES.GetForModel("cw_mp5", "models/flaymi/anomaly/weapons/w_models/wpn_mp5.mdl"))
assert(PROFILES.GetSourceClass("cw_mp5", "models/cotz/gamma/view/c_mp5.mdl") == "cw_cotz_gamma_mp5")
assert(PROFILES.GetSourceClass("cw_mp5", "models/cotz/gamma/world/w_mp5.mdl") == "cw_cotz_gamma_mp5")
assert(PROFILES.GetForModel("cw_cotz_anomaly_mp5", "models/flaymi/anomaly/weapons/w_models/wpn_mp5.mdl"))
assert(not PROFILES.GetForModel("cw_cotz_anomaly_mp5", "models/srp/weapons/w_mp5.mdl"))

local pistolSights = PROFILES.GetSights("cw_p99")
assert(table.HasValue(pistolSights, "md_microt1") and not table.HasValue(pistolSights, "md_schmidt_shortdot"))
local revolverSights = PROFILES.GetSights("cw_anomaly_mp412_vmrecoil")
assert(table.HasValue(revolverSights, "md_schmidt_shortdot") and not table.HasValue(revolverSights, "md_acog"))
assert(#PROFILES.GetSights("cw_mossberg500") == 0)
assert(#PROFILES.GetSights("cw_mp40") == 0)
assert(not table.HasValue(PROFILES.GetSights("cw_hk416"), "md_pso1"))
assert(table.HasValue(PROFILES.GetSights("cw_akm"), "md_pso1"))
assert(table.HasValue(PROFILES.GetSights("cw_ws_mosin"), "cw_anomaly_mosin"))

for file in lfs.dir(PREFIX .. "items/attachments") do
	assert(not file:match("^sh_anomaly_attachment_"), "Unexpected Anomaly attachment " .. file)
end

local retired = {GetData = function() return {"cw_anomaly_kobra"} end}
assert(base.functions.detach.multiOptions(retired)[1].name == "Retired attachment")
assert(base.functions.detach.OnCanRun(retired), "retired hardware can be detached without an active attachment slot")

local attachmentBase = loadBase("sh_attachments.lua")
local install = attachmentBase.functions.use

local commands = {}
concommand = {Add = function(name, callback) commands[name] = callback end}
SWEP = {}
local sourceFile = assert(io.open("lua/weapons/cw_base/sv_attachments.lua"))
local source = sourceFile:read("*a"):gsub("&&", "and")
sourceFile:close()
assert(load(source))()
sourceFile = assert(io.open("lua/weapons/cw_base/sh_general.lua"))
source = sourceFile:read("*a")
sourceFile:close()
assert(load(source:match("(function SWEP:CanCustomizeAttachmentSlot%(category%)\n.-\nend)")))()
assert(load(source:match("(function SWEP:CanCycleAmmoWhileIdle%(%)\n.-\nend)")))()

local calls = 0
local function getData(item, key, default)
	return item.data[key] or default
end
local rifle = {
	name = "AK-74M",
	id = 1,
	class = "cw_anomaly_ak74m_vmrecoil",
	anomalyInventoryAttachments = true,
	isWeapon = true,
	canAttach = true,
	validAttachments = {OPTIC},
	data = {},
	GetID = function(item) return item.id end,
	GetData = getData,
	SetData = function(item, key, value) item.data[key] = value end,
}
local weapons = {[1] = rifle, [2] = {}}
local inventory = {
	GetID = function() return 7 end,
	GetItems = function() return weapons end,
	GetItemByID = function(_, id) return weapons[id] end,
}
local character = {GetInventory = function() return inventory end}
local equipped = setmetatable({
	CW20Weapon = true,
	ixItem = rifle,
	Attachments = {{atts = {"cw_anomaly_pso1", OPTIC}}},
	ActiveAttachments = {},
	dt = {},
	GetNWBool = function() return true end,
	_attach = function(self, group, position, definition)
		assert(group == 1 and position == 2 and definition.name == OPTIC)
		self.ActiveAttachments[definition.name] = true
		calls = calls + 1
	end,
}, {__index = SWEP})
local client = {
	GetCharacter = function() return character end,
	GetWeapon = function() return equipped end,
	GetActiveWeapon = function() return equipped end,
	Alive = function() return true end,
	Notify = function() end,
}
CustomizableWeaponry = {
	canOpenInteractionMenu = true,
	customizationEnabled = true,
	findAttachment = function(_, id) return {name = id} end,
}

local hardware = loadItem(liveAttachments, "sh_gamma_optic_uh2.lua")
setmetatable(hardware, {__index = attachmentBase})
hardware.player = client
hardware.id, hardware.invID = 4, inventory:GetID()
weapons[hardware.id] = hardware
equipped:attachSpecificAttachment(OPTIC)
assert(calls == 0, "The weapon must own the saved attachment before CW applies it.")
assert(install.OnRun(hardware, {2}) == false)
assert(#install.multiOptions(hardware, client) == 1)
assert(install.OnRun(hardware, {1}) == true and calls == 1)
assert(rifle:GetData("attachments")[1] == OPTIC)
assert(install.OnRun(hardware, {1}) == false and calls == 1)

local spare = setmetatable({id = 3, data = {}}, {__index = rifle})
weapons[3] = spare
assert(install.OnRun(hardware, {3}) == true)
assert(spare:GetData("attachments")[1] == OPTIC and calls == 1,
	"Installing on an unequipped copy must leave the equipped copy alone.")

equipped:attachSpecificAttachment(OPTIC)
assert(calls == 1, "Restoration must be idempotent when the item is already installed.")
equipped.ActiveAttachments = {}
equipped:attachSpecificAttachment(OPTIC)
assert(calls == 2, "A newly equipped SWEP must restore the saved attachment.")
CW_CUSTOMIZE = 6
CW_IDLE = 0
CW_AIMING = 2
local now = 1
CurTime = function() return now end
equipped.dt.State = CW_CUSTOMIZE
local ammoSlot = {atts = {"am_hollowpoint", "am_armorpiercing"}}
equipped.Attachments["+reload"] = ammoSlot
local cycled, unloaded
equipped.attach = function(_, category) cycled = category end
rifle.Unload = function(_, owner)
	unloaded = owner
	assert(not cycled, "Loaded rounds must be returned before changing the ammo type.")
end
CustomizableWeaponry.callbacks = {processCategory = function() end}
hook.Run = function() end
commands.cw_attach(client, nil, {"1"})
assert(not cycled and not unloaded, "Native CW hardware cycling must respect inventory ownership.")
commands.cw_attach(client, nil, {"+reload"})
assert(cycled == "+reload" and unloaded == client, "Inventory-managed guns can cycle ammo and unload the old variant.")

local bindPress
hook.Add = function(event, _, callback)
	if event == "PlayerBindPress" then bindPress = callback end
end
dofile("lua/weapons/cw_base/cl_playerbindpress.lua")
CustomizableWeaponry.customizationMenuKey = "+menu_context"
equipped.dt.State = CW_IDLE
equipped.ReloadWait = 0
equipped.ShotgunReloadState = 0
equipped.Owner = client
local sentCommands = 0
RunConsoleCommand = function(command, category)
	sentCommands = sentCommands + 1
	commands[command](client, nil, {category})
end
cycled, unloaded = nil, nil
commands.cw_attach(client, nil, {"+reload"})
assert(not cycled and not unloaded, "The server limits repeated ammo-cycle requests.")
now = now + 1
assert(bindPress(client, "+menu_context", true) and sentCommands == 1)
assert(cycled == "+reload" and unloaded == client, "The context-menu key cycles ammo directly from idle.")

cycled, unloaded = nil, nil
now = now + 1
equipped.ReloadDelay = now + 1
bindPress(client, "+menu_context", true)
commands.cw_attach(client, nil, {"+reload"})
assert(sentCommands == 1 and not cycled and not unloaded, "Both realms reject cycling during a magazine reload.")
equipped.ReloadDelay = nil
equipped.ShotgunReloadState = 1
commands.cw_attach(client, nil, {"+reload"})
assert(not cycled and not unloaded, "The server rejects cycling during a shell reload.")
equipped.ShotgunReloadState = 0
equipped.ixAmmoRestorePending = true
commands.cw_attach(client, nil, {"+reload"})
assert(not cycled and not unloaded, "The server waits for saved ammo to finish restoring.")
equipped.ixAmmoRestorePending = nil
equipped.Attachments["+reload"] = nil
bindPress(client, "+menu_context", true)
commands.cw_attach(client, nil, {"+reload"})
assert(sentCommands == 1 and not cycled and not unloaded, "Single-load weapons have no ammo variant to cycle.")
equipped.Attachments["+reload"] = ammoSlot
equipped.GetNWBool = function() return false end
commands.cw_attach(client, nil, {"1"})
assert(not cycled, "Only the ammo slot can be cycled from idle.")
equipped.GetNWBool = function() return true end

equipped._attach = function(self, category, index, definition)
	assert(category == "+reload" and index == 2 and definition.name == "am_armorpiercing")
	self.ActiveAttachments[definition.name] = true
end
equipped:attachSpecificAttachment("am_armorpiercing")
assert(equipped.ActiveAttachments.am_armorpiercing, "Inventory-managed guns restore the exact saved ammo variant.")

local detached = 0
equipped.detach = function(_, group)
	assert(group == 1)
	detached = detached + 1
end
equipped:detachSpecificAttachment("cw_anomaly_pso1")
assert(detached == 0, "Detaching a different optic must leave the installed one alone.")
equipped:detachSpecificAttachment(OPTIC)
assert(detached == 1)
for class in pairs(PROFILES.weapons) do assert(poses.weapons[class], class) end

local definitions = {}
CustomizableWeaponry.sights = {}
CustomizableWeaponry.suppressors = {}
for _, id in ipairs(PROFILES.sights) do
	definitions[id] = {name = id, aimPos = {id .. "Pos", id .. "Ang"}, isSight = true}
	CustomizableWeaponry.sights[id] = definitions[id]
end
CustomizableWeaponry.sights.cw_anomaly_kobra = true
CustomizableWeaponry.suppressors.cw_anomaly_sil_tgpa = true
CustomizableWeaponry.suppressors.md_tundra9mm = true
CustomizableWeaponry.findAttachment = function(_, id) return definitions[id] end

local pu = "cw_anomaly_mosin"
local function configure(isClient)
	CLIENT = isClient
	SERVER = not isClient
	surface = {GetTextureID = function() return 1 end}
	SWEP = {}
	dofile("lua/weapons/cw_base/sh_cotzattachments.lua")

	local firearm = setmetatable({
		GetClass = function() return "cw_anomaly_ak74m_vmrecoil" end,
		Attachments = {
			[1] = {atts = {"cw_anomaly_sil_tgpa"}},
			[2] = {atts = {"cw_anomaly_kobra", "cw_anomaly_1p29"}},
			[4] = {atts = {"cw_anomaly_ammo_545x39_ep"}},
		},
		AnomalyAttachmentOrder = {"cw_anomaly_1p29"},
		ApplyAnomalyAttachments = function() end,
	}, {__index = SWEP})
	firearm:ApplyCotzAttachmentProfile()
	assert(firearm.Attachments[1].atts[1] == "md_pbs1")
	assert(table.HasValue(firearm.Attachments[2].atts, OPTIC))
	assert(not table.HasValue(firearm.Attachments[2].atts, pu))
	assert(not table.HasValue(firearm.Attachments[2].atts, "cw_anomaly_kobra"))
	assert(firearm.Attachments[4] == nil, "pack-only ammo choices do not belong in the CW slots")
	for _, slot in pairs(firearm.Attachments) do
		for _, id in ipairs(slot.atts) do
			assert(not id:match("^cw_anomaly_"), "unexpected pack-only SWEP attachment " .. id)
		end
	end
	assert(firearm:GetCotzAttachment(definitions[OPTIC]) == definitions[OPTIC])
	local mp5 = setmetatable({
		GetClass = function() return "cw_cotz_anomaly_mp5" end,
		ViewModel = "models/flaymi/anomaly/weapons/v_models/mp5.mdl",
		Attachments = {},
	}, {__index = SWEP})
	mp5:ApplyCotzAttachmentProfile()
	assert(table.HasValue(mp5.Attachments[1].atts, OPTIC))
	local gammaSuppressor = "models/cotz/gamma/silencer/pm.mdl"
	local gammaPM = setmetatable({
		GetClass = function() return "cw_cotz_gamma_pm" end,
		ViewModel = "models/cotz/gamma/view/c_pm.mdl",
		Attachments = {{atts = {"md_tundra9mm"}}},
		AttachmentModelsVM = {md_tundra9mm = {model = gammaSuppressor, bone = "muzzle_mount"}},
	}, {__index = SWEP})
	gammaPM:ApplyCotzAttachmentProfile()
	assert(#gammaPM.Attachments == 1 and table.concat(gammaPM.Attachments[1].atts) == "md_tundra9mm")
	if isClient then
		assert(gammaPM.AttachmentModelsVM.md_tundra9mm.model == gammaSuppressor)
		assert(gammaPM.AttachmentModelsVM.md_tundra9mm.bone == "muzzle_mount")
		assert(mp5.AttachmentModelsVM.md_rmr and mp5.md_rmrPos)
		assert(firearm.AttachmentModelsVM[OPTIC] and firearm[OPTIC .. "Pos"], "shared optic must have a model and aim")
		local mosin = setmetatable({
			GetClass = function() return "cw_ws_mosin" end,
			Attachments = {},
		}, {__index = SWEP})
		mosin:ApplyCotzAttachmentProfile()
		assert(mosin:GetCotzAttachment(definitions[pu]) ~= definitions[pu])
		assert(mosin.AttachmentModelsVM[pu] and mosin[pu .. "Pos"])
	end
	-- Pack base SWEPs share their item variant's slots; unprofiled pack weapons take no pack attachments.
	local function packWeapon(class)
		local weapon = setmetatable({
			GetClass = function() return class end,
			Attachments = {
				[1] = {atts = {"cw_anomaly_sil_tgpa"}},
				[2] = {atts = {"cw_anomaly_gl_m202"}},
				[4] = {atts = {"cw_anomaly_ammo_545x39_ep"}},
			},
		}, {__index = SWEP})
		weapon:ApplyCotzAttachmentProfile()
		for _, slot in pairs(weapon.Attachments) do
			for _, id in ipairs(slot.atts) do
				assert(not id:match("^cw_anomaly_"), class .. " offers pack attachment " .. id)
			end
		end
		return weapon
	end
	local baseFirearm = packWeapon("cw_anomaly_ak74m")
	assert(baseFirearm.Attachments[1].atts[1] == "md_pbs1")
	local offersOptic = false
	for _, slot in pairs(baseFirearm.Attachments) do
		offersOptic = offersOptic or table.HasValue(slot.atts, OPTIC)
	end
	assert(offersOptic)
	assert(next(packWeapon("cw_anomaly_unprofiled").Attachments) == nil)

	return firearm.Attachments
end

local clientSlots = configure(true)
local serverSlots = configure(false)
for key, group in pairs(clientSlots) do
	assert(table.concat(group.atts, ",") == table.concat(serverSlots[key].atts, ","))
end

print("CW inventory attachment catalogue, installation and shared slots passed")
