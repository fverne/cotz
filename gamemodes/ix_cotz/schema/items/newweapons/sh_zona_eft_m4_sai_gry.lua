ITEM.name = "M4A1 SAI GRY"
ITEM.description = "M4A1 SAI GRY, chambered for 5.56x45MM."
ITEM.longdesc = "A precision-tuned M4A1 upgraded by Salient Arms International. The Gry variant offers superior recoil control, a match-grade trigger, and a sleek cerakote finishвЂ”built for fast, accurate engagements at any range."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/eft_m4_sai_gry/w_eft_m4_sai_gry.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.34
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_eft_m4_sai_gry"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.85138, -206.08581, -0.77847),
	ang = Angle(0, 90, 0),
	fov = 9.775,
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
						["Model"] = "models/cotz/zona/eft_m4_sai_gry/w_eft_m4_sai_gry.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.058, -3.142, -5.769),
						["UniqueID"] = "2432204825",
						["Bone"] = "spine 2",
						["Name"] = "eft_m4_sai_gry",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4110522471",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_m4_sai_gry@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5010311685",
	},
},
}
