ITEM.name = "AKs-74u"
ITEM.description= "A short folding-stock assault rifle chambered for 5.45x39mm."
ITEM.longdesc = "The AKS-74U bridges the gap between a submachine gun and an assault rifle.\nIt was intended for use mainly with special forces, airborne infantry, rear-echelon support units and armored vehicle crews.\nIt is still used in these roles, but has been augmented by various submachine guns, and the AK-105.\nIt is a popular rifle with stalkers due to its reduced weight and slim profile allowing you to carry it with ease."
ITEM.model = "models/cotz/gamma/world/w_ak74u.mdl"
ITEM.exRender = true
ITEM.class = "cw_aks74u"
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
	pos = Vector(3.55266, -230.86115, 0.77535),
	ang = Angle(0, 90, 0),
	fov = 7.867,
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
						["Model"] = "models/cotz/gamma/world/w_ak74u.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.315, -5.042, -3.351),
						["UniqueID"] = "1080448818",
						["Bone"] = "spine 2",
						["Name"] = "ak74u",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "929130404",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_aks74u@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2926065182",
	},
},
}
