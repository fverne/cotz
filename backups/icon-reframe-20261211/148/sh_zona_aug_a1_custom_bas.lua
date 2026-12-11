ITEM.name = "Steyr AUG A1 CQB"
ITEM.description = "Steyr AUG A1 CQB, chambered for 5.56x45MM."
ITEM.longdesc = "Steyr AUG A1 in standard rifle configuration (military green colour). The AUG is an Austrian bullpup 5.56mm assault rifle, designed in the 1960s by Steyr Mannlicher GmbH&Co KG (formerly Steyr-Daimler-Puch). The AUG (Armee-Universal-Gewehr \"universal army rifle\") was adopted by the Austrian Army as the StG 77 (Sturmgewehr 77) in 1978, where it replaced the 7.62mm StG 58 automatic rifle (a licence-built FN FAL). In production since 1978, it is the standard small arm of the Austrian Bundesheer and various national police units. CQB - has less weight and increased rate of fire compared to the original."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/aug_a1_custom_bas/w_aug_a1_custom_bas.mdl"

ITEM.price = 28500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_aug_a1_custom_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.81431, -204.24271, 1.55072),
	ang = Angle(0, 90, 0),
	fov = 10.458,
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
						["Model"] = "models/cotz/zona/aug_a1_custom_bas/w_aug_a1_custom_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.864, -4.951, -3.522),
						["UniqueID"] = "4534088685",
						["Bone"] = "spine 2",
						["Name"] = "aug_a1_custom_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2050579347",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_aug_a1_custom_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2760616433",
	},
},
}
