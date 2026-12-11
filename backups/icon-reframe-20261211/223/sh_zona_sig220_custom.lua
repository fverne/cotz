ITEM.name = "SIG P229 LEGION"
ITEM.description = "SIG P229 LEGION, chambered for 9x19MM."
ITEM.longdesc = "The P229 is a compact-sized, 9mm caliber chambered, upgraded P228, meant for police duty and conceal carry. Since this is the \"LEGION\" variant, it's safe to assume that this is a marvel among the Western factions like the Mercenaries. Despite being chambered in the weaker 9mm instead of the stronger .45 ACP, it's still a relatively good small pistol for those that prefer a SIG-Sauer that shoots 9mm instead of .45 ACP"
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/sig220_custom/w_sig220_custom.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.907
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_sig220_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.47935, -204.7645, -0.33213),
	ang = Angle(0, 90, 0),
	fov = 3.065,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/sig220_custom/w_sig220_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.798, 5.071, 2.852),
						["UniqueID"] = "4329595691",
						["Bone"] = "pelvis",
						["Name"] = "sig220_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1709812565",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sig220_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3082516791",
	},
},
}
