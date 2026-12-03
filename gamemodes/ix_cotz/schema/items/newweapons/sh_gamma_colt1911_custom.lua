ITEM.name = "Colt 1911 Nightsword Custom (NSC)"
ITEM.description = "Colt 1911 Nightsword Custom (NSC), chambered for .45 ACP."
ITEM.longdesc = "Designed by John Browning, the M1911 is an extremely reliable and robust pistol that remained the standard-issue side arm of the US military from 1911 to 1985. To this day, it remains very popular for military, police and civilian use around the world."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_colt1911_custom.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.075
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_colt1911_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.11869, -269.20663, 0.54308),
	ang = Angle(0, 90, 0),
	fov = 2.805,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_colt1911_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.159, 6.681, 2.131),
						["UniqueID"] = "4624546608",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1875645262",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2650394924",
	},
},
}
