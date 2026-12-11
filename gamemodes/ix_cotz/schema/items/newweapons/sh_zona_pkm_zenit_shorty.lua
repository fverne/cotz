ITEM.name = "Shorty"
ITEM.description = "Shorty, chambered for 7.62x54MMR."
ITEM.longdesc = "A lighter and improved modification of the PKM machine gun in a body kit from the Zenitka company. Thanks to the short barrel, the model has improved ergonomics, which makes it more suitable for fighting in urban areas. The model has angled foregrip installed for better recoil control. In the Zone it is used mainly by the military (special forces)."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/pkm_zenit_shorty/w_pkm_zenit_shorty.mdl"

ITEM.price = 50000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7
ITEM.bulletweight = 0.036

ITEM.class = "cw_cotz_zona_pkm_zenit_shorty"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.5143, -205.66569, 0.05847),
	ang = Angle(0, 90, 0),
	fov = 10.958,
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
						["Model"] = "models/cotz/zona/pkm_zenit_shorty/w_pkm_zenit_shorty.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.156, -3.366, -2.633),
						["UniqueID"] = "4956371529",
						["Bone"] = "spine 2",
						["Name"] = "pkm_zenit_shorty",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1132778039",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pkm_zenit_shorty@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2367623253",
	},
},
}
