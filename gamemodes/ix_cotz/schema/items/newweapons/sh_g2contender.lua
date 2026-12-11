ITEM.name = "Baikal IZH 18 (.45 ACP / 20 gauge)"
ITEM.description = "Baikal IZH 18 converted to fire .45 ACP cartridges or 20-gauge buckshot."
ITEM.longdesc = "The conversion takes .45 ACP or 20-gauge buckshot. Check the chambering before loading rounds intended for a standard Baikal IZH 18."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/izh18/w_izh18.mdl"

ITEM.price = 600
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_zona_izh18_45acp"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.60265, -208.35849, -5.45992),
	ang = Angle(0, 90, 0),
	fov = 13.787,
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
						["UniqueID"] = "2113919453",
						["Bone"] = "spine 2",
						["Name"] = "izh18",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "184084811",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_izh18_45acp@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2482092273",
	},
},
}
