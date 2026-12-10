ITEM.name = "Desert Tech MDR 5.56x45"
ITEM.description = "Desert Tech MDR 5.56x45, chambered for 5.56x45MM."
ITEM.longdesc = "The product of the US-based company Desert Tech LLC MDR rifle is a modular, multi-caliber weapon with compact bullpup layout. Barrel lengths and calibers can be changed by the end user within minutes with a minimum amount of tools. This version is chambered in 5.56x45 with a tan polymer body."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/dtmdr/w_dtmdr.mdl"

ITEM.price = 22500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.86
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_dtmdr"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.05987, -204.89912, -1.95577),
	ang = Angle(0, 90, 0),
	fov = 6.869,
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
						["Model"] = "models/cotz/zona/dtmdr/w_dtmdr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.057, -4.235, -5.932),
						["UniqueID"] = "2905009630",
						["Bone"] = "spine 2",
						["Name"] = "dtmdr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3646039456",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_dtmdr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4420001730",
	},
},
}
