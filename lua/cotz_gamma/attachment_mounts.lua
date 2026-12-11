-- Generated GAMMA attachment placements. See the attachment completion task in cotz_assets.
-- Split into client-downloadable files to stay below Garry's Mod's file limit.
local mounts = {}

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_01.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_01.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_02.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_02.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_03.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_03.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_04.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_04.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_05.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_05.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_06.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_06.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_07.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_07.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_08.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_08.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_09.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_09.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_10.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_10.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_11.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_11.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_12.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_12.lua")) do
	mounts[class] = data
end

if SERVER then AddCSLuaFile("cotz_gamma/attachment_mounts/part_13.lua") end
for class, data in pairs(include("cotz_gamma/attachment_mounts/part_13.lua")) do
	mounts[class] = data
end

return mounts
