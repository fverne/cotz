ITEM.name = "FN P90"
ITEM.description= "A sub machine gun chambered in 5.7x28mm."
ITEM.longdesc = "The FN P90 is the sister gun to the FN FiveSeven pistol, developed alongside it and its special cartridge, the 5.7x28mm.\nIntending to replace the classic 9x19mm pistol round, it hasn't quite worked out yet, making this a niche weapon.\nThe weapon is rare and so is its ammo."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_p90_w.mdl"
ITEM.class = "cw_cotz_anomaly_p90"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "primary"
ITEM.price = 19000
ITEM.width = 3
ITEM.height = 2
ITEM.validAttachments = {"md_microt1","md_eotech","md_aimpoint","md_cmore","md_reflex","md_tundra9mm", "md_schmidt_shortdot", "md_acog", "md_nightforce_nxs"}

ITEM.bulletweight = 0.0045
ITEM.unloadedweight = 2.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(-2.5, -205, 6.4),
	ang = Angle(0, 90, 0),
	fov = 6.6,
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
						["Angles"] = Angle(0, 180, 180),
						["Position"] = Vector(11.188, -3.675, -0.658),
						["Model"] = "models/flaymi/anomaly/weapons/w_models/wpn_p90_w.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["EditorExpand"] = true,
						["UniqueID"] = "8544325862",
						["Bone"] = "spine 2",
						["Name"] = "p90",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1036853001",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_p90@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "8530011483",
		["EditorExpand"] = true,
	},
},
}
