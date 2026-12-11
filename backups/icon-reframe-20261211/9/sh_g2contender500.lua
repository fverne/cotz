ITEM.name = "Baikal IZH 18 (23x75mm)"
ITEM.description = "Baikal IZH 18 converted to fire 23x75mm ammunition."
ITEM.longdesc = "The conversion takes 23x75mm ammunition. Check the chambering before loading rounds intended for a standard Baikal IZH 18."
ITEM.category = "ZONA Weapons (23x75mm)"

ITEM.model = "models/cotz/zona/izh18/w_izh18.mdl"

ITEM.price = 7500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_izh18_23x75"
ITEM.weaponCategory = "secondary"
ITEM.previousAmmo = ".500 Magnum"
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
						["UniqueID"] = "2545429975",
						["Bone"] = "spine 2",
						["Name"] = "izh18",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3770621249",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_izh18_23x75@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2041990395",
	},
},
}
