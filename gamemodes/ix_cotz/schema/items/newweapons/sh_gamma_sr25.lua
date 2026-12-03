ITEM.name = "SR-25"
ITEM.description = "SR-25, chambered for 7.62x51mm."
ITEM.longdesc = "An AR-15 rifle scaled up to shoot larger cartridges, 60% of the SR-25's parts are interchangeable with AR-15 components. Selling well among civilian shooters who needed an accurate semi-automatic rifle for hunting or target shooting, this rifle also found use within the United State Military. The SR-25 provides military-robust construction and efficient performance, whether engaging close or long-range targets."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/sr25.mdl"

ITEM.price = 42000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.31
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_sr25"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.97893, -219.69648, 1.40667),
	ang = Angle(0, 90, 0),
	fov = 10.752,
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
						["Model"] = "models/cotz/gamma/world/sr25.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.685, -5.123, -2.466),
						["UniqueID"] = "5200550764",
						["Bone"] = "spine 2",
						["Name"] = "m14",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1375662866",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr25@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2074423664",
	},
},
}
