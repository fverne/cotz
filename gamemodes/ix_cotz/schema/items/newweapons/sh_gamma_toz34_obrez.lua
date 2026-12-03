ITEM.name = "TOZ-34 (Sawn-off)"
ITEM.description = "TOZ-34 (Sawn-off), chambered for 12 Gauge."
ITEM.longdesc = "Intended for professional and amateur hunting, the TOZ-34 is an over/under double-barreled shotgun that acquired the state quality mark of the USSR. The barrels and stock have been manually shortened to make the weapon lighter and more compact. Though quick to wield, its range and accuracy suffers but it is a devastating close range weapon, nonetheless."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_toz34_obrez.mdl"

ITEM.price = 4000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_toz34_obrez"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.63612, -178.88187, -0.06633),
	ang = Angle(0, 90, 0),
	fov = 7.562,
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
						["Model"] = "models/cotz/gamma/world/w_toz34_obrez.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.446, -5.345, -4.187),
						["UniqueID"] = "3835757264",
						["Bone"] = "spine 2",
						["Name"] = "toz34_obrez",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2161642158",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz34_obrez@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1324210380",
	},
},
}
