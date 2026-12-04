-- Run from the addon root: luatex --luaonly tests/equipment_interactions_spec.lua
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end
local function read(path)
	local file = assert(io.open(path))
	local source = file:read("*a")
	file:close()

	return source
end
local source = read("gamemodes/ix_cotz/plugins/itemhotkeys/sh_plugin.lua")
local first = assert(source:find('netstream.Hook("ixHotkeyChange"', 1, true))
local last = assert(source:find("\nif (CLIENT)", first, true))
local callback
local now = 0
local assignments = {}
local ownsItem = true
local character = {}
function character:GetInventory()
	return {HasItem = function() return ownsItem end}
end
function character:SetHotkey(index, value) assignments[index] = value end
local client = {GetCharacter = function() return character end}
local environment = {
	PLUGIN = {hotkeyitems = {bandage = "use"}},
	CurTime = function() return now end,
	isnumber = function(value) return type(value) == "number" end,
	isstring = function(value) return type(value) == "string" end,
	netstream = {Hook = function(_, handler) callback = handler end},
}
assert(load(source:sub(first, last - 1), "@hotkey/request", "t", setmetatable(environment, {__index = _G})))()
for _, index in ipairs({0, 5, 1.5, "1"}) do callback(client, index, "bandage") end
check(next(assignments) == nil, "Invalid hotkey indices cannot change character state")
callback(client, 1, {})
callback(client, 1, "unknown_item")
check(next(assignments) == nil, "Hotkeys accept only registered item IDs")
ownsItem = false
callback(client, 1, "bandage")
check(next(assignments) == nil, "Unowned items cannot be assigned")
ownsItem = true
now = 1
for index = 1, 4 do callback(client, index, "bandage") end
check(assignments[1] == "bandage" and assignments[4] == "bandage", "All four valid slots can be configured")
callback(client, 1, "nil")
check(assignments[1] == "bandage", "Repeated changes to one slot are rate limited")
now = 2
callback(client, 1, "nil")
check(assignments[1] == "nil", "None clears a hotkey")
function client:GetCharacter() return nil end
callback(client, 2, "nil")
check(assignments[2] == "bandage", "Requests without a current character are ignored")

source = read("gamemodes/ix_cotz/schema/derma/cl_inventory.lua")
first = assert(source:find("function PANEL:PaintDragPreview(", 1, true))
last = assert(source:find("\nend", first, true)) + 3
local methods = {}
local rectangles = {}
local item = {}
local icon = {gridW = 2, gridH = 3, GetItemTable = function() return item end}
function icon:GetWide() return 300 end
function icon:GetTall() return 400 end
local grid = setmetatable({iconSize = 48, invID = 1}, {__index = methods})
function grid:GetWide() return 400 end
function grid:GetPadding() return 20 end
function grid:IsEmpty() return true end
local previewEnvironment = {
	PANEL = methods,
	ix = {item = {inventories = {[1] = {GetSize = function() return 8, 8 end}}}},
	Color = function() return {} end, ColorAlpha = function(value) return value end,
	derma = {GetColor = function() return {} end},
	surface = {SetDrawColor = function() end, DrawRect = function(x, y, w, h)
		rectangles[#rectangles + 1] = {x = x, y = y, w = w, h = h}
	end},
}
assert(load(source:sub(first, last), "@inventory/preview", "t",
	setmetatable(previewEnvironment, {__index = _G})))()
grid:PaintDragPreview(400, 400, 100, 150, icon)
check(#rectangles == 1 and rectangles[1].w == 96 and rectangles[1].h == 144,
	"Drag preview fits destination cells even when the source icon has a different display size")
grid:PaintDragPreview(400, 400, 1, 1, icon)
check(#rectangles == 1, "Out-of-bounds footprints are not painted")
source = read("gamemodes/ix_cotz/plugins/equipmentslots/cl_plugin.lua")
local imagesStart = assert(source:find("local INTEGRATED_SLOT_IMAGES = {", 1, true))
local imagesEnd = assert(source:find("\n}", imagesStart, true)) + 1
first = assert(source:find("function PANEL:AddEquipmentIcon(", 1, true))
last = assert(source:find("\nend", first, true)) + 3
local dragging = false
local choices = 0
local sent
local imageDraws, backgroundDraws = 0, 0
local drawnMaterial, drawnWidth, drawnHeight
local iconMethods = {}
local card = {}
local function noop() end
function card:Add(class)
	if class == "DButton" then return {SetText = noop, SetTooltip = noop, SetZPos = noop} end
	local result = {
		Icon = {SetVisible = noop}, SetInventoryID = noop, SetItemTable = noop, SetHelixTooltip = noop,
		Receiver = function(this, name, callback) this.receiverName, this.receiver = name, callback end,
		OnMousePressed = function(this, code) this.pressed = code end,
		OnMouseReleased = function(this, code) this.released = code end,
	}

	return result
end
local view = setmetatable({
	inventoryID = 1,
	inventoryPanel = {cotzEquipmentInventoryGrid = {GetIconSize = function() return 64 end}},
	ChooseSlotItem = function() choices = choices + 1 end,
}, {__index = iconMethods})
local equipped = {id = 5, width = 1, height = 1}
local function material(width, height)
	return {Width = function() return width end, Height = function() return height end}
end
local normalImage = material(64, 64)
local helmetImage = material(48, 32)
local gasmaskImage = material(32, 32)
local backpackImage = material(32, 48)
local fallbackImage = material(32, 32)
local mediumTank = {img = material(64, 64)}
local largeTank = {img = material(64, 96)}
local materials = {
	["test/backpack"] = backpackImage,
	["vgui/inspectionhud/no"] = fallbackImage,
}
local iconEnvironment = {
	PANEL = iconMethods,
	PLUGIN = {SendEquipmentAction = function(_, item, slot, equipping, x, y)
		sent = {item = item, slot = slot, equipping = equipping, x = x, y = y}
	end, ReceiveEquipmentDrop = function(_, target, slot, panels, dropped)
		sent = {card = target, slot = slot, panels = panels, dropped = dropped}
	end, slots = {
		{id = "suit", field = "isBodyArmor"},
		{id = "helmet", field = "isHelmet"},
		{id = "gasmask", field = "isGasmask"},
		{id = "backpack", field = "isBackpack"},
	}},
	MOUSE_LEFT = 1,
	IsValid = function(value) return type(value) == "table" end,
	dragndrop = {IsDragging = function() return dragging end},
	ix = {util = {}, item = {list = {
		gasmask_filter_air_tank = mediumTank,
		gasmask_filter_air_tank_large = largeTank,
	}}},
	color_white = {},
	surface = {
		SetMaterial = function(value) drawnMaterial = value end, SetDrawColor = noop,
		DrawRect = function() backgroundDraws = backgroundDraws + 1 end,
		DrawTexturedRect = function(_, _, width, height)
			imageDraws = imageDraws + 1
			drawnWidth, drawnHeight = width, height
		end,
	},
}
assert(load(source:sub(imagesStart, imagesEnd) .. "\n" .. source:sub(first, last), "@equipment/icon", "t",
	setmetatable(iconEnvironment, {__index = _G})))()
assert(loadfile("gamemodes/ix_cotz/schema/libs/sh_iconhelper.lua", "t",
	setmetatable(iconEnvironment, {__index = _G})))()
assert(loadfile("gamemodes/ix_cotz/plugins/suits/sh_filters.lua", "t",
	setmetatable(iconEnvironment, {__index = _G})))()
iconEnvironment.ix.util.GetItemIcon = function(item)
	if item == mediumTank or item == largeTank then return item.img end

	return normalImage
end
iconEnvironment.ix.util.GetMaterial = function(image) return materials[image] or image end
view:AddEquipmentIcon(card, equipped, 2)
card:OnMousePressed(1)
check(card.icon.pressed == 1, "Pressing the outer card initiates the item's drag handling")
card:OnMouseReleased(1)
check(card.icon.released == 1 and choices == 1, "A click still opens compatible item choices")
dragging = true
card:OnMouseReleased(1)
check(choices == 1, "Completing a drag does not open the item picker")
card.icon:OnDrop(true, {}, {GetID = function() return 1 end}, 4, 5)
check(sent and sent.item == equipped and not sent.equipping and sent.x == 4 and sent.y == 5,
	"Backpack drop forwards its preview coordinates to the server")
card.icon:Paint(100, 100)
check(imageDraws == 1 and backgroundDraws == 0, "Equipped images render without a dark inset background")
check(drawnWidth == 64 and drawnHeight == 64, "Equipment artwork is capped at one backpack cell per item cell")
check(drawnMaterial == normalImage, "Standalone helmets use their normal item icon")
card.icon:receiver({icon}, true)
check(card.icon.receiverName == "ixInventoryItem" and sent.card == card and sent.slot == 2 and sent.dropped,
	"dropping onto the item image delegates to the same equipment drop handler")

local suit = {
	id = 6, width = 2, height = 3, isBodyArmor = true, isHelmet = true, isGasmask = true, isBackpack = true,
	helmetImg = helmetImage, gasmaskImg = gasmaskImage, backpackImg = "test/backpack", data = {},
	GetData = function(self, key) return self.data[key] end,
}
local function paintSuitSlot(index)
	view:AddEquipmentIcon(card, suit, index)
	card.icon:Paint(96, 96)
end
paintSuitSlot(1)
check(drawnMaterial == normalImage, "Integrated equipment leaves the suit card's item icon intact")
paintSuitSlot(2)
check(drawnMaterial == helmetImage and drawnWidth == 96 and drawnHeight == 64,
	"The integrated helmet card uses the configured material at its own aspect ratio")
paintSuitSlot(3)
check(drawnMaterial == gasmaskImage, "The integrated gas mask card uses its configured material")
paintSuitSlot(4)
check(drawnMaterial == backpackImage and drawnWidth == 64 and drawnHeight == 96,
	"The integrated backpack card resolves a material path and preserves its aspect ratio")
suit.helmetImg, suit.gasmaskImg, suit.backpackImg = nil, nil, nil
paintSuitSlot(2)
check(drawnMaterial == fallbackImage, "A missing integrated helmet image uses the placeholder")
paintSuitSlot(3)
check(drawnMaterial == fallbackImage, "A missing integrated gas mask image uses the placeholder")
paintSuitSlot(4)
check(drawnMaterial == fallbackImage, "A missing integrated backpack image uses the placeholder")

suit.filterType = "air_tank"
paintSuitSlot(4)
check(drawnMaterial == mediumTank.img, "An air-tank suit defaults to the medium tank's item icon")
suit.data.filterUniqueID = "gasmask_filter_air_tank_large"
card.icon:Paint(96, 96)
check(drawnMaterial == largeTank.img, "Swapping tanks updates the icon without rebuilding the card")
suit.backpackImg = "test/backpack"
paintSuitSlot(4)
check(drawnMaterial == backpackImage, "A configured backpack image takes precedence over the tank icon")

first = assert(source:find("function PLUGIN:ReceiveEquipmentDrop(", 1, true))
last = assert(source:find("\nend", first, true)) + 3
local requests, outgoing, currentTime = {}, nil, 10
local allowed = true
local dropPlugin = {SendEquipmentAction = function(_, item, slot, equipping)
	sent = {item = item, slot = slot, equipping = equipping}
end}
local cartridge = {id = 11, invID = 1, isGasmaskFilter = true}
local dropIcon = {GetItemTable = function() return cartridge end}
local dropCard = {item = equipped}
local dropEnvironment = {
	PLUGIN = dropPlugin,
	IsValid = function(value) return type(value) == "table" end,
	LocalPlayer = function() return client end,
	RealTime = function() return currentTime end,
	ix = {util = {CanInstallGasmaskFilter = function(target, filter)
		return allowed and target == equipped and filter == cartridge
	end}},
	net = {
		Start = function(name) outgoing = {name = name, fields = {}} end,
		WriteString = function(value) outgoing.fields[#outgoing.fields + 1] = value end,
		WriteUInt = function(value) outgoing.fields[#outgoing.fields + 1] = value end,
		WriteTable = function(value) outgoing.fields[#outgoing.fields + 1] = value end,
		SendToServer = function() requests[#requests + 1] = outgoing end,
	},
}
assert(load(source:sub(first, last), "@equipment/filter-drop", "t",
	setmetatable(dropEnvironment, {__index = _G})))()
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, false)
dropPlugin:ReceiveEquipmentDrop({}, 2, {dropIcon}, true)
allowed = false
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, true)
check(#requests == 0, "hover, empty cards and incompatible cartridges cannot send filter requests")
allowed = true
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, true)
check(#requests == 1 and requests[1].name == "ixInventoryAction" and requests[1].fields[1] == "combine"
	and requests[1].fields[2] == cartridge.id and requests[1].fields[3] == cartridge.invID
	and requests[1].fields[4][1] == equipped.id, "equipped filter drops use the existing server combine action")
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, true)
check(#requests == 1, "icon and card drops are debounced")
currentTime = currentTime + 1
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, true)
check(#requests == 2, "filter drops can be retried after the debounce")
cartridge.isGasmaskFilter = false
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, true)
check(sent.item == cartridge and sent.slot == 2 and sent.equipping,
	"ordinary equipment drops retain their original equip request")

function cartridge:GetAttachmentInstallError(target)
	if target ~= equipped then return "incompatible" end
end
dropPlugin:ReceiveEquipmentDrop({}, 2, {dropIcon}, true)
check(#requests == 2, "a weapon attachment needs a compatible occupied card")
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, true)
dropPlugin:ReceiveEquipmentDrop(dropCard, 2, {dropIcon}, true)
check(#requests == 3 and requests[3].fields[1] == "use" and requests[3].fields[4][1] == equipped.id,
	"attachment drops send one Install request with the equipped item ID")

print("Equipment interactions: " .. checks .. " checks passed")
