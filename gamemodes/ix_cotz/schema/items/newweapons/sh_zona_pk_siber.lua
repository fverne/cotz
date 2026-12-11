ITEM.name = "PK"
ITEM.description = "PK, chambered for 7.62x54MMR."
ITEM.longdesc = "The PK (Pulemyot Kalashnikova, or \"Kalashnikov's machine gun\"), is a belt-fed general-purpose machine gun, chambered for the 7.62?54mmR rimmed cartridge. Designed in the Soviet Union and currently in production in Russia, the original PK machine gun was introduced in 1961 and the improved PKM variant was introduced in 1969. The PK was designed to replace the SGM and RP-46 machine guns that were previously in Soviet service. The weapon remains in use as a front-line infantry and vehicle-mounted weapon with Russia's armed forces and has also been exported extensively and produced in several other countries under license."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/pk_siber/w_pk_siber.mdl"

ITEM.price = 50000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 9
ITEM.bulletweight = 0.036

ITEM.class = "cw_cotz_zona_pk_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.07418, -205.60582, -0.27907),
	ang = Angle(0, 90, 0),
	fov = 13.534,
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
						["Model"] = "models/cotz/zona/pk_siber/w_pk_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.885, -3.509, -4.389),
						["UniqueID"] = "4224532833",
						["Bone"] = "spine 2",
						["Name"] = "pk_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1738791199",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pk_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3053587325",
	},
},
}
