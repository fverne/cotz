ITEM.name = "Baikal IZH 18"
ITEM.description = "Baikal IZH 18, chambered for 12 Gauge."
ITEM.longdesc = "The IZH-18 shotgun is a reliable and versatile firearm that has gained popularity for its simplicity and effectiveness. This break-action, single-barrel shotgun is known for its rugged construction and ease of use, making it a popular choice for hunting, sport shooting, and personal defense. However, this weapon is ditched for more practical weapons for use in the zone."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/izh18/w_izh18.mdl"

ITEM.price = 4400
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_izh18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.60265, -208.35849, -5.45992),
	ang = Angle(0, 90, 0),
	fov = 13.293,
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
						["Model"] = "models/cotz/zona/izh18/w_izh18.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.909, -0.761, -8.765),
						["UniqueID"] = "1335269040",
						["Bone"] = "spine 2",
						["Name"] = "izh18",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5290819278",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_izh18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3846816940",
	},
},
}
