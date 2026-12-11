ITEM.name = "Karabiner 98 Kurz (with silencer adapter)"
ITEM.description = "Karabiner 98 Kurz (with silencer adapter), chambered for 7.92x33MM."
ITEM.longdesc = "During World War II, certain Karabiner 98k rifles were selected for their exceptional accuracy and fitted with the ZF39 telescopic sight. These rifles were used by Nazi Germany as sniper rifles. In skilled hands, they had an effective range of up to 1000 metres."
ITEM.category = "ZONA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/zona/karabiner98k_silen98/w_karabiner98k_silen98.mdl"

ITEM.price = 19000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.85
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_karabiner98k_silen98"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.4568, -205.46307, 0.27477),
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
						["Model"] = "models/cotz/zona/karabiner98k_silen98/w_karabiner98k_silen98.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.199, -3.623, -3.684),
						["UniqueID"] = "3554587567",
						["Bone"] = "spine 2",
						["Name"] = "karabiner98k_silen98",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2954058705",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_karabiner98k_silen98@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1571924403",
	},
},
}
