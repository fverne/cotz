ITEM.name = "Sharps 1874"
ITEM.description = "Sharps 1874, chambered for .700 Nitro Express."
ITEM.longdesc = "The Sharps 1874 rifle, a legendary single-shot firearm known for its accuracy and range, is a hallmark of American craftsmanship in the late 19th century. Originally designed for long-range hunting and target shooting, this rifle features a robust falling block action and a heavy octagonal barrel, ensuring precision and reliability. One of its distinguishing features is the capability to mount a scope, enhancing its already impressive accuracy for sharpshooting enthusiasts and professional marksmen alike. The Sharps 1874's historical significance and performance made it a favored choice among buffalo hunters and competitive shooters, solidifying its place in the annals of firearm history."
ITEM.category = "ZONA Weapons (.700 Nitro Express)"

ITEM.model = "models/cotz/zona/sharps_j/w_sharps_j.mdl"

ITEM.price = 800000
ITEM.width = 7
ITEM.height = 2
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.03

ITEM.class = "cw_cotz_zona_sharps_j"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.32297, -205.06914, -0.35249),
	ang = Angle(0, 90, 0),
	fov = 16.554,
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
						["Model"] = "models/cotz/zona/sharps_j/w_sharps_j.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.553, -4.156, -5.377),
						["UniqueID"] = "1489907618",
						["Bone"] = "spine 2",
						["Name"] = "sharps_j",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5043840988",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sharps_j@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3808501182",
	},
},
}
