ITEM.name = "Desert Tech MDR 7.62x51"
ITEM.description = "Desert Tech MDR 7.62x51, chambered for 7.62x51MM."
ITEM.longdesc = "A bullpup rifle with its magazine behind the grip and a long top rail."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/dtmdr_black/w_dtmdr_black.mdl"

ITEM.price = 40000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.12
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_dtmdr_black"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.06051, -204.89912, -1.9557),
	ang = Angle(0, 90, 0),
	fov = 6.868,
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
						["Model"] = "models/cotz/zona/dtmdr_black/w_dtmdr_black.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.058, -4.235, -5.932),
						["UniqueID"] = "1532417692",
						["Bone"] = "spine 2",
						["Name"] = "dtmdr_black",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5085740770",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_dtmdr_black@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3783525504",
	},
},
}
