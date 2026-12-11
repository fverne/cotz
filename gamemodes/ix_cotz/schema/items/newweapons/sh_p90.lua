ITEM.name = "FN P90"
ITEM.description= "A sub machine gun chambered in 5.7x28mm."
ITEM.longdesc = "The FN P90 is the sister gun to the FN FiveSeven pistol, developed alongside it and its special cartridge, the 5.7x28mm.\nIntending to replace the classic 9x19mm pistol round, it hasn't quite worked out yet, making this a niche weapon.\nThe weapon is rare and so is its ammo."
ITEM.model = "models/cotz/gamma/world/w_p90.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_p90"
ITEM.weaponCategory = "primary"
ITEM.price = 19000
ITEM.width = 3
ITEM.height = 2

ITEM.bulletweight = 0.0045
ITEM.unloadedweight = 2.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(-1.71603, -250.76249, 2.52119),
	ang = Angle(0, 90, 0),
	fov = 5.281,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_p90.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.933, -5.278, -1.998),
						["UniqueID"] = "2512956348",
						["Bone"] = "spine 2",
						["Name"] = "p90",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3805256490",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_p90@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2076625552",
	},
},
}
