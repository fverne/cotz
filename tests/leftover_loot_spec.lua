-- Run from the addon root: luatex --luaonly tests/leftover_loot_spec.lua
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end

local stored, queries, entities = {}, {}, {}
PLUGIN = {GetData = function() end, SetData = function(self, value) self.saved = value end}
ix = {data = {Get = function(key, default) return stored[key] or default end,
	Set = function(key, value) stored[key] = value end}, item = {instances = {}}}
ents = {FindByClass = function() return entities end}
hook = {Run = function(_, entity) if entity.ixHideout then return false end end}
IsValid = function(value) return value ~= nil end
mysql = {Delete = function(_, name)
	local query = {name = name}
	function query:WhereIn(key, value) self[key] = value end
	function query:Where(key, value) self[key] = value end
	function query:WhereLike(_, value) self.like = value end
	function query:WhereNotLike(_, value) self.notLike = value end
	function query:Callback(callback) self.callback = callback end
	function query:Execute() queries[#queries + 1] = self end

	return query
end}
-- Standard Lua has no continue; the restore loop that uses it is not exercised here.
local file = assert(io.open("gamemodes/ix_cotz/plugins/saveitems.lua"))
local source = file:read("*a"):gsub("%f[%w]continue%f[%W]", "")
file:close()
assert(load(source, "@saveitems.lua"))()
local plugin = PLUGIN

local function spawn(id, temporary, fields)
	local entity = fields or {}
	entity.ixItemID, entity.bTemporary = id, temporary or entity.bTemporary
	entity.GetPhysicsObject, entity.GetPos, entity.GetAngles = function() end, function() end, function() end
	ix.item.instances[id] = {GetData = function() return temporary end}
	entities[#entities + 1] = entity
end
local function recorded() return table.concat(stored.temporaryitems, ",") end

plugin:LoadData()
check(#queries == 0, "a first start has nothing to delete")
spawn(1, true)
spawn(2, false)
spawn(3, true, {ixHideout = 9})
spawn(4, true)
spawn(5, false, {bTemporary = true})
plugin:SaveData()
check(recorded() == "1,4", "only flagged loot outside hideouts is recorded")
check(#plugin.saved == 1 and plugin.saved[1][1] == 2, "dropped items are still saved normally")

plugin:LoadData()
check(#queries == 0, "loot still in play is left alone when a map cleanup reloads data")

ix.item.instances, entities = {}, {}
plugin:LoadData()
local query = queries[1]
check(query.name == "ix_items" and table.concat(query.item_id, ",") == "1,4" and query.inventory_id == 0,
	"a restart deletes the recorded rows that are still in the world")
check(query.like == '"bTemporary":true' and query.notLike == '"cotzHideout"',
	"the rows must still be temporary and outside hideouts")
spawn(6, true)
plugin:SaveData()
check(recorded() == "1,4,6", "unconfirmed rows stay on record")
query.callback()
plugin:SaveData()
check(recorded() == "6", "confirmed rows are forgotten")
print("leftover loot: " .. checks .. " checks passed")
