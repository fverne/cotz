ITEM.name = "MP5A2 Wood"
ITEM.description = "MP5A2 Wood, chambered for .45 ACP."
ITEM.longdesc = "A heavily modified MP5 fitted with wooden furniture and reworked to chamber .45 ACP using UMP magazines. The larger caliber hits harder than the original 9x19mm, though recoil and weight are noticeably higher. A rare custom piece, likely assembled by a skilled mechanic somewhere in the Zone."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/mp5_wood/w_mp5_wood.mdl"

ITEM.price = 14700
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_mp5_wood"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.8875, -204.83941, 0.64174),
	ang = Angle(0, 90, 0),
	fov = 8.051,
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
						["Model"] = "models/cotz/zona/mp5_wood/w_mp5_wood.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.637, -4.324, -4.03),
						["UniqueID"] = "2370576998",
						["Bone"] = "spine 2",
						["Name"] = "mp5_wood",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4179946008",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp5_wood@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4957616250",
	},
},
}
