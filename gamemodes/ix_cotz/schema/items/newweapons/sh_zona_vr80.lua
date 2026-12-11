ITEM.name = "VR-80"
ITEM.description = "VR-80, chambered for 12 Gauge."
ITEM.longdesc = "The VR80 shotgun is a dynamic and feature-packed firearm that seamlessly blends modern design with rugged performance. Engineered with precision, this 12-gauge shotgun delivers an unparalleled shooting experience. Its durable construction and ergonomic design ensure comfortable handling, while its ambidextrous controls and adjustable gas system offer enhanced versatility. The VR80 boasts a detachable magazine and a Picatinny rail for accessory attachments, allowing users to customize their setup to suit their needs. With its exceptional reliability, accuracy, and a reputation for delivering consistent performance, the Rock Island VR80 shotgun is a top choice for enthusiasts and professionals alike, seeking a reliable and powerful shotgun option."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/vr80/w_vr80.mdl"

ITEM.price = 20600
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_vr80"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.16478, -206.20855, -3.95261),
	ang = Angle(0, 90, 0),
	fov = 12.465,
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
						["Model"] = "models/cotz/zona/vr80/w_vr80.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.386, -3.003, -8.263),
						["UniqueID"] = "5234772952",
						["Bone"] = "spine 2",
						["Name"] = "vr80",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1273873318",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vr80@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2178384324",
	},
},
}
