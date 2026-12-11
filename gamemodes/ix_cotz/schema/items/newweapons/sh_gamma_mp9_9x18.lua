ITEM.name = "Brugger & Thomet MP9 (9x18mm)"
ITEM.description = "Brugger & Thomet MP9 converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard Brugger & Thomet MP9."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_mp9.mdl"

ITEM.price = 11100
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_mp9_9x18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.16198, -244.9223, -0.30752),
	ang = Angle(0, 90, 0),
	fov = 6.102,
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
						["Model"] = "models/cotz/gamma/world/w_mp9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.701, -5.338, -4.925),
						["UniqueID"] = "1845432764",
						["Bone"] = "spine 2",
						["Name"] = "mp9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3615511662",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp9_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1867523120",
	},
},
}
