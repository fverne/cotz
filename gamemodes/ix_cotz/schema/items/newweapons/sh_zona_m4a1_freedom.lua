ITEM.name = "M4A1 (Freedom camouflage)"
ITEM.description = "M4A1 (Freedom camouflage), chambered for 5.56x45MM."
ITEM.longdesc = "Ideal for CQC (Close Quarters Combat), the M4A1 carbine is a fully automatic variant of the M16A2 assault rifle. In military use, it has largely replaced the submachine guns firing pistol cartridges that are inadequate against modern body armour. The M4A1 is a modified variant of the M4 carbine able to fire automatic or semi-automatic."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m4a1_freedom/w_m4a1_freedom.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m4a1_freedom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.63661, -206.68328, -4.71163),
	ang = Angle(0, 90, 0),
	fov = 10.928,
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
						["Model"] = "models/cotz/zona/m4a1_freedom/w_m4a1_freedom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.909, -2.485, -8.534),
						["UniqueID"] = "2492869289",
						["Bone"] = "spine 2",
						["Name"] = "m4a1_freedom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4032488151",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m4a1_freedom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4803076277",
	},
},
}
