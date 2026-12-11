ITEM.name = "MP5A3"
ITEM.description = "MP5A3, chambered for 9x19MM."
ITEM.longdesc = "A compact 9x19mm submachine gun developed by Heckler and Koch. Known for its smooth recoil and reliability, the MP5 remains a favorite among mercenaries and special units operating in the Zone. This variant features the classic black polymer furniture and a retractable stock."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/mp5_black/w_mp5_black.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_mp5_black"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.15018, -204.8619, 0.41272),
	ang = Angle(0, 90, 0),
	fov = 8.319,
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
						["Model"] = "models/cotz/zona/mp5_black/w_mp5_black.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.923, -4.303, -4.229),
						["UniqueID"] = "2258441176",
						["Bone"] = "spine 2",
						["Name"] = "mp5_black",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3805543334",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp5_black@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5049043396",
	},
},
}
