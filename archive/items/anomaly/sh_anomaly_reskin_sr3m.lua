ITEM.name = "SR-3M 'Vikhr'"
ITEM.description= "A special forces assault rifle chambered for 9x39mm."
ITEM.longdesc = "The SR-3M 'Vikhr' is based on the AS 'Val' silenced assault rifle but lacks an integral suppressor and has a newly-designed folding stock and cocking handle for ease of concealed carry.\nThe iron sights have also been relocated to the upper front handguard as opposed to being located on the suppressor, apparently for when the gun is used without the suppressor attached."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_vihr_w.mdl"
ITEM.class = "cw_cotz_anomaly_sr3m"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "primary"
ITEM.price = 45000
ITEM.width = 4
ITEM.height = 2
ITEM.validAttachments = {"md_kobra","md_microt1","md_eotech","md_aimpoint","md_cmore","md_schmidt_shortdot","md_acog","md_pso1","md_reflex","md_pbs1", "md_nightforce_nxs"}

ITEM.bulletweight = 0.026428571
ITEM.unloadedweight = 2.2




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(0.6, -205, 3.5),
	ang = Angle(0, 90, 0),
	fov = 7.2,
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
						["Angles"] = Angle(-12, 0, 180),
						["Position"] = Vector(-2.7, -2.55, -6.3),
						["Model"] = "models/flaymi/anomaly/weapons/w_models/wpn_vihr_w.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["EditorExpand"] = true,
						["UniqueID"] = "7767986673",
						["Bone"] = "spine 2",
						["Name"] = "vikhr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1275664522",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_sr3m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2775647898",
		["EditorExpand"] = true,
	},
},
}
