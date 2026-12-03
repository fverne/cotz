ITEM.name = "Serdyukov SR-1MP Gyurza 9x21 pistol (Full-Auto)"
ITEM.description = "Serdyukov SR-1MP Gyurza 9x21 pistol fitted with a full-auto selector."
ITEM.longdesc = "The modified Serdyukov SR-1MP Gyurza 9x21 pistol can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr1m.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.985
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr1m_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.94718, -212.89682, 0.52072),
	ang = Angle(0, 90, 0),
	fov = 2.470,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_sr1m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.093, 5.387, 2.164),
						["UniqueID"] = "3067737424",
						["Bone"] = "pelvis",
						["Name"] = "sr1m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2347244952",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr1m_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "995246120",
	},
},
}
