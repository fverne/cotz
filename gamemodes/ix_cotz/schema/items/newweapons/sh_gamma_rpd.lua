ITEM.name = "RPD"
ITEM.description = "RPD, chambered for 7.62x39mm."
ITEM.longdesc = "A light machine gun developed in the Soviet Union by Vasily Degtyaryov, created as a replacement for the DPM light machine gun. The new open bolt, gas operated, striker fired RPD was, at the time, 10 pounds lighter than any other weapon of its kind in service and used a cartridge that produced significantly less recoil under automatic fire."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_rpd.mdl"

ITEM.price = 37000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.4
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_rpd"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.07889, -159.30388, 0.70651),
	ang = Angle(0, 90, 0),
	fov = 15.519,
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
						["Model"] = "models/cotz/gamma/world/w_rpd.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.8, -5.841, -3.249),
						["UniqueID"] = "1213398716",
						["Bone"] = "spine 2",
						["Name"] = "rpd",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4766701250",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpd@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4068986016",
	},
},
}
