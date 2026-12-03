ITEM.name = "MP-153"
ITEM.description = "MP-153, chambered for 12 Gauge."
ITEM.longdesc = "The first semi-automatic shotgun designed and manufactured by the Izhevsk Mechanical Plant, the MP-153 is one of the most popular semi-automatic shotguns of Russian origin and is widely used for various game hunting. Developed alongside the pump action MP-133 shotgun, it shares many of its parts and is known for its reliability and solid, heavy construction."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_mp153.mdl"

ITEM.price = 11000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.65
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_mp153"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.5703, -151.27529, -0.74118),
	ang = Angle(0, 90, 0),
	fov = 18.573,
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
						["Model"] = "models/cotz/gamma/world/w_mp153.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.422, -4.531, -4.44),
						["UniqueID"] = "3351950635",
						["Bone"] = "spine 2",
						["Name"] = "mp153",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2611961173",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp153@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1914021687",
	},
},
}
