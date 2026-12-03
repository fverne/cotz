ITEM.name = "MP-155"
ITEM.description = "MP-155, chambered for 12 Gauge."
ITEM.longdesc = "The first semi-automatic shotgun designed and manufactured by the Izhevsk Mechanical Plant, the MP-153 is one of the most popular semi-automatic shotguns of Russian origin and is widely used for various game hunting. Developed alongside the pump action MP-133 shotgun, it shares many of its parts and is known for its reliability and solid, heavy construction."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/mp155.mdl"

ITEM.price = 11000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.45
ITEM.bulletweight = 0.031

ITEM.class = "cw_cotz_gamma_mp155"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.25499, -181.48617, -0.39423),
	ang = Angle(0, 90, 0),
	fov = 16.025,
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
						["Model"] = "models/cotz/gamma/world/mp155.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.083, -4.703, -4.026),
						["UniqueID"] = "5026523153",
						["Bone"] = "spine 2",
						["Name"] = "mp155",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1063219311",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp155@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2437263885",
	},
},
}
