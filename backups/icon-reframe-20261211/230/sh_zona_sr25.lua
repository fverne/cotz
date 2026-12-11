ITEM.name = "SR-25"
ITEM.description = "SR-25, chambered for 7.62x51MM."
ITEM.longdesc = "An AR-15 rifle scaled up to shoot larger cartridges, 60% of the SR-25's parts are interchangeable with AR-15 components. Selling well among civilian shooters who needed an accurate semi-automatic rifle for hunting or target shooting, this rifle also found use within the United State Military. The SR-25 provides military-robust construction and efficient performance, whether engaging close or long-range targets."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/sr25/w_sr25.mdl"

ITEM.price = 42000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.31
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_sr25"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.90634, -204.98808, 0.27446),
	ang = Angle(0, 90, 0),
	fov = 12.466,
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
						["Model"] = "models/cotz/zona/sr25/w_sr25.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.657, -4.105, -3.735),
						["UniqueID"] = "4652745715",
						["Bone"] = "spine 2",
						["Name"] = "sr25",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1897778061",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sr25@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2676496879",
	},
},
}
