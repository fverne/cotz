ITEM.name = "Karabiner 43"
ITEM.description = "Karabiner 43, chambered for 7.92x33MM."
ITEM.longdesc = "Adopting a simple gas-operated mechanism from Soviet SVT rifles, Nazi Germany developed the Gewehr 43 semi-automatic rifle. It was renamed Karabiner 43 in 1944. Equipped with the ZF 4 telescopic sight, it is an effective sniper rifle."
ITEM.category = "ZONA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/zona/g43/w_g43.mdl"

ITEM.price = 19000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.33
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_g43"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.64317, -205.11623, -4.09466),
	ang = Angle(0, 90, 0),
	fov = 12.361,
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
						["Model"] = "models/cotz/zona/g43/w_g43.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.834, -3.975, -7.337),
						["UniqueID"] = "3667907163",
						["Bone"] = "spine 2",
						["Name"] = "g43",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2933471781",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_g43@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1626015815",
	},
},
}
