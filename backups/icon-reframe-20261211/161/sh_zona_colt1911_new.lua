ITEM.name = "Colt M1911A1"
ITEM.description = "Colt M1911A1, chambered for .45 ACP."
ITEM.longdesc = "An improvement of the 1911, after criticism from World War I and outside of it too, reissued to the U.S. Military in 1924. One major issue that the 1911 had was the hammer, since the guard was made too small, there was a high chance of getting a \"hammer bite\". For that, a longer \"beaver tail\" has been made. Also, the safety grip has been changed to be more ergonomic, it has a cutout near the frame to help with different hand shapes, a smaller trigger for less force application, wider ironsights and simplified checkered grips. All these changes, some are controversial like the new safety grip and the trigger, but the hammer guard and ironsights are a big improvement. You simply can't go wrong with this pistol, though some still prefer the original 1911 and find their own ways to avoid the flaws on those, such as gripping it one-handed to avoid hammer bites."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/colt1911_new/w_colt1911_new.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.075
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_colt1911_new"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.66155, -204.87347, -0.71448),
	ang = Angle(0, 90, 0),
	fov = 3.993,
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
						["Model"] = "models/cotz/zona/colt1911_new/w_colt1911_new.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.572, 4.388, 3.408),
						["UniqueID"] = "1281717104",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_new",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5243706126",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_colt1911_new@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3862587756",
	},
},
}
