ITEM.name = "TOZ-106"
ITEM.description = "A compact bolt-action shotgun chambered for .410 buckshot."
ITEM.longdesc = "Widely known by its vernacular name, the Death of the Chairman for its compact size, the TOZ-106 is a single-barreled .410 shotgun with a sliding breech bolt."
ITEM.category = "GAMMA Weapons (.410 Bore)"

ITEM.model = "models/cotz/gamma/world/w_toz106.mdl"

ITEM.price = 4000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 2.500
ITEM.bulletweight = 0.015

ITEM.previousAmmo = "20x70MM"
ITEM.class = "cw_cotz_gamma_toz106"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = true
ITEM.validAttachments = {"cw_anomaly_mosin"}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.09547, -277.60548, 1.55486),
	ang = Angle(0, 90, 0),
	fov = 8.5,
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
						["Model"] = "models/cotz/gamma/world/w_toz106.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.678, -5.264, -2.801),
						["UniqueID"] = "5003933928",
						["Bone"] = "spine 2",
						["Name"] = "toz106",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1043800214",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz106@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2425152244",
	},
},
}
