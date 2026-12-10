ITEM.name = "SR-2M Veresk (Modernized)"
ITEM.description = "SR-2M Veresk (Modernized), chambered for 9x21MM."
ITEM.longdesc = "The SR-2 'Veresk' is a Russian submachine gun designed to fire the 9x21mm Gyurza pistol cartridge. This weapon and its round were created as a compact weapon capable of engaging enemies wearing Russian class-II body armor (able to stop ordinary pistol bullets, such as 9x19mm Parabellum and 7.62x25mm Tokarev), and soft-skinned vehicles, at distances up to 200 metres."
ITEM.category = "ZONA Weapons (9x21mm)"

ITEM.model = "models/cotz/zona/sr2_m1/w_sr2_m1.mdl"

ITEM.price = 18000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 1.86
ITEM.bulletweight = 0.01714

ITEM.class = "cw_cotz_zona_sr2_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.91981, -204.09334, -1.96848),
	ang = Angle(0, 90, 0),
	fov = 6.469,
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
						["Model"] = "models/cotz/zona/sr2_m1/w_sr2_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.934, -5.056, -6.054),
						["UniqueID"] = "1779720344",
						["Bone"] = "spine 2",
						["Name"] = "sr2_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4259166438",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sr2_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3485952644",
	},
},
}
