ITEM.name = "RPG-7"
ITEM.description = "RPG-7, chambered for OG-7B Rocket."
ITEM.longdesc = "Considered as one of the most successful anti-tank grenade launchers ever made, the RPG-7 is a shoulder fired, single shot, smoothbore launcher. Grenades are loaded from the front with the rear of the barrel using a venturi nozzle to make the weapon nearly recoilless."
ITEM.category = "ZONA Weapons (Rockets)"

ITEM.model = "models/cotz/zona/rpg7/w_rpg7.mdl"

ITEM.price = 54000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 8.3
ITEM.bulletweight = 1.96

ITEM.class = "cw_cotz_zona_rpg7"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.62719, -205.45092, 0.97412),
	ang = Angle(0, 90, 0),
	fov = 16.694,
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
						["Model"] = "models/cotz/zona/rpg7/w_rpg7.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.107, -3.765, -4.21),
						["UniqueID"] = "3463487680",
						["Bone"] = "spine 2",
						["Name"] = "rpg7",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3129571518",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rpg7@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1679534812",
	},
},
}
