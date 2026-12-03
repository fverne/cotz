ITEM.name = "Karabiner 98k Forester mk.2 [Kit #1]"
ITEM.description = "Karabiner 98k Forester mk.2 [Kit #1], chambered for 7.92x33mm."
ITEM.longdesc = "One of the final developments in the long line of Mauser military rifles and the standard service rifle of the German Wehrmacht, the Kar98 was selected by Nazi Germany for its exceptional accuracy and effectiveness in long distance situations. In skilled hands with a ZF39 telescopic sight, these rifles had an effective range of up to 1000 meters. This model has been fitted with a sniper scope by MARCH, Japan."
ITEM.category = "GAMMA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/gamma/world/w_k98_mauser_kit.mdl"

ITEM.price = 19000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.200
ITEM.bulletweight = 0.037

ITEM.class = "cw_cotz_gamma_k98_mauser_kit"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.31462, -279.50975, 2.15205),
	ang = Angle(0, 90, 0),
	fov = 11.776,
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
						["Model"] = "models/cotz/gamma/world/w_k98_mauser_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.849, -5.152, -1.469),
						["UniqueID"] = "1056850173",
						["Bone"] = "spine 2",
						["Name"] = "k98_mauser_kit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5015525507",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_k98_mauser_kit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4107340513",
	},
},
}
