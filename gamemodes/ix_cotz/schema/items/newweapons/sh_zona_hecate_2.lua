ITEM.name = "Hecate II"
ITEM.description = "Hecate II, chambered for 12.7x99mm."
ITEM.longdesc = "The PMG Hecate II is a formidable long-range precision sniper rifle known for its exceptional accuracy and power. Developed by the French company PGM Precision, this bolt-action rifle is designed to deliver devastating shots with unmatched precision at extreme distances. Its sturdy and ergonomic construction provides optimal stability for steady aiming, while the integrated bipod ensures enhanced shooting control. Chambered in powerful .338 ammunition, the Hecate II is capable of penetrating hardened targets and effectively neutralizing threats at extended ranges. Widely favored by military and law enforcement units, the PMG Hecate II stands as an epitome of cutting-edge engineering and marksmanship excellence."
ITEM.category = "ZONA Weapons (12.7x99mm)"

ITEM.model = "models/cotz/zona/hecate_2/w_hecate_2.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.96
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_hecate_2"
ITEM.previousAmmo = ".338 Lapua"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.35251, -204.81735, 0.00485),
	ang = Angle(0, 90, 0),
	fov = 16.800,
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
						["Model"] = "models/cotz/zona/hecate_2/w_hecate_2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.138, -4.288, -4.06),
						["UniqueID"] = "2857094233",
						["Bone"] = "spine 2",
						["Name"] = "hecate_2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3190113319",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_hecate_2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4571725381",
	},
},
}
