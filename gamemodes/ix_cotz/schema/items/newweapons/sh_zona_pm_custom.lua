ITEM.name = "Walther PPK"
ITEM.description = "Walther PPK, chambered for 9x18MM."
ITEM.longdesc = "Walther PPK (Polizeipistole Kurz) is a semi-automatic pistol developed by the German arms manufacturer, Carl Walther GmbH Sportwaffen, in 1935 and still today. It is considered to be a classic pistol from the West, used extensively worldwide. It's no surprise it got to The Zone itself, by either enthusiasts, the Black Market or even ex-policemen. Very popular among rookies, especially those that go around arrogantly saying they are \"Sharpshooters\". Of important note, it has been modified to shoot 9x18 Makarov instead of the default and rare .32 ACP."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/pm_custom/w_pm_custom.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.54
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_pm_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.9593, -204.64591, 0.76557),
	ang = Angle(0, 90, 0),
	fov = 3.232,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/pm_custom/w_pm_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.445, 5.252, 1.854),
						["UniqueID"] = "3229863223",
						["Bone"] = "pelvis",
						["Name"] = "pm_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2758624585",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pm_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2052521771",
	},
},
}
