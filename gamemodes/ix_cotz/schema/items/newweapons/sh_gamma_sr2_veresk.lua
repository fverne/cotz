ITEM.name = "SR-2M Veresk (VERESK)"
ITEM.description = "SR-2M Veresk (VERESK), chambered for 9x21mm."
ITEM.longdesc = "The SR-2 'Veresk' is a Russian submachine gun designed to fire the 9x21mm Gyurza pistol cartridge. This weapon and its round were created as a compact weapon capable of engaging enemies wearing Russian class-II body armor (able to stop ordinary pistol bullets, such as 9x19mm Parabellum and 7.62x25mm Tokarev), and soft-skinned vehicles, at distances up to 200 metres."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr2_veresk.mdl"

ITEM.price = 18000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 1.65
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr2_veresk"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.08947, -246.57366, 0.29175),
	ang = Angle(0, 90, 0),
	fov = 6.447,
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
						["Model"] = "models/cotz/gamma/world/w_sr2_veresk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.739, -5.324, -4.907),
						["UniqueID"] = "3450683573",
						["Bone"] = "spine 2",
						["Name"] = "sr2_veresk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3116619979",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr2_veresk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1675758249",
	},
},
}
