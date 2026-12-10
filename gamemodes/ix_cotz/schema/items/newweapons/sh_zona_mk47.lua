ITEM.name = "MK47 MUTANT"
ITEM.description = "MK47 MUTANT, chambered for 7.62x39MM."
ITEM.longdesc = "An AR-style rifle built to take curved AK magazines."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/mk47/w_mk47.mdl"

ITEM.price = 21000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.26
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_mk47"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(21.11832, -207.20559, -6.58467),
	ang = Angle(0, 90, 0),
	fov = 12.685,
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
						["Model"] = "models/cotz/zona/mk47/w_mk47.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(26.521, -1.851, -9.141),
						["UniqueID"] = "3974557228",
						["Bone"] = "spine 2",
						["Name"] = "mk47",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2568103506",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mk47@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1186192432",
	},
},
}
