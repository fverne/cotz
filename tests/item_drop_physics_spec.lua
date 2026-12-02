dofile("tests/helpers/source_math.lua")

local vectorMeta = getmetatable(Vector())
function vectorMeta:LengthSqr()
	return self:Dot(self)
end

local path = "gamemodes/ix_cotz/entities/entities/ix_item.lua"
local file = assert(io.open(path))
local source = file:read("*a")
file:close()
local clientBranch = assert(source:find("\nelse\n\tENT.PopulateEntityInfo", 1, true))
source = source:sub(1, clientBranch - 1):gsub("!=", "~="):gsub("!", "not ") .. "\nend"

local entity = {}
local item = {
	uniqueID = "test_attachment",
	data = {},
	GetModel = function() return "models/test_attachment.mdl" end,
	GetSkin = function() return 0 end,
	GetMaterial = function() end,
	GetColor = function() end,
	GetData = function(_, _, default) return default end,
}
local function noOp() end
local env = setmetatable({
	ENT = entity,
	SERVER = true,
	SOLID_VPHYSICS = 6,
	AddCSLuaFile = noOp,
	util = {AddNetworkString = noOp},
	net = {Receive = noOp},
	table = {IsEmpty = function(value) return next(value) == nil end},
	ix = {item = {instances = {[1] = item}}},
	IsValid = function(value) return value ~= nil end,
}, {__index = _G})
assert(load(source, "@" .. path, "t", env))()

local mins = Vector(-2, -3, -1)
local maxs = Vector(5, 1, 2)
local physicsMethods = {
	EnableMotion = function(self, enabled) self.motionEnabled = enabled end,
	Wake = function(self) self.awake = true end,
}
local physicsMeta = {__index = physicsMethods}
local compiledPhysics = setmetatable({}, physicsMeta)
local drop = setmetatable({
	physics = {},
	SetSkin = noOp,
	SetSolid = noOp,
	SetItemID = noOp,
	SetModel = function(self, model) self.model = model end,
	PhysicsInit = function(self)
		assert(self.model == item:GetModel(), "initialize physics using the actual item model")
		return false
	end,
	GetPhysicsObject = function(self) return self.physics end,
	GetModelBounds = function() return mins, maxs end,
	PhysicsInitBox = function(self, lower, upper)
		assert(lower == mins and upper == maxs, "the fallback box should fit the selected model")
		self.physics = setmetatable({}, physicsMeta)
	end,
	SetCollisionBounds = function(self, lower, upper) self.collisionBounds = {lower, upper} end,
}, {__index = entity})

drop:SetItem(1)
assert(drop.collisionBounds[1] == mins and drop.collisionBounds[2] == maxs,
	"a failed PhysicsInit must replace the still-valid placeholder physics")
assert(drop.physics.motionEnabled and drop.physics.awake, "fallback physics should be active")

drop.PhysicsInit = function(self)
	self.physics = compiledPhysics
	return true
end
drop.PhysicsInitBox = function() error("compiled physics should take precedence over the fallback box") end
drop:SetItem(1)
assert(drop.physics == compiledPhysics and compiledPhysics.motionEnabled and compiledPhysics.awake,
	"successful model physics should be retained and activated")
