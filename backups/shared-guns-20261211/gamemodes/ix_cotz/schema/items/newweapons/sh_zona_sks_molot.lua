ITEM.name = "SKS Molot"
ITEM.description = "SKS Molot, chambered for 7.62x39MM."
ITEM.longdesc = "A semi-automatic, gas-operated, self-loading carbine used primarily during the Cold War, the SKS still sees service today with second-line and reserve army units. As it lacked a fire select and was limited to 10 rounds, it was made obsolete by the AK-47. This model has been modified to use 7.62x39mm."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/sks_molot/w_sks_molot.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_sks_molot"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.57048, -205.27021, -1.0742),
	ang = Angle(0, 90, 0),
	fov = 10.918,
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
						["Model"] = "models/cotz/zona/sks_molot/w_sks_molot.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.469, -3.854, -5.118),
						["UniqueID"] = "3571687663",
						["Bone"] = "spine 2",
						["Name"] = "sks_molot",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2970515601",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sks_molot@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1589160691",
	},
},
}
