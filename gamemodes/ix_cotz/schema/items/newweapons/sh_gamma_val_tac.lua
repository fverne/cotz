ITEM.name = "AS Val (Tactical)"
ITEM.description = "AS Val (Tactical), chambered for 9x39mm."
ITEM.longdesc = "Engineered for Soviet special operations units, the AS Val is a gas operated, integrally suppressed weapon that was set to supersede the AK-47 and AKM rifles. It is easily disassembled and concealed, lightweight and comfortable to fire with the suppressor reducing bullet velocity to below subsonic levels. Today, the AS VAL sees widespread use among Russian special forces."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_val_tac.mdl"

ITEM.price = 39500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.5
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_val_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.39328, -203.62633, 0.46478),
	ang = Angle(0, 90, 0),
	fov = 9.878,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_val_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.148, -5.521, -3.683),
						["UniqueID"] = "2482574373",
						["Bone"] = "spine 2",
						["Name"] = "val_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4026530907",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_val_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4792403513",
	},
},
}
