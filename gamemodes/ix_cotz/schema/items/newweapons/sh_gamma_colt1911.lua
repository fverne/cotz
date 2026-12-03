ITEM.name = "M1911"
ITEM.description = "An American military surplus semi-automatic pistol chambered for .45 ACP."
ITEM.longdesc = "The M1911 first came into service in the American army in 1911 and has yet to be phased out of production, this pistol is a military surplus from the Vietnam war.\nIt's very reliable even in an area as extreme as the Zone, plus the heavy round has exceptional stopping power against unarmored targets."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_colt1911.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.075
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_colt1911"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.72479, -247.87329, 0.58451),
	ang = Angle(0, 90, 0),
	fov = 2.752,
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
						["Model"] = "models/cotz/gamma/world/w_colt1911.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.974, 6.229, 2.107),
						["UniqueID"] = "4468332043",
						["Bone"] = "pelvis",
						["Name"] = "colt1911",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1578942069",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2961867799",
	},
},
}
