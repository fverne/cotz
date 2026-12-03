ITEM.name = "Makarov PM (Veteran) (9x19mm)"
ITEM.description = "Makarov PM (Veteran) converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard Makarov PM (Veteran)."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pm_actor.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.79
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pm_actor_9x19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.17416, -200.24912, 0.18035),
	ang = Angle(0, 90, 0),
	fov = 2.464,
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
						["Model"] = "models/cotz/gamma/world/w_pm_actor.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.976, 4.713, 2.66),
						["UniqueID"] = "2787648714",
						["Bone"] = "pelvis",
						["Name"] = "pm_actor",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1006226402",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm_actor_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "749013931",
	},
},
}
