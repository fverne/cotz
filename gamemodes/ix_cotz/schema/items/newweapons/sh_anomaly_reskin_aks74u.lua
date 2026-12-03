ITEM.name = "AKs-74u"
ITEM.description= "A short folding-stock assault rifle chambered for 5.45x39mm."
ITEM.longdesc = "The AKS-74U bridges the gap between a submachine gun and an assault rifle.\nIt was intended for use mainly with special forces, airborne infantry, rear-echelon support units and armored vehicle crews.\nIt is still used in these roles, but has been augmented by various submachine guns, and the AK-105.\nIt is a popular rifle with stalkers due to its reduced weight and slim profile allowing you to carry it with ease."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_ak74u.mdl"
ITEM.class = "cw_cotz_anomaly_aks74u"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "primary"
ITEM.price = 12750
ITEM.width = 4
ITEM.height = 2
ITEM.validAttachments = {"md_kobra", "md_pso1", "md_microt1","md_eotech","md_aimpoint","md_cmore","md_schmidt_shortdot","md_acog","md_reflex","md_pbs1","md_foregrip", "md_nightforce_nxs"}

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 2.7




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(3.2, -205, 1.1),
	ang = Angle(0, 90, 0),
	fov = 7.9,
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
						["Angles"] = Angle(180, 0, 0),
						["Position"] =	Vector(4.093, -3.807, -4.414),
						["Model"] = "models/flaymi/anomaly/weapons/w_models/wpn_ak74u.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["EditorExpand"] = true,
						["UniqueID"] = "3543445691",
						["Bone"] = "spine 2",
						["Name"] = "aks74u",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1059632402",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_aks74u@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1513482183",
		["EditorExpand"] = true,
	},
},
}
