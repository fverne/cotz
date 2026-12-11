ITEM.name = "AK-50"
ITEM.description = "AK-50, chambered for 12.7x99mm."
ITEM.longdesc = "The AK-50 semi-automatic anti-materiel rifle is an experimental first-of-a-kind project that adapts the Kalashnikov platform to use the .50 BMG cartridge. The AK-50 has outstanding penetration and range, making it a very powerful sniper rifle. This prototype was developed by a firearms manufacturer and YouTube blogger Brandon Herrera and co. as part of The AK Guy LTD."
ITEM.category = "ZONA Weapons (12.7x99mm)"

ITEM.model = "models/cotz/zona/eft_ak50/w_eft_ak50.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 13.07
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_eft_ak50"
ITEM.previousAmmo = ".338 Lapua"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(25.31961, -205.43337, 0.08765),
	ang = Angle(0, 90, 0),
	fov = 13.010,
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
						["Model"] = "models/cotz/zona/eft_ak50/w_eft_ak50.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(29.978, -3.437, -2.011),
						["UniqueID"] = "4119269569",
						["Bone"] = "spine 2",
						["Name"] = "eft_ak50",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2440169663",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_ak50@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1062484701",
	},
},
}
