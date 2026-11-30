AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "spiderbug"

ENT.MetroSkins = {0, 1}

-- Males hatch with a random share of their plating; each remaining plate stops more of a bullet.
local PLATES = {
	"ara_body", "ara_helmet", "ara_plate_tail",
	"ara_plate_fr_leg", "ara_plate_fl_leg", "ara_plate_br_leg", "ara_plate_bl_leg",
}
local PLATE_RESISTANCE = 3

function ENT:MetroInit()
	local resistance = 8
	for _, name in ipairs(PLATES) do
		local group = self:FindBodygroupByName(name)
		if group >= 0 then
			if math.random(2) == 1 then
				-- The second bodygroup option is the bare limb.
				self:SetBodygroup(group, 1)
			else
				resistance = resistance + PLATE_RESISTANCE
			end
		end
	end
	self.BR = resistance
end
