ITEM.name = "MP5A3 \"Frasier\""
ITEM.description = "MP5A3 \"Frasier\", chambered for .45 ACP."
ITEM.longdesc = "One of the most famous and widespread firearms of its class, the MP5's compactness, accuracy and reliability have made it a favorite of numerous military, law enforcement, intelligence and security organizations the world over. The A3 variant is fitted with a retractable metal stock further increasing the weapon's CQB capabilities. The \"Frasier\" features a vertical foregrip and fires the more powerful .45 ACP."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_mp5_nimble.mdl"

ITEM.price = 16200
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_mp5_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.98099, -252.03095, 1.44952),
	ang = Angle(0, 90, 0),
	fov = 7.129,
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
						["Model"] = "models/cotz/gamma/world/w_mp5_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.659, -5.451, -3.303),
						["UniqueID"] = "4734127458",
						["Bone"] = "spine 2",
						["Name"] = "mp5_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1849951516",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2690793342",
	},
},
}
