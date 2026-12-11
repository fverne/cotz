ITEM.name = "AKs-74u"
ITEM.description= "A short folding-stock assault rifle chambered for 5.45x39mm."
ITEM.longdesc = "The AKS-74U bridges the gap between a submachine gun and an assault rifle.\nIt was intended for use mainly with special forces, airborne infantry, rear-echelon support units and armored vehicle crews.\nIt is still used in these roles, but has been augmented by various submachine guns, and the AK-105.\nIt is a popular rifle with stalkers due to its reduced weight and slim profile allowing you to carry it with ease."
ITEM.model = "models/cotz/zona/ak74u/w_ak74u.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_ak74u"
ITEM.weaponCategory = "primary"
ITEM.price = 12750
ITEM.width = 4
ITEM.height = 2

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 2.7




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(-2.74973, -205.84336, -4.03793),
	ang = Angle(0, 90, 0),
	fov = 8.285,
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
						["Model"] = "models/cotz/zona/ak74u/w_ak74u.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.534, -3.473, -9.212),
						["UniqueID"] = "3709738329",
						["Bone"] = "spine 2",
						["Name"] = "ak74u",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2303915303",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74u@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1467035461",
	},
},
}
