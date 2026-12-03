ITEM.name = "FAMAS F1"
ITEM.description = "FAMAS F1, chambered for 5.56x45mm."
ITEM.longdesc = "The FAMAS is the French army's service rifle, one of the more well-known bullpup designs. It has a large carrying handle with scope attachment slots.\nThis one is the older F1 variant, denoted by the straight magazine and a lack of an extended handguard. It's a very fast rifle at 1000 RPM and has thus found it's use in close quarters faction combat."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_famas3.mdl"

ITEM.price = 23700
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_famas3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.03931, -193.92834, 2.15237),
	ang = Angle(0, 90, 0),
	fov = 10.563,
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
						["Model"] = "models/cotz/gamma/world/w_famas3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.628, -4.953, -2.498),
						["UniqueID"] = "1519587779",
						["Bone"] = "spine 2",
						["Name"] = "famas3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5072882109",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_famas3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3762830303",
	},
},
}
