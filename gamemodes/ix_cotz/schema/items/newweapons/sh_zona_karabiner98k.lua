ITEM.name = "Karabiner 98 Kurz"
ITEM.description = "Karabiner 98 Kurz, chambered for 7.92x33MM."
ITEM.longdesc = "During World War II, certain Karabiner 98k rifles were selected for their exceptional accuracy and fitted with the ZF39 telescopic sight. These rifles were used by Nazi Germany as sniper rifles. In skilled hands, they had an effective range of up to 1000 metres."
ITEM.category = "ZONA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/zona/karabiner98k/w_karabiner98k.mdl"

ITEM.price = 19000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.7
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_karabiner98k"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.25057, -205.46307, 0.27477),
	ang = Angle(0, 90, 0),
	fov = 14.841,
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
						["Model"] = "models/cotz/zona/karabiner98k/w_karabiner98k.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.988, -3.612, -3.596),
						["UniqueID"] = "4780776069",
						["Bone"] = "spine 2",
						["Name"] = "karabiner98k",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1224487675",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_karabiner98k@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2527719577",
	},
},
}
