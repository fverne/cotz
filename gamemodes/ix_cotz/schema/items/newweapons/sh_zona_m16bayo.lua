ITEM.name = "M16A1"
ITEM.description = "M16A1, chambered for 5.56x45MM."
ITEM.longdesc = "The M16A1 rifle is a lightweight and ergonomic select-fire firearm that was widely used by the United States military during the Vietnam War. It has a 20-inch barrel chambered for the 5.56x45mm NATO cartridge, offering excellent range and accuracy. The rifle features a collapsible triangular stock, detachable 30-round magazine, and a selector switch for semi-automatic or automatic fire modes. Its reliability, accuracy, and suitability for jungle warfare made it a significant weapon during its time. The M16A1 played a pivotal role in shaping subsequent rifle designs."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m16bayo/w_m16bayo.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.6
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m16bayo"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.08711, -206.8202, -3.79149),
	ang = Angle(0, 90, 0),
	fov = 10.825,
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
						["Model"] = "models/cotz/zona/m16bayo/w_m16bayo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.254, -2.325, -7.573),
						["UniqueID"] = "1723706931",
						["Bone"] = "spine 2",
						["Name"] = "m16bayo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4340344397",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m16bayo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3440548911",
	},
},
}
