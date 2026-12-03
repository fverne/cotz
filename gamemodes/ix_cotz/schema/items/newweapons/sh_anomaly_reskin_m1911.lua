ITEM.name = "M1911"
ITEM.description= "An American military surplus semi-automatic pistol chambered for .45 ACP."
ITEM.longdesc = "The M1911 first came into service in the American army in 1911 and has yet to be phased out of production, this pistol is a military surplus from the Vietnam war.\nIt's very reliable even in an area as extreme as the Zone, plus the heavy round has exceptional stopping power against unarmored targets."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_colt1911_w.mdl"
ITEM.class = "cw_cotz_anomaly_m1911"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "secondary"
ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.validAttachments = {"md_microt1","md_eotech","md_rmr","md_cobram2"}

ITEM.bulletweight = 0.020714286
ITEM.unloadedweight = 1.12




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.2, -205, 3),
	ang = Angle(0, 90, 0),
	fov = 3.2,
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
						["Model"] = "models/flaymi/anomaly/weapons/w_models/wpn_colt1911_w.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["Position"] = Vector(-8.071, 9.525, 0.823),
						["EditorExpand"] = true,
						["UniqueID"] = "3589733835",
						["Bone"] = "pelvis",
						["Name"] = "m1911",
						["Angles"] = Angle(0, -90, -30),
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1640773902",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_m1911@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1973887467",
		["EditorExpand"] = true,
	},
},
}
