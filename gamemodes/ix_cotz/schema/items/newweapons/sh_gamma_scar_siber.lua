ITEM.name = "FN SCAR-H (SIBER)"
ITEM.description = "FN SCAR-H (SIBER), chambered for 7.62x51mm."
ITEM.longdesc = "In early 2004, USSOCOM issued a design request for a family of assault rifles using two different calibers while keeping the parts and ergonomics nearly-identical; hence the Special Operations Forces Combat Assault Rifle \"SCAR\" was born into service. Firing the long-range, hard-hitting 7.62x51mm NATO cartridge, the selective-fire FN SCAR-H's innovative gas-operated, short-stroke piston system reduces fouling for greater reliability."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_scar_new.mdl"

ITEM.price = 44500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_scar_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.37837, -314.09724, 2.88655),
	ang = Angle(0, 90, 0),
	fov = 7.647,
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
						["Model"] = "models/cotz/gamma/world/w_scar_new.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.879, -5.665, -1.495),
						["UniqueID"] = "5040552025",
						["Bone"] = "spine 2",
						["Name"] = "scar_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1485398055",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_scar_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2249957957",
	},
},
}
