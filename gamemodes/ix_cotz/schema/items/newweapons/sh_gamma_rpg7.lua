ITEM.name = "RPG-7"
ITEM.description = "RPG-7, chambered for OG-7B Rocket."
ITEM.longdesc = "Considered as one of the most successful anti-tank grenade launchers ever made, the RPG-7 is a shoulder fired, single shot, smoothbore launcher. Grenades are loaded from the front with the rear of the barrel using a venturi nozzle to make the weapon nearly recoilless."
ITEM.category = "GAMMA Weapons (Rockets)"

ITEM.model = "models/cotz/gamma/world/w_rpg7.mdl"

ITEM.price = 54000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 6.3
ITEM.bulletweight = 1.96

ITEM.class = "cw_cotz_gamma_rpg7"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.69843, -223.63606, 3.19304),
	ang = Angle(0, 90, 0),
	fov = 14.836,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_rpg7.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.809, -5.47, -1.976),
						["UniqueID"] = "3972909151",
						["Bone"] = "spine 2",
						["Name"] = "rpg7",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2560905249",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpg7@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1191350851",
	},
},
}
