ITEM.name = "Walther P99 (P99)"
ITEM.description = "Walther P99 (P99), chambered for 9x19mm."
ITEM.longdesc = "Legacy and innovation collide to create one of the most iconic and influential pistols in Walther's history.  High-performance and feature-rich, the P99 quickly became one of the most trusted pistols of Law Enforcement officers around the world."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/walther_p99.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.694
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_walther_p99"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.63501, -243.48134, 0.42723),
	ang = Angle(0, 90, 0),
	fov = 2.282,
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
						["Model"] = "models/cotz/gamma/world/walther_p99.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.176, 5.135, 2.392),
						["UniqueID"] = "2412428339",
						["Bone"] = "pelvis",
						["Name"] = "walther_p99",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4088353869",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_walther_p99@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5001023023",
	},
},
}
