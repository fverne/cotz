ITEM.name = "M4A1 (Camo)"
ITEM.description = "M4A1 (Camo), chambered for 5.56x45mm."
ITEM.longdesc = "Based on the AR-15, the LR-300 is an excellent weapon system suitable for military use in close quarters battle. Its folding skeletal stock makes it ideal for aggressive and rapid building entries that require a compact yet powerful selective fire weapon. Ergonomic and lightweight, it is highly accurate but is sensitive to dirt and therefore, not ideal for tough field conditions. The ML variant has a Picatinny rail for accessory attachment."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/lr300_camo.mdl"

ITEM.price = 23100
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.600
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_lr300_camo"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.10944, -220.9425, 1.45898),
	ang = Angle(0, 90, 0),
	fov = 9.976,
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
						["Model"] = "models/cotz/gamma/world/lr300_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.815, -4.908, -2.556),
						["UniqueID"] = "2396079700",
						["Bone"] = "spine 2",
						["Name"] = "lr300_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4205301290",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_lr300_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4915598408",
	},
},
}
