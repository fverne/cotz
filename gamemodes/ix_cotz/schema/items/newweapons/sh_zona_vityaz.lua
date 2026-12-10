ITEM.name = "PP-19 Vityaz-SN"
ITEM.description = "PP-19 Vityaz-SN, chambered for 9x19MM."
ITEM.longdesc = "A 9x19mm Parabellum submachine gun developed from the PP-19 Bizon, made in 2004 by Russian small arms manufacturer Izhmash. Based on the AK-74 and even sharing most of its parts, it is considered to be the \"MP5 of the Russian Federation\", and rightfully so, since it's used by the Spetsnaz units of the Interior Ministry, the Federal Security Service and the Federal Guard Service. This is the \"SN\" variant, which means it has a railed dust cover but no dove-tail side rail, meaning it can use NATO scopes but no Warsaw Pact scopes, it also comes with its own aftermarket foregrip."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/vityaz/w_vityaz.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.9
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_vityaz"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.56147, -207.34248, -4.80593),
	ang = Angle(0, 90, 0),
	fov = 8.422,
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
						["Model"] = "models/cotz/zona/vityaz/w_vityaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.844, -1.842, -8.76),
						["UniqueID"] = "2222711813",
						["Bone"] = "spine 2",
						["Name"] = "vityaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3765775483",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vityaz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5071894041",
	},
},
}
