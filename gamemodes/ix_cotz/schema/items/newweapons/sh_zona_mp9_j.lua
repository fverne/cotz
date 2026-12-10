ITEM.name = "MP9 \"Tactical\""
ITEM.description = "MP9 \"Tactical\", chambered for 9x19MM."
ITEM.longdesc = "The MP9 Tactical variant is an enhanced version of the renowned submachine gun, now equipped with advanced tactical features to meet the demands of modern warfare. Developed by Heckler & Koch, this variant incorporates a tactical laser aiming device for improved target acquisition in low-light conditions and close-quarters engagements. The standard magazine capacity has been upgraded to a 40-round capacity, providing sustained firepower without the need for frequent reloads. The compact design, foldable stock, and ambidextrous controls remain, ensuring versatility and ease of use. This combination of firepower, precision, and maneuverability makes the MP9 Tactical a preferred choice for elite military and law enforcement units operating in dynamic and high-threat environments."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/mp9_j/w_mp9_j.mdl"

ITEM.price = 3500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_mp9_j"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.02407, -205.81881, -3.12807),
	ang = Angle(0, 90, 0),
	fov = 8.390,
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
						["Model"] = "models/cotz/zona/mp9_j/w_mp9_j.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.191, -3.443, -8.002),
						["UniqueID"] = "3684498137",
						["Bone"] = "spine 2",
						["Name"] = "mp9_j",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2278822567",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp9_j@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1441910981",
	},
},
}
