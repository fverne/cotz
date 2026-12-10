ITEM.name = "OTs-03 SVU"
ITEM.description = "OTs-03 SVU, chambered for 7.62x54MMR."
ITEM.longdesc = "A rare, compact version of the SVD sniper rifle created for use by the airborne infantry but later employed mainly by the Russian Ministry of Internal Affairs. The main difference between it and the SVD is its compact size and thus improved handling, thanks to a bullpup configuration and shortened barrel."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svu/w_svu.mdl"

ITEM.price = 76000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.81
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svu"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.10224, -205.53429, 0.62335),
	ang = Angle(0, 90, 0),
	fov = 10.756,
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
						["Model"] = "models/cotz/zona/svu/w_svu.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.66, -3.669, -4.392),
						["UniqueID"] = "1575315701",
						["Bone"] = "spine 2",
						["Name"] = "svu",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4463571083",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svu@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3552211689",
	},
},
}
