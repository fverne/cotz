ITEM.name = "VSS Vintorez \"Venal\""
ITEM.description = "VSS Vintorez \"Venal\", chambered for 9x39mm."
ITEM.longdesc = "Intended for various Spetsnaz troops of the Soviet Army, KGB and MVD, the VSS is quite popular among its users for its stealthy capabilities, integral suppressor and the great lethality of the heavy 9x39mm round. This model is an early prototype. This model includes a vertical foregrip and laser designator and was made and extensively modified on request for an unknown member of the mercenaries. The workmanship is absolutely exceptional."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_vintorez_m2.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.0
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_vintorez_m2"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.56263, -203.6863, 0.67),
	ang = Angle(0, 90, 0),
	fov = 9.534,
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
						["Model"] = "models/cotz/gamma/world/w_vintorez_m2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.287, -5.449, -3.351),
						["UniqueID"] = "3910185709",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_m2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2095667859",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vintorez_m2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1388030193",
	},
},
}
