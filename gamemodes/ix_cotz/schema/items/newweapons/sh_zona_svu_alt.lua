ITEM.name = "OTs-03 SVU (alternate)"
ITEM.description = "OTs-03 SVU (alternate), chambered for 7.62x54MMR."
ITEM.longdesc = "The OTs-03 SVU is a rare, compact version of the SVD sniper rifle, created for use by the airborne infantry, but later employed mainly by the Russian Ministry of Internal Affairs. The main difference between it and the SVD is it's compact size and thus improved handling, thanks to a bullpup configuration and shortened barrel, making it sought after by stalkers in the Zone."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svu_alt/w_svu_alt.mdl"

ITEM.price = 44000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.81
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svu_alt"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.10425, -205.53514, 0.6239),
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
						["Model"] = "models/cotz/zona/svu_alt/w_svu_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.658, -3.668, -4.392),
						["UniqueID"] = "3719846715",
						["Bone"] = "spine 2",
						["Name"] = "svu_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2311172933",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svu_alt@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1407414567",
	},
},
}
