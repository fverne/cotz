ITEM.name = "VSS \"Savant\""
ITEM.description = "VSS \"Savant\", chambered for 9x39MM."
ITEM.longdesc = "Intended for various Spetsnaz troops of the Soviet Army, KGB and MVD, the VSS is quite popular among its users for its stealthy capabilities, integral suppressor and the great lethality of the heavy 9x39mm round. The \"Savant\" is an early prototype including a vertical foregrip, laser designator and significantly modified internals."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/vintorez_m1/w_vintorez_m1.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_vintorez_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.26689, -204.42723, 0.14875),
	ang = Angle(0, 90, 0),
	fov = 12.482,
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
						["Model"] = "models/cotz/zona/vintorez_m1/w_vintorez_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.948, -4.611, -2.855),
						["UniqueID"] = "2183934689",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3863272095",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vintorez_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5240727805",
	},
},
}
