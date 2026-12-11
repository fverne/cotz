-- Generated ZONA attachment placements (cotz_assets tools/zona_weapons/zona_attachments.py).
-- Split into client-downloadable files to stay below Garry's Mod's file limit.
local mounts = {}

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_01.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_01.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_02.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_02.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_03.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_03.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_04.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_04.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_05.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_05.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_06.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_06.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_07.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_07.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_08.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_08.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_09.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_09.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_10.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_10.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_11.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_11.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_12.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_12.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_13.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_13.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_14.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_14.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_15.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_15.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_16.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_16.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_17.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_17.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_18.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_18.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_19.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_19.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_20.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_20.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_21.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_21.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_zona/attachment_mounts/part_22.lua") end
for class, data in pairs(include("cotz_zona/attachment_mounts/part_22.lua")) do
	mounts[class] = data
end

return mounts
