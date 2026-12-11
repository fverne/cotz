ITEM.name = "Coonan .357 Magnum Compact"
ITEM.description = "Coonan .357 Magnum Compact, chambered for .357 Magnum."
ITEM.longdesc = "The Coonan .357 Magnum is a peculiar semi-auto gun that uses .357 Magnum done through the chassis of a Colt 1911. This is done by changing the barrel, slide, handle and magazine to accommodate the caliber change. By the looks of it, this came through the Zone thanks to...Some sinister group, how they have acquired it is a mystery, but by the looks of how unkempt, contrasted and slightly broken the gun looks, it could even be an illegal clone of the original Coonan. Sadly, the weapon isn't exactly the best when it comes to accuracy, but the recoil is tolerable (as long as you don't rapid-fire) and the handling is great, one main benefit of using this instead of some other .357 pistols like the Desert Eagle is the conceal carry, weight and better Close Quarters Combat."
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/colt1911_camo/w_colt1911_camo.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.114
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_colt1911_camo"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.14036, -204.77374, -0.29468),
	ang = Angle(0, 90, 0),
	fov = 3.217,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/colt1911_camo/w_colt1911_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.839, 4.745, 2.943),
						["UniqueID"] = "5162868533",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1337325387",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_colt1911_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2114989353",
	},
},
}
