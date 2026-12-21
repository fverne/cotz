ITEM.name = "Skorpion (9x21mm)"
ITEM.description = "A compact submachine gun converted to 9x21mm."
ITEM.longdesc = "The small Skorpion frame carries a barrel and magazine fitted for the 9x21mm round. The folding stock keeps it short enough to carry under a coat."
ITEM.model = "models/cotz/zona/vz61_scorpion_m1/w_vz61_scorpion_m1.mdl"
ITEM.class = "cw_gepardpdw"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.width = 3
ITEM.price = 14500
ITEM.height = 1

ITEM.bulletweight = 0.010555556
ITEM.unloadedweight = 2.0




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.33156, -204.32003, 0.48252),
	ang = Angle(0, 90, 0),
	fov = 6.856,
}

ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/vz61_scorpion_m1/w_vz61_scorpion_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.101, -4.841, -4.128),
						["UniqueID"] = "4618312921",
						["Bone"] = "spine 2",
						["Name"] = "vz61_scorpion_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1999320231",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_gepardpdw@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2845372101",
	},
},
}
