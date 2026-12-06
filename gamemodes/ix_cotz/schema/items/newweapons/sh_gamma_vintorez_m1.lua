ITEM.name = "VSS Vintorez (Select Fire)"
ITEM.description = "VSS Vintorez \"Savant\", chambered for 9x39mm."
ITEM.longdesc = "Intended for various Spetsnaz troops of the Soviet Army, KGB and MVD, the VSS is quite popular among its users for its stealthy capabilities, integral suppressor and the great lethality of the heavy 9x39mm round. The \"Savant\" is an early prototype including a vertical foregrip, laser designator and significantly modified internals."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_vintorez_m1.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_vintorez_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.54186, -203.71015, 2.24806),
	ang = Angle(0, 90, 0),
	fov = 9.551,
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
						["Model"] = "models/cotz/gamma/world/w_vintorez_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.092, -5.414, -1.785),
						["UniqueID"] = "3627596912",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2889962510",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vintorez_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1650691692",
	},
},
}
