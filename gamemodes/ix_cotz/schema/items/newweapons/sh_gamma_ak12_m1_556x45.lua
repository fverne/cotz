ITEM.name = "AK-12 M1 (5.56x45mm, 2-round burst)"
ITEM.description = "AK-12 converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AK-12."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak12_m1.mdl"

ITEM.price = 29600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.35
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak12_m1_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.82993, -121.99974, 0.94636),
	ang = Angle(0, 90, 0),
	fov = 19.735,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_ak12_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.519, -4.451, -3.092),
						["UniqueID"] = "2419853813",
						["Bone"] = "spine 2",
						["Name"] = "ak12_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1707697135",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak12_m1_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3274890540",
	},
},
}
