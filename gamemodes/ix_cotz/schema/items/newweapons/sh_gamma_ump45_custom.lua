ITEM.name = "H&K UMP (2-round burst)"
ITEM.description = "UMP45 (Custom), chambered for .45 ACP."
ITEM.longdesc = "Developed as a more powerful, lighter and cheaper successor to the MP5, the UMP45 provides greater stopping power but also produces more recoil. To mitigate this issue, the UMP's cyclic rate of fire was lowered significantly. Though created to replace the MP5, both submachine guns still see production to this day with the UMP being used in more than 20 countries, worldwide."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_ump45_custom.mdl"

ITEM.price = 14700
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.48
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_ump45_custom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.23584, -316.29863, 0.09961),
	ang = Angle(0, 90, 0),
	fov = 7.617,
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
						["Model"] = "models/cotz/gamma/world/w_ump45_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.069, -6.159, -4.602),
						["UniqueID"] = "4616485590",
						["Bone"] = "spine 2",
						["Name"] = "ump45_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2001670824",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ump45_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2843005130",
	},
},
}
