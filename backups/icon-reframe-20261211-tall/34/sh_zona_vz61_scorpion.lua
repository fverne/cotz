ITEM.name = "Skorpion vz.61"
ITEM.description = "Skorpion vz.61, chambered for 9x18MM."
ITEM.longdesc = "The Skorpion vz. 61 (or Sa vz. 61 Skorpion) is a Czechoslovak machine pistol developed in 1959 by Miroslav Rybar (1924–1970) and produced under the official designation Samopal vzor 61 (\"submachine gun model 1961\") by the Ceska zbrojovka arms factory in Uhersky Brod from 1963 to 1979.\nAlthough it was developed for use with security forces, the weapon was also accepted into service with the Czechoslovak Army as a personal sidearm for lower-ranking army staff, vehicle drivers, armoured vehicle personnel and special forces. Currently the weapon is in use with the armed forces of several countries as a sidearm. Originally chambered for .32 ACP but most of the models made their way into the Zone is vz.65, vz.82 chambered for 9x18mm Makarov."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/vz61_scorpion/w_vz61_scorpion.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 1.44
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_vz61_scorpion"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.41787, -205.02099, 0.16872),
	ang = Angle(0, 90, 0),
	fov = 5.135,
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
						["Model"] = "models/cotz/zona/vz61_scorpion/w_vz61_scorpion.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.208, -4.132, -4.335),
						["UniqueID"] = "2844050808",
						["Bone"] = "spine 2",
						["Name"] = "vz61_scorpion",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3178056966",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vz61_scorpion@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4619474788",
	},
},
}
