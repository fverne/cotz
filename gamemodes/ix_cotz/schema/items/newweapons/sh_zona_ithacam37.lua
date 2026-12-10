ITEM.name = "Ithaca M37 \"Riot\""
ITEM.description = "Ithaca M37 \"Riot\", chambered for 12 Gauge."
ITEM.longdesc = "The Ithaca M37 is one of most recognized pump-action shotguns of the United States, made in large numbers for civilians, police and military. Based on a 1915 patent by firearms designer, John Browning, for a shotgun initially named the Remington Model 17, it utilizes a novel combination ejection and loading port on the bottom of the gun, which leaves the sides closed to the elements. With a 4-round tubular and a simple design that lasted since 1937, this is a worthy cheap weapon to acquire."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/ithacam37/w_ithacam37.mdl"

ITEM.price = 10200
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.89
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ithacam37"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.80626, -204.74062, -1.23356),
	ang = Angle(0, 90, 0),
	fov = 13.691,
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
						["Model"] = "models/cotz/zona/ithacam37/w_ithacam37.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.752, -4.435, -5.68),
						["UniqueID"] = "1142329556",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4829448362",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ithacam37@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3989420744",
	},
},
}
