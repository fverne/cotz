ITEM.name = "MP9"
ITEM.description = "MP9, chambered for 9x19MM."
ITEM.longdesc = "The MP9 is a compact and versatile submachine gun renowned for its reliability and ergonomic design. Originally developed by the German company Heckler & Koch, the MP9 has gained popularity as a reliable firearm in military and law enforcement circles. Featuring a blowback operation and chambered in 9x19mm Parabellum, the MP9 boasts a high rate of fire while maintaining manageable recoil. Its compact size, foldable stock, and ambidextrous controls make it well-suited for close-quarters combat situations. The weapon's polymer construction contributes to its lightweight nature, enhancing its portability and maneuverability. Widely recognized for its performance, the MP9 has become a favored choice for special forces units and security personnel worldwide."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/mp9_n/w_mp9_n.mdl"

ITEM.price = 17500
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_mp9_n"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.02201, -204.82314, -2.57079),
	ang = Angle(0, 90, 0),
	fov = 8.252,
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
						["Model"] = "models/cotz/zona/mp9_n/w_mp9_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.138, -4.428, -7.427),
						["UniqueID"] = "2414337738",
						["Bone"] = "spine 2",
						["Name"] = "mp9_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4094768820",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp9_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4994559190",
	},
},
}
