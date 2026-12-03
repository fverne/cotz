ITEM.name = "UMP45"
ITEM.description = "UMP45, chambered for .45 ACP."
ITEM.longdesc = "Developed as a more powerful, lighter and cheaper successor to the MP5, the UMP45 provides greater stopping power but also produces more recoil. To mitigate this issue, the UMP's cyclic rate of fire was lowered significantly. Though created to replace the MP5, both submachine guns still see production to this day with the UMP being used in more than 20 countries, worldwide."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_ump45.mdl"

ITEM.price = 14700
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.48
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_ump45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.61917, -302.54902, 0.50968),
	ang = Angle(0, 90, 0),
	fov = 7.962,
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
						["Model"] = "models/cotz/gamma/world/w_ump45.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.41, -6.102, -4.264),
						["UniqueID"] = "1752477725",
						["Bone"] = "spine 2",
						["Name"] = "ump45",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4236077155",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ump45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3525810689",
	},
},
}
