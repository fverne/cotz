ITEM.name = "SIG MCX SPEAR"
ITEM.description = "SIG MCX SPEAR, chambered for 7.62x51MM."
ITEM.longdesc = "The MCX SPEAR is a multi-caliber assault rifle designed and manufactured by SIG Sauer based on the MCX assault rifle. Primarily chambered in the new 6.8x51mm (.277 FURY) ammunition. Designed specifically for the US Military to replace the M4 carbine."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/eft_spear/w_eft_spear.mdl"

ITEM.price = 40000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4
ITEM.bulletweight = 0.01467

ITEM.class = "cw_cotz_zona_eft_spear"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.79972, -205.05415, -0.17497),
	ang = Angle(0, 90, 0),
	fov = 14.593,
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
						["Model"] = "models/cotz/zona/eft_spear/w_eft_spear.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.581, -4.01, -3.864),
						["UniqueID"] = "4313848234",
						["Bone"] = "spine 2",
						["Name"] = "eft_spear",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1700331988",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_spear@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3144369078",
	},
},
}
