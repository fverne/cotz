ITEM.name = "Desert Tech MDR 7.62x51 (Suppressed)"
ITEM.description = "Desert Tech MDR 7.62x51 (Suppressed), chambered for 7.62x51mm."
ITEM.longdesc = "The black MDR keeps its magazine behind the grip and ejects forward, away from the shooter's face."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_dtmdr_black_sup.mdl"

ITEM.price = 40000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.62
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_dtmdr_black_sup"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.26879, -254.37858, 2.64342),
	ang = Angle(0, 90, 0),
	fov = 6.983,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_dtmdr_black_sup.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.937, -5.612, -3.239),
						["UniqueID"] = "1711779523",
						["Bone"] = "spine 2",
						["Name"] = "dtmdr_black_sup",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4327630525",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_dtmdr_black_sup@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3419708639",
	},
},
}
