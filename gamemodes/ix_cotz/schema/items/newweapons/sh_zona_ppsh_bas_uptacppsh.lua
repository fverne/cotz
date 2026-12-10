ITEM.name = "PPSh-41 Bandolero"
ITEM.description = "PPSh-41 Bandolero, chambered for 7.62x25MM."
ITEM.longdesc = "A major infantry weapon of the Soviet armed forces during World War II, the PPSh-41 was a durable, low-maintenance weapon made of cheap, easily-obtained components. They utilise 7.62x25mm cartridge."
ITEM.category = "ZONA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/zona/ppsh_bas_uptacppsh/w_ppsh_bas_uptacppsh.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.9
ITEM.bulletweight = 0.01063

ITEM.class = "cw_cotz_zona_ppsh_bas_uptacppsh"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.05834, -204.99547, 0.82568),
	ang = Angle(0, 90, 0),
	fov = 9.868,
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
						["Model"] = "models/cotz/zona/ppsh_bas_uptacppsh/w_ppsh_bas_uptacppsh.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.766, -4.124, -3.501),
						["UniqueID"] = "3225584975",
						["Bone"] = "spine 2",
						["Name"] = "ppsh_bas_uptacppsh",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2755104049",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ppsh_bas_uptacppsh@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2056083283",
	},
},
}
