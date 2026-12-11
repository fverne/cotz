ITEM.name = "Serdyukov SR1M Gyurza Custom [Kit #1] (Full Auto)"
ITEM.description = "Serdyukov SR1M Gyurza Custom [Kit #1] fitted with a full-auto selector."
ITEM.longdesc = "The modified Serdyukov SR1M Gyurza Custom [Kit #1] can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr1m_gurza_up.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.18
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr1m_gurza_up_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.88221, -352.48154, 0.77909),
	ang = Angle(0, 90, 0),
	fov = 1.615,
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
						["Model"] = "models/cotz/gamma/world/w_sr1m_gurza_up.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.801, 5.428, 2.307),
						["UniqueID"] = "3695120329",
						["Bone"] = "pelvis",
						["Name"] = "sr1m_gurza_up",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "138555878",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr1m_gurza_up_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "961236606",
	},
},
}
