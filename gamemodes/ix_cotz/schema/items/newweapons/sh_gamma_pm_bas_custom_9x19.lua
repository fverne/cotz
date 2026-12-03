ITEM.name = "Makarov PM Custom (9x19mm)"
ITEM.description = "Makarov PM Custom converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard Makarov PM Custom."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pm_bas_custom.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.79
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pm_bas_custom_9x19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.89611, -203.98864, 0.68655),
	ang = Angle(0, 90, 0),
	fov = 2.418,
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
						["Model"] = "models/cotz/gamma/world/w_pm_bas_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.154, 5.297, 2.022),
						["UniqueID"] = "706694687",
						["Bone"] = "pelvis",
						["Name"] = "pm_bas_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "251632744",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm_bas_custom_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3082657736",
	},
},
}
