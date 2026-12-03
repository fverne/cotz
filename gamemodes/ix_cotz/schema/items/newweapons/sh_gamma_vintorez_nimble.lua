ITEM.name = "VSS Vintorez (Nimble)"
ITEM.description = "VSS Vintorez (Nimble), chambered for 9x39mm."
ITEM.longdesc = "Intended for various Spetsnaz troops of the Soviet Army, KGB and MVD, the VSS is quite popular among its users for its stealthy capabilities, integral suppressor and the great lethality of the heavy 9x39mm round. The \"Tide\" has been extensively modified and fitted with a 1PN93 scope."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/vintorez_nimble.mdl"

ITEM.price = 46500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.59
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_vintorez_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.31907, -208.47384, 0.9149),
	ang = Angle(0, 90, 0),
	fov = 10.720,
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
						["Model"] = "models/cotz/gamma/world/vintorez_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.064, -4.765, -3.085),
						["UniqueID"] = "5197859086",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1369969008",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vintorez_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2080232210",
	},
},
}
