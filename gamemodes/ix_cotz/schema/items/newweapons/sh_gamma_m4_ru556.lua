ITEM.name = "Ruger SR-556"
ITEM.description = "Ruger SR-556, chambered for 5.56x45mm."
ITEM.longdesc = "A semi-automatic, piston-driven, gas-operated AR-15 style rifle. Lightweight and ergonomic, Ruger wanted to minimize the sharp impulse of the piston striking the bolt carrier typically found in short-stroke ARs, and instead used a two-stage design in which the piston delivers two smaller impulses to the operating rod instead. This design choice allows the weapon to be easier to handle and more accurate during sustained fire. Capable of a hyperburst fire mode."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_m4_ru556.mdl"

ITEM.price = 28500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.95
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_m4_ru556"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.01806, -218.80184, 1.31408),
	ang = Angle(0, 90, 0),
	fov = 8.597,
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
						["Model"] = "models/cotz/gamma/world/w_m4_ru556.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.687, -4.914, -3.113),
						["UniqueID"] = "2357388628",
						["Bone"] = "spine 2",
						["Name"] = "m4_ru556",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4167970090",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m4_ru556@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4938266440",
	},
},
}
