-- Run from the addon root: luatex --luaonly tests/helix_upgrade_spec.lua
local checks = 0
local function check(condition, message)
	checks = checks + 1
	assert(condition, message)
end

local function loadMethod(path, signature, target)
	local file = assert(io.open(path))
	local source = file:read("*a")
	file:close()
	local start = assert(source:find(signature, 1, true))
	local finish = assert(source:find("\nend", start, true)) + 3
	local method = source:sub(start, finish)
	-- These selected inventory methods use GLua negation/inequality but no continue statements.
	method = method:gsub("!=", "~="):gsub("!", "not ")
	assert(not method:find("continue", 1, true), "Select methods executable without changing loop control")
	assert(load(method, "@" .. path, "t", setmetatable(target, {__index = _G})))()
end

istable = function(value)
	return type(value) == "table"
end
local function copy(value)
	local result = {}
	for key, entry in pairs(value) do
		result[key] = entry
	end

	return result
end

table.Copy = copy
table.Merge = function(target, source)
	for key, value in pairs(source) do
		target[key] = value
	end
end

local inventoryMeta = {}
local inventoryPath = "gamemodes/helix/gamemode/core/meta/sh_inventory.lua"
local inventories = {}
local environment = {META = inventoryMeta, ix = {item = {inventories = inventories}}}
for _, method in ipairs({"GetItems", "HasItems", "GetID"}) do
	loadMethod(inventoryPath, "function META:" .. method .. "(", environment)
end
-- COTZ replaces the bundled iterator from its schema meta file; Helix itself is unmodified.
environment.ix.meta = {inventory = inventoryMeta}
loadMethod("gamemodes/ix_cotz/schema/meta/sh_inventory.lua", "function ix.meta.inventory:Iter(", environment)
local function inventory(id, width, height, slots)
	local result = setmetatable({id = id, w = width, h = height, slots = slots}, {__index = inventoryMeta})
	inventories[id] = result

	return result
end

local rifle = {id = 1, uniqueID = "rifle", data = {}}
local bag = {id = 2, uniqueID = "bag", isBag = true, data = {id = 20}}
local innerBag = {id = 3, uniqueID = "inner_bag", isBag = true, data = {id = 30}}
local ammo = {id = 4, uniqueID = "ammo", data = {}}
local main = inventory(10, 4, 2, {
	[1] = {[1] = rifle, [2] = rifle},
	[2] = {[1] = rifle, [2] = rifle},
	[3] = {[1] = true, [2] = bag},
})
inventory(20, 1, 1, {{innerBag}})
inventory(30, 1, 1, {{ammo}})
local count, positions = 0, {}
for item, x, y in main:Iter() do
	count = count + 1
	check(not positions[item], "multi-slot item is yielded once")
	positions[item] = {x, y}
end
check(count == 2, "iterator skips reserved cells, empty columns and nested contents")
check(positions[rifle][1] == 1 and positions[rifle][2] == 1, "iterator returns the occupied cell coordinates")
check(positions[bag][1] == 3 and positions[bag][2] == 2, "iterator reaches items after reserved cells")
check(main:GetItems()[ammo.id] == ammo, "recursive enumeration retains nested bag items")
check(main:GetItems(true)[ammo.id] == nil, "onlyMain excludes nested bags")
check(main:HasItems({"rifle", "bag"}), "multi-item search finds items in the inventory's own slots")
check(not main:HasItems({"rifle", "ammo"}), "bundled multi-item search does not enter bags (COTZ has no bag items)")
check(not main:HasItems({"rifle", "rifle"}), "one multi-slot rifle cannot satisfy two required rifles")
local empty = inventory(40, 2, 2, {})
check(empty:Iter()() == nil, "empty iterator terminates")
local iter = main:Iter()
iter()
iter()
check(iter() == nil and iter() == nil, "exhausted iterator stays exhausted")

local stamina = {}
loadMethod("gamemodes/ix_cotz/plugins/stm/sh_plugin.lua", "function PLUGIN:SetupMove(", {PLUGIN = stamina})
local client = {
	exhausted = true,
	walkSpeed = 130,
	GetNetVar = function(self) return self.exhausted end,
	GetWalkSpeed = function(self) return self.walkSpeed end,
}
local move = {
	speed = 300,
	GetMaxClientSpeed = function(self) return self.speed end,
	SetMaxClientSpeed = function(self, speed) self.speed = speed end,
}
stamina:SetupMove(client, move)
check(move.speed == 130, "exhaustion caps sprinting to current walk speed")
move.speed = 1
stamina:SetupMove(client, move)
check(move.speed == 1, "exhaustion cannot increase a stricter movement limit")
client.exhausted = false
move.speed = 300
stamina:SetupMove(client, move)
check(move.speed == 300, "recovered stamina leaves modified sprint speed intact")
client.exhausted = true
client.walkSpeed = 1
stamina:SetupMove(client, move)
check(move.speed == 1, "heavy encumbrance remains effective while exhausted")

VENDOR_SELLANDBUY, VENDOR_SELLONLY, VENDOR_BUYONLY = 1, 2, 3
VENDOR_PRICE, VENDOR_STOCK, VENDOR_MODE, VENDOR_MAXSTOCK = 1, 2, 3, 4
local entityMeta = {}
local access, sherpa, money, stock = true, false, 100, 1
local character = {
	HasSherpaVendor = function() return sherpa end,
	HasMoney = function(_, price) return money >= price end,
}
client.GetCharacter = function() return character end
local items = {rifle = {price = 10}}
local vendorEnvironment = {
	ENT = entityMeta,
	ix = {
		item = {list = items, instances = {}},
	},
}
local entityPath = "gamemodes/ix_cotz/plugins/vendor_adv/entities/entities/ix_vendor_adv.lua"
loadMethod(entityPath, "function ENT:CanSellToPlayer(", vendorEnvironment)
loadMethod(entityPath, "function ENT:GetPrice(", vendorEnvironment)
local vendor = setmetatable({
	items = {rifle = {[VENDOR_MODE] = VENDOR_SELLANDBUY}},
	CanAccess = function() return access end,
	GetDisplayName = function() return "Trader" end,
	GetStock = function() return stock end,
}, {__index = entityMeta})
check(vendor:CanSellToPlayer(client, "rifle"), "available ordinary stock can be purchased")
vendor.items.rifle[VENDOR_MODE] = VENDOR_BUYONLY
check(not vendor:CanSellToPlayer(client, "rifle"), "buy-only vendor cannot sell to player")
vendor.items.rifle[VENDOR_MODE] = nil
check(not vendor:CanSellToPlayer(client, "rifle"), "disabled trade mode cannot sell")
vendor.items.rifle[VENDOR_MODE] = VENDOR_SELLONLY
money = 0
check(not vendor:CanSellToPlayer(client, "rifle"), "ordinary purchase needs enough money")
sherpa = true
check(vendor:CanSellToPlayer(client, "rifle"), "Sherpa withdrawal remains free")
stock = 0
check(not vendor:CanSellToPlayer(client, "rifle"), "Sherpa cannot withdraw depleted stock")
stock = nil
check(not vendor:CanSellToPlayer(client, "rifle"), "Sherpa missing stock is not unlimited")
sherpa, money = false, 100
check(vendor:CanSellToPlayer(client, "rifle"), "ordinary unlimited stock stays available")
access = false
check(not vendor:CanSellToPlayer(client, "rifle"), "vendor access is authoritative")
access = true
check(not vendor:CanSellToPlayer(client, "unknown"), "unknown item cannot be purchased")
check(vendor:GetPrice("unknown") == 0, "unknown item pricing does not dereference nil")
check(vendor:GetPrice("rifle") == 10, "catalog price is retained")
loadMethod(entityPath, "function ENT:GetStock(", vendorEnvironment)
local personalCounts = {[character] = 2}
vendorEnvironment.SERVER = true
vendorEnvironment.ix.vendorStock = {Get = function(owner, _, itemID)
	if itemID == "rifle" then return personalCounts[owner] or 2 end
end}
local personalVendor = setmetatable({items = {rifle = {10, 2, VENDOR_SELLANDBUY, 5}}}, {__index = entityMeta})
check(personalVendor:GetStock("rifle", character) == 2, "server stock routes through personal stock")
personalCounts[character] = 1
check(personalVendor:GetStock("rifle", character) == 1, "owner sees their depleted stock")
check(personalVendor:GetStock("rifle", {}) == 2, "another character retains independent stock")
check(personalVendor:GetStock("unknown", character) == nil, "unknown catalog entry has no stock")


local renderer = {requestList = {}, cache = {}, pending = {}, renderCount = 0}
local renderedMaterial, renderedCamera, renderedSkin, captures, writes = nil, nil, nil, 0, 0
renderer.renderEntity = {
	SetModel = function() end,
	SetMaterial = function(_, material) renderedMaterial = material end,
	SetSkin = function(_, skin) renderedSkin = skin end,
	LookupBone = function() return nil end,
}
renderer.renderHook = function(self)
	renderedCamera = self.info
end
local rendererEnvironment = {
	ikon = renderer,
	iconPath = function(name) return "helix/icons/test/v2_" .. name .. ".png" end,
	ScrW = function() return 1920 end,
	ScrH = function() return 1080 end,
	IsValid = function() return true end,
	render = {
		GetRenderTarget = function() end,
		PushRenderTarget = function() end,
		PopRenderTarget = function() end,
		Capture = function() captures = captures + 1 return "png" end,
	},
	file = {
		Write = function() writes = writes + 1 end,
		Delete = function() end,
	},
	timer = {Simple = function(_, callback) callback() end},
	Material = function(path) return path end,
}
loadMethod("gamemodes/ix_cotz/schema/libs/cl_ikon.lua",
	"function ikon:renderIcon(", rendererEnvironment)
local camera = {fov = 45}
check(renderer:renderIcon("custom", 2, 2, "model", camera, false, "custom/material"),
	"material-aware renderer accepts the trailing material argument")
check(renderedMaterial == "custom/material" and renderedCamera == camera,
	"custom material and camera reach rendering")
check(renderer:renderIcon("normal", 1, 1, "model", camera, true),
	"upstream renderer call signature remains valid")
check(renderedMaterial == "", "unmodified icon resets the previous material")
check(renderer.cache.normal ~= nil and renderer.cache.custom == nil,
	"upstream updateCache argument retains its position and meaning")
check(captures == 2 and writes == 3, "each call captures once and optional cache refresh writes once more")
check(renderer:renderIcon("other", 1, 1, "model", camera, true),
	"a second refreshed icon renders in the same second")
check(renderer.cache.other ~= renderer.cache.normal,
	"refreshed icons rendered together load distinct temporary materials")
check(next(renderer.pending) == nil, "deferred loads clear their pending marker")

local deferredLoads = {}
rendererEnvironment.timer = {Simple = function(_, callback) deferredLoads[#deferredLoads + 1] = callback end}
rendererEnvironment.file.Exists = function() return true end
loadMethod("gamemodes/ix_cotz/schema/libs/cl_ikon.lua",
	"function ikon:GetIcon(", rendererEnvironment)
check(renderer:renderIcon("deferred", 1, 1, "model", camera, true), "refreshed icon renders before its load")
check(renderer:GetIcon("deferred") == false,
	"a pending icon is not loaded from its on-disk path in the frame it was written")
rendererEnvironment.IKON_PROCESSING = "processing"
check(renderer:renderIcon("deferred", 1, 1, "model", camera, true) == "processing",
	"a pending icon is not rendered again every frame")
deferredLoads[1]()
check(renderer:GetIcon("deferred") == "../data/ikon_3_deferred.png",
	"the deferred load supplies the uniquely named material")
check(renderer:renderIcon("weapon-preview", 2, 1, "model", camera, false, nil, {skin = 2}),
	"a mounted weapon preview renders with its world model skin")
check(renderedSkin == 2 and renderer.appearance == nil, "preview appearance is cleared after capture")
check(renderer:renderIcon("after-preview", 2, 1, "model", camera, false) and renderedSkin == 0,
	"the next icon resets the retained model's skin")

local blendCalls = {}
local cameraOpen, drewAttachments = false, false
local function noop() end
rendererEnvironment.halo = {RenderedEntity = noop}
rendererEnvironment.PositionSpawnIcon = function() return {} end
rendererEnvironment.cam = {
	Start3D = function() cameraOpen = true end,
	End3D = function() cameraOpen = false end,
}
rendererEnvironment.lightPositions = {}
rendererEnvironment.BLEND_ONE = 1
rendererEnvironment.BLEND_ONE_MINUS_SRC_ALPHA = 2
rendererEnvironment.BLENDFUNC_ADD = 3
rendererEnvironment.render = setmetatable({
	OverrideBlend = function(...) blendCalls[#blendCalls + 1] = {...} end,
}, {__index = function() return noop end})
renderer.renderEntity.GetPos = noop
renderer.renderEntity.DrawModel = function()
	check(blendCalls[1] and #blendCalls == 1, "model draws with the icon blend override enabled")
end
loadMethod("gamemodes/ix_cotz/schema/libs/cl_ikon.lua",
	"function ikon:renderHook(", rendererEnvironment)
renderer.appearance = {draw = function(entity)
	drewAttachments = cameraOpen and entity == renderer.renderEntity
end}
renderer:renderHook()
check(drewAttachments and not cameraOpen, "weapon attachments draw in the same 3D camera as the icon model")
local blend = blendCalls[1]
check(blend and blend[1] and blend[2] == 1 and blend[3] == 2 and blend[4] == 3
	and blend[5] == 1 and blend[6] == 2 and blend[7] == 3,
	"opaque fragments replace earlier pixels and translucent fragments retain underlying colour and coverage")
check(blendCalls[2] and blendCalls[2][1] == false, "icon rendering releases the blend override")

print(string.format("PASS: %d Helix upgrade regression checks", checks))
