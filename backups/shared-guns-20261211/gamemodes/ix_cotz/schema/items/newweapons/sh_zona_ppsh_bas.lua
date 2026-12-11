ITEM.name = "PPSh-41"
ITEM.description = "PPSh-41, chambered for 7.62x25MM."
ITEM.longdesc = "A major infantry weapon of the Soviet armed forces during World War II, the PPSh-41 was a durable, low-maintenance weapon made of cheap, easily-obtained components. They utilise 7.62x25mm cartridge."
ITEM.category = "ZONA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/zona/ppsh_bas/w_ppsh_bas.mdl"

ITEM.price = 17000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3.64
ITEM.bulletweight = 0.01063

ITEM.class = "cw_cotz_zona_ppsh_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.78769, -204.99447, -0.01159),
	ang = Angle(0, 90, 0),
	fov = 9.230,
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
						["Model"] = "models/cotz/zona/ppsh_bas/w_ppsh_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.583, -4.132, -4.253),
						["UniqueID"] = "2153453279",
						["Bone"] = "spine 2",
						["Name"] = "ppsh_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3835035297",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ppsh_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5271209155",
	},
},
}
