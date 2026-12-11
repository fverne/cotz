ITEM.name = "CQ M311"
ITEM.description = "CQ M311, chambered for 5.56x45MM."
ITEM.longdesc = "The Norinco CQ M311 Rifle is a modern firearm renowned for its exceptional performance and versatility. Manufactured by China North Industries Corporation (Norinco), this rifle showcases a robust design and impeccable engineering. Chambered in various popular calibers, it boasts a reliable semi-automatic action, making it suitable for a range of applications including sport shooting, law enforcement, and civilian use. With a focus on accuracy, durability, and ergonomic features, the Norinco CQ M311 Rifle stands as a testament to Norinco's commitment to delivering a high-quality and adaptable firearm solution."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/norinco_m311/w_norinco_m311.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.21
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_norinco_m311"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.83424, -206.77122, -3.36522),
	ang = Angle(0, 90, 0),
	fov = 11.258,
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
						["Model"] = "models/cotz/zona/norinco_m311/w_norinco_m311.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.95, -2.355, -7.066),
						["UniqueID"] = "1296095910",
						["Bone"] = "spine 2",
						["Name"] = "norinco_m311",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5254951640",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_norinco_m311@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3884839098",
	},
},
}
