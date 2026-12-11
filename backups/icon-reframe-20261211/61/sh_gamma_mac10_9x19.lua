ITEM.name = "Ingram MAC-18 (9x19mm)"
ITEM.description = "Ingram MAC-18 converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard Ingram MAC-18."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_mac10.mdl"

ITEM.price = 6000
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 1.59
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_mac10_9x19"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.08854, -148.07825, 0.73489),
	ang = Angle(0, 90, 0),
	fov = 8.675,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_mac10.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.859, -4.862, -3.577),
						["UniqueID"] = "297253165",
						["Bone"] = "spine 2",
						["Name"] = "mac10",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3313209810",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mac10_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2731091607",
	},
},
}
