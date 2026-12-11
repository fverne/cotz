ITEM.name = "M4A1 (camouflaged)"
ITEM.description = "M4A1 (camouflaged), chambered for 5.56x45MM."
ITEM.longdesc = "Ideal for CQC (Close Quarters Combat), the M4A1 carbine is a fully automatic variant of the M16A2 assault rifle. In military use, it has largely replaced the submachine guns firing pistol cartridges that are inadequate against modern body armour. The M4A1 is a modified variant of the M4 carbine able to fire automatic or semi-automatic."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m4a1_camo/w_m4a1_camo.mdl"

ITEM.price = 24900
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m4a1_camo"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.89679, -207.12848, -4.57237),
	ang = Angle(0, 90, 0),
	fov = 8.015,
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
						["Model"] = "models/cotz/zona/m4a1_camo/w_m4a1_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.135, -2.008, -8.156),
						["UniqueID"] = "4900160116",
						["Bone"] = "spine 2",
						["Name"] = "m4a1_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1072138762",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m4a1_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2377996392",
	},
},
}
