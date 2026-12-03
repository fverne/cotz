ITEM.name = "HK417"
ITEM.description = "HK417, chambered for 7.62x51mm."
ITEM.longdesc = "A reliable, gas-operated, selective-fire rifle with a rotating bolt, intended for use in roles where the greater penetrative power, stopping power and range of the 7.62x51mm cartridge are required. It has been adopted for service by a number of armed forces, special forces and police organizations."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_hk417.mdl"

ITEM.price = 40000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.2
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_hk417"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.19916, -203.94899, 2.04097),
	ang = Angle(0, 90, 0),
	fov = 13.606,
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
						["Model"] = "models/cotz/gamma/world/w_hk417.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.752, -5.078, -1.704),
						["UniqueID"] = "1413422288",
						["Bone"] = "spine 2",
						["Name"] = "hk417",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5104071854",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_hk417@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3733728972",
	},
},
}
