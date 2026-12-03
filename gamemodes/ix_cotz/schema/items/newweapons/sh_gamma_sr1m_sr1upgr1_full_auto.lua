ITEM.name = "Serdyukov SR1M Gyurza Custom (Full-Auto)"
ITEM.description = "Serdyukov SR1M Gyurza Custom fitted with a full-auto selector."
ITEM.longdesc = "The modified Serdyukov SR1M Gyurza Custom can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr1m_sr1upgr1.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.085
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr1m_sr1upgr1_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.92381, -352.48066, 0.69265),
	ang = Angle(0, 90, 0),
	fov = 2.444,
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
						["Model"] = "models/cotz/gamma/world/w_sr1m_sr1upgr1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.751, 5.485, 2.367),
						["UniqueID"] = "988489132",
						["Bone"] = "pelvis",
						["Name"] = "sr1m_sr1upgr1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3463423854",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr1m_sr1upgr1_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1688978025",
	},
},
}
