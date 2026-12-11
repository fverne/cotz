ITEM.name = "Sako TRG M10 Black"
ITEM.description = "Sako TRG M10 Black, chambered for .338 Lapua."
ITEM.longdesc = "The TRG M10 Black is a precision bolt-action sniper rifle chambered for the .338 Lapua Magnum cartridge. The TRG M10 is an extremely versatile platform: it easily converts from a proper long-range rifle to a more compact weapon. The rifle is designed to be used by army, police and various special forces of several countries. Manufactured by Sako, which is part of Beretta Defense Technologies holding company."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/eft_trg_black/w_eft_trg_black.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 6.3
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_zona_eft_trg_black"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.70135, -205.11981, 1.79603),
	ang = Angle(0, 90, 0),
	fov = 14.032,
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
						["Model"] = "models/cotz/zona/eft_trg_black/w_eft_trg_black.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.229, -3.829, -1.264),
						["UniqueID"] = "2302066447",
						["Bone"] = "spine 2",
						["Name"] = "eft_trg_black",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3711653745",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_trg_black@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5157522707",
	},
},
}
