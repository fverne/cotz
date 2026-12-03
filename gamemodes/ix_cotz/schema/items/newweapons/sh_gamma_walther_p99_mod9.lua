ITEM.name = "Walther P99 Custom [Kit #2]"
ITEM.description = "Walther P99 Custom [Kit #2], chambered for 9x19mm."
ITEM.longdesc = "Legacy and innovation collide to create one of the most iconic and influential pistols in Walther's history.  High-performance and feature-rich, the P99 quickly became one of the most trusted pistols of Law Enforcement officers around the world. Includes a threaded barrel, tritium sights and laser designator."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/walther_p99_mod9.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.860
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_walther_p99_mod9"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.91746, -264.07036, 0.43618),
	ang = Angle(0, 90, 0),
	fov = 2.220,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/walther_p99_mod9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.227, 5.423, 2.348),
						["UniqueID"] = "2663459036",
						["Bone"] = "pelvis",
						["Name"] = "walther_p99_mod9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3401052322",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_walther_p99_mod9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4648219328",
	},
},
}
