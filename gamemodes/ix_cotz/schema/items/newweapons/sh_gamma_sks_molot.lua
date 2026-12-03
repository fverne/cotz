ITEM.name = "SKS Molot"
ITEM.description = "SKS Molot, chambered for 7.62x39mm."
ITEM.longdesc = "A semi-automatic, gas-operated, self-loading carbine used primarily during the Cold War, the SKS still sees service today with second-line and reserve army units. As it lacked a fire select and was limited to 10 rounds, it was made obsolete by the AK-47. This model has been modified to use 7.62x39mm."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_sks_molot.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.600
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_sks_molot"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.6235, -201.29464, 0.54052),
	ang = Angle(0, 90, 0),
	fov = 11.067,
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
						["Model"] = "models/cotz/gamma/world/w_sks_molot.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.35, -4.989, -3.372),
						["UniqueID"] = "4181138107",
						["Bone"] = "spine 2",
						["Name"] = "sks_molot",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2369909445",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sks_molot@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1130639527",
	},
},
}
