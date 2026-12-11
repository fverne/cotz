ITEM.name = "PP-19-01 'Vityaz'"
ITEM.description= "A folding-stock sub machine gun chambered for 9x19mm."
ITEM.longdesc = "The Vityaz-SN is a 9×19mm Parabellum submachine gun developed in 2004 by Izhmash (now Kalashnikov). It is based on the AK-74 and offers a high degree of parts commonality with the AK-74. The gun is directly developed from the PP-19 Bizon."
ITEM.model = "models/cotz/gamma/world/w_vityaz.mdl"
ITEM.exRender = true
ITEM.class = "cw_pp1901_vityaz"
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
	pos = Vector(-3.73267, -243.29888, 4.80072),
	ang = Angle(0, 90, 0),
	fov = 9,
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
						["Model"] = "models/cotz/gamma/world/w_vityaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.444, -5.419, -3.968),
						["UniqueID"] = "3319668768",
						["Bone"] = "spine 2",
						["Name"] = "vityaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3000570038",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_pp1901_vityaz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "735068428",
	},
},
}
