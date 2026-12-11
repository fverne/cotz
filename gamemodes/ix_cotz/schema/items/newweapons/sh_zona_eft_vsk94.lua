ITEM.name = "KBP VSK-94"
ITEM.description = "KBP VSK-94, chambered for 9x39MM."
ITEM.longdesc = "The VSK-94 (Voyskovoy Snayperskiy Kompleks - \"Military Sniper Complex\") is a marksman rifle designed on the base of the 9A-91 assault rifle as a cheaper alternative to the VSS \"Vintorez\". The silencer, unlike the VSS, is not integrated, which allows the rifle to be used without it if needed. Manufactured by Tula KBP Instrument Design Bureau."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/eft_vsk94/w_eft_vsk94.mdl"

ITEM.price = 38000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.8
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_eft_vsk94"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.00822, -207.37672, -4.13286),
	ang = Angle(0, 90, 0),
	fov = 11.769,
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
						["Model"] = "models/cotz/zona/eft_vsk94/w_eft_vsk94.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.204, -1.776, -7.929),
						["UniqueID"] = "1910109513",
						["Bone"] = "spine 2",
						["Name"] = "eft_vsk94",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4657716535",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_vsk94@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3355764565",
	},
},
}
