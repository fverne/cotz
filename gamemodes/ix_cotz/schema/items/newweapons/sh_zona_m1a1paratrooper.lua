ITEM.name = "M1A1 \"Paratrooper\""
ITEM.description = "M1A1 \"Paratrooper\", chambered for 5.56x45MM."
ITEM.longdesc = "The M1A1 is a variant of the M1 Carbine, specifically made by request of Airborne Troopers. Its only difference is the replacement of the solid stock with a folding one, as well as having no bayonet lug and the rearsight having two diopters instead of being adjustable. Just as effective as the M1 Carbine itself, but having slightly lower weight and better handling."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m1a1paratrooper/w_m1a1paratrooper.mdl"

ITEM.price = 28500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.2
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m1a1paratrooper"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.07379, -205.35701, 0.57264),
	ang = Angle(0, 90, 0),
	fov = 11.101,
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
						["Model"] = "models/cotz/zona/m1a1paratrooper/w_m1a1paratrooper.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.793, -3.741, -3.538),
						["UniqueID"] = "4821541703",
						["Bone"] = "spine 2",
						["Name"] = "m1a1paratrooper",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1267608377",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m1a1paratrooper@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2503473499",
	},
},
}
