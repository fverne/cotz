ITEM.name = "Colt M4A1 5.56x45"
ITEM.description = "Colt M4A1 5.56x45, chambered for 5.56x45MM."
ITEM.longdesc = "The Colt M4A1 carbine is a fully automatic variant of the basic M4 Carbine and was primarily designed for special operations use. However, U.S. Special Operations Command (USSOCOM) was soon to adopt the M4A1 for almost all special operations units, followed later by general introduction of the M4A1 into service with the U.S. Army and Marine Corps."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/eft_m4a1/w_eft_m4a1.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_eft_m4a1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.62571, -205.68166, -4.00689),
	ang = Angle(0, 90, 0),
	fov = 8.459,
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
						["Model"] = "models/cotz/zona/eft_m4a1/w_eft_m4a1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.807, -3.421, -7.373),
						["UniqueID"] = "3032197216",
						["Bone"] = "spine 2",
						["Name"] = "eft_m4a1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3501617182",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_m4a1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4279284348",
	},
},
}
