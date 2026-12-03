ITEM.name = "FN SCAR-H \"Tactical\""
ITEM.description = "FN SCAR-H \"Tactical\", chambered for 7.62x51mm."
ITEM.longdesc = "In early 2004, USSOCOM issued a design request for a family of assault rifles using two different calibers while keeping the parts and ergonomics nearly-identical; hence the Special Operations Forces Combat Assault Rifle \"SCAR\" was born into service. Firing the long-range, hard-hitting 7.62x51mm NATO cartridge, the selective-fire FN SCAR-H's innovative gas-operated, short-stroke piston system reduces fouling for greater reliability. This model has been modified."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_scar_siber_m1.mdl"

ITEM.price = 44500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_scar_siber_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.52517, -330.22173, 3.71284),
	ang = Angle(0, 90, 0),
	fov = 7.272,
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
						["Model"] = "models/cotz/gamma/world/w_scar_siber_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.936, -5.87, -0.653),
						["UniqueID"] = "3100013622",
						["Bone"] = "spine 2",
						["Name"] = "scar_siber_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3433798728",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_scar_siber_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4346963498",
	},
},
}
