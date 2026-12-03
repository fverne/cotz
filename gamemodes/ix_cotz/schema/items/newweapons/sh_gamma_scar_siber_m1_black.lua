ITEM.name = "FN SCAR-H \"Tactical Black\""
ITEM.description = "FN SCAR-H \"Tactical Black\", chambered for 7.62x51mm."
ITEM.longdesc = "In early 2004, USSOCOM issued a design request for a family of assault rifles using two different calibers while keeping the parts and ergonomics nearly-identical; hence the Special Operations Forces Combat Assault Rifle \"SCAR\" was born into service. Firing the long-range, hard-hitting 7.62x51mm NATO cartridge, the selective-fire FN SCAR-H's innovative gas-operated, short-stroke piston system reduces fouling for greater reliability. This model has been modified."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_scar_siber_m1_black.mdl"

ITEM.price = 44500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.68
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_scar_siber_m1_black"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.81882, -204.00973, 2.16769),
	ang = Angle(0, 90, 0),
	fov = 7.399,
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
						["Model"] = "models/cotz/gamma/world/w_scar_siber_m1_black.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.453, -5.055, -2.801),
						["UniqueID"] = "3163973960",
						["Bone"] = "spine 2",
						["Name"] = "scar_siber_m1_black",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2824581430",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_scar_siber_m1_black@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1984525140",
	},
},
}
