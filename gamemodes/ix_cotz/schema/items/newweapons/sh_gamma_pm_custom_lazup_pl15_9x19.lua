ITEM.name = "Makarov PM Pistol 9x18 (9x19mm)"
ITEM.description = "Makarov PM Pistol 9x18 converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard Makarov PM Pistol 9x18."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pm_custom_lazup_pl15.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.79
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pm_custom_lazup_pl15_9x19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.15121, -191.48813, 0.12971),
	ang = Angle(0, 90, 0),
	fov = 2.576,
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
						["Model"] = "models/cotz/gamma/world/w_pm_custom_lazup_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.91, 4.689, 2.683),
						["UniqueID"] = "3554229657",
						["Bone"] = "pelvis",
						["Name"] = "pm_custom_lazup_pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2575810975",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm_custom_lazup_pl15_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3002715146",
	},
},
}
