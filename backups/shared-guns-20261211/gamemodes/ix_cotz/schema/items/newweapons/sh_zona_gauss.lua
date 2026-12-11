ITEM.name = "Gauss rifle"
ITEM.description = "Gauss rifle, chambered for Gauss Battery."
ITEM.longdesc = "A highly experimental, extremely accurate, artefact-powered weapon made by an unknown party in the Zone. Instead of gunpowder, the gauss rifle utilizes electromagnetic forces to launch projectiles at incredible speeds similar to a railgun. Proportionate to its tremendous firepower, the recoil is surprisingly controllable. Among other weapons of its class, its accuracy and firepower is unmatched."
ITEM.category = "ZONA Weapons (Gauss)"

ITEM.model = "models/cotz/zona/gauss/w_gauss.mdl"

ITEM.price = 110000
ITEM.width = 7
ITEM.height = 2
ITEM.unloadedweight = 7.768
ITEM.bulletweight = 0.075

ITEM.class = "cw_cotz_zona_gauss"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.29456, -205.03152, 0.82923),
	ang = Angle(0, 90, 0),
	fov = 9.375,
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
						["Model"] = "models/cotz/zona/gauss/w_gauss.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.969, -4.019, -2.921),
						["UniqueID"] = "5009286812",
						["Bone"] = "spine 2",
						["Name"] = "gauss",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1046376162",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_gauss@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2420683904",
	},
},
}
