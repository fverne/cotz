ITEM.name = "M110 SASS"
ITEM.description = "M110 SASS, chambered for 7.62x51MM."
ITEM.longdesc = "The M110 Semi Automatic Sniper System (M110 SASS) is an American semi-automatic sniper rifle that is chambered for the 7.62Г—51mm NATO round. It is manufactured by Knight's Armament Company, developed from the Knight's Armament Company SR-25, and adopted by the U.S. military."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/m110/w_m110.mdl"

ITEM.price = 42000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.31
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_m110"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.38801, -204.83723, 0.31363),
	ang = Angle(0, 90, 0),
	fov = 14.052,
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
						["Model"] = "models/cotz/zona/m110/w_m110.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.146, -4.275, -3.86),
						["UniqueID"] = "4682066222",
						["Bone"] = "spine 2",
						["Name"] = "m110",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1927770448",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m110@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2629677874",
	},
},
}
