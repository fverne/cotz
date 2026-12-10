ITEM.name = "M4A1 (custom)"
ITEM.description = "M4A1 (custom), chambered for 5.56x45MM."
ITEM.longdesc = "Ideal for CQC (Close Quarters Combat), the M4A1 carbine is a fully automatic variant of the M16A2 assault rifle. In military use, it has largely replaced the submachine guns firing pistol cartridges that are inadequate against modern body armour. The M4A1 is a modified variant of the M4 carbine able to fire automatic or semi-automatic."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m4a1_custom/w_m4a1_custom.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.8
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m4a1_custom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.06474, -205.65863, -3.73235),
	ang = Angle(0, 90, 0),
	fov = 9.025,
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
						["Model"] = "models/cotz/zona/m4a1_custom/w_m4a1_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.219, -3.446, -7.162),
						["UniqueID"] = "4491237575",
						["Bone"] = "spine 2",
						["Name"] = "m4a1_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2008957113",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m4a1_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2783445723",
	},
},
}
