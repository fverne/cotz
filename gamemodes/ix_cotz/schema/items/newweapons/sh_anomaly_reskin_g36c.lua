ITEM.name = "HK G36C"
ITEM.description= "An assault rifle that fires 5.56x45mm rounds."
ITEM.longdesc = "This subcarbine model is a further development of the G36K.\nIt has a shorter barrel than the G36K, and a four-prong open-type flash hider.\nThe extremely short barrel forced designers to move the gas block closer to the muzzle end and reduce the length of the gas piston operating rod.\nThe handguard and stock were also shortened and the fixed carry handle (with optics) was replaced with a carrying handle with an integrated Picatinny rail."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_g36k_w.mdl"
ITEM.class = "cw_cotz_anomaly_g36c"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "primary"
ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.validAttachments = {"md_saker"}

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 2.82




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.7, -205, 5.9),
	ang = Angle(0, 90, 0),
	fov = 9.2,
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
						["Position"] = Vector(14.673, -3.559, -1.334),
						["Model"] = "models/flaymi/anomaly/weapons/w_models/wpn_g36k_w.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["EditorExpand"] = true,
						["UniqueID"] = "7809869091",
						["Bone"] = "spine 2",
						["Name"] = "g36c",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1237780642",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_g36c@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2784642348",
		["EditorExpand"] = true,
	},
},
}
