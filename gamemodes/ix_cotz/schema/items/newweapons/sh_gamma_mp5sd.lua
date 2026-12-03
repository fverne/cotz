ITEM.name = "MP5SD6"
ITEM.description = "MP5SD6, chambered for 9x19mm."
ITEM.longdesc = "One of the most famous and widespread firearms of its class, the MP5's compactness, accuracy and reliability have made it a favorite of numerous military, law enforcement, intelligence and security organizations the world over. The A3 variant is fitted with a retractable metal stock further increasing the weapon's CQB capabilities. The SD6 variant comes with a retractable buttstock, integrated suppressor and 3-round burst fire select."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_mp5sd.mdl"

ITEM.price = 15000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_mp5sd"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.55241, -273.88917, 2.3425),
	ang = Angle(0, 90, 0),
	fov = 7.280,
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
						["Model"] = "models/cotz/gamma/world/w_mp5sd.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.118, -5.58, -2.129),
						["UniqueID"] = "4628312180",
						["Bone"] = "spine 2",
						["Name"] = "mp5sd",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1880336394",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5sd@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2645645928",
	},
},
}
