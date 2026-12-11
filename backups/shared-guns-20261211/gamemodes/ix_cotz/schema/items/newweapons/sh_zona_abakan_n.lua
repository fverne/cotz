ITEM.name = "AN-94 Abakan"
ITEM.description = "AN-94 Abakan, chambered for 5.45x39MM."
ITEM.longdesc = "A key improvement of the AN-94 over the AK-74 is the introduction of the additional 2-rounds burst mode. Nikonov design delays the force of recoil until the fired rounds have left the barrel, which along with a unique 1800 rpm two-shot burst function increases body armour piercing capabilities of this firearm. Used by Spetsnaz operators as well as Duty members to take out armoured targets at relatively long ranges."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/abakan_n/w_abakan_n.mdl"

ITEM.price = 28600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.85
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_abakan_n"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(27.53323, -209.02516, -5.90756),
	ang = Angle(0, 90, 0),
	fov = 10.614,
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
						["Model"] = "models/cotz/zona/abakan_n/w_abakan_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(32.802, 0.065, -7.799),
						["UniqueID"] = "1346516200",
						["Bone"] = "spine 2",
						["Name"] = "abakan_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5170977942",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_abakan_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3935119092",
	},
},
}
