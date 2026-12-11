ITEM.name = "PP-19-01 'Vityaz'"
ITEM.description= "A folding-stock sub machine gun chambered for 9x19mm."
ITEM.longdesc = "The Vityaz-SN is a 9×19mm Parabellum submachine gun developed in 2004 by Izhmash (now Kalashnikov). It is based on the AK-74 and offers a high degree of parts commonality with the AK-74. The gun is directly developed from the PP-19 Bizon."
ITEM.model = "models/cotz/zona/vityaz/w_vityaz.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_vityaz"
ITEM.weaponCategory = "primary"
ITEM.width = 3
ITEM.price = 17500
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 2.9




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(8.56147, -207.34248, -4.80593),
	ang = Angle(0, 90, 0),
	fov = 8.422,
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
						["Model"] = "models/cotz/zona/vityaz/w_vityaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.844, -1.842, -8.76),
						["UniqueID"] = "2222711813",
						["Bone"] = "spine 2",
						["Name"] = "vityaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3765775483",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vityaz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5071894041",
	},
},
}
