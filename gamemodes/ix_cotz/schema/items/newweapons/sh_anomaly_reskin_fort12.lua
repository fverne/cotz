ITEM.name = "Fort-12"
ITEM.description= "A semi-automatic pistol chambered for 9x18mm."
ITEM.longdesc = "An Ukranian-made service pistol that has been adopted by many east-block countries.\nAlmost as common as the PMm and is more popular due to its larger magazine capacity."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_fort_w.mdl"
ITEM.class = "cw_cotz_anomaly_fort12"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 1500
ITEM.height = 1
ITEM.validAttachments = {"md_microt1","md_eotech","md_rmr","md_tundra9mm"}

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 0.830




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.3, -205, 3.6),
	ang = Angle(0, 90, 0),
	fov = 3.5,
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
						["Model"] = "models/flaymi/anomaly/weapons/w_models/wpn_fort_w.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["Position"] = Vector(-8.36, 8.792, 0.84),
						["EditorExpand"] = true,
						["UniqueID"] = "3540503835",
						["Bone"] = "pelvis",
						["Name"] = "fort17",
						["Angles"] = Angle(0, 270, -30),
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1640768762",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_fort12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1170487467",
		["EditorExpand"] = true,
	},
},
}
