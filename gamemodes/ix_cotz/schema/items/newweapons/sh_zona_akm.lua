ITEM.name = "AKMN"
ITEM.description = "AKMN, chambered for 7.62x39MM."
ITEM.longdesc = "Despite being replaced in the late 1970s by the AK-74 the AKM is still in service in some Russian Army reserve and second-line units and several east European countries.\nIt is fairly easy to come by in the Zone and is favoured by many experienced stalkers because of the punch it packs.\n\nAmmo: 7.62x39mm\nMagazine Capacity: 30"
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/akm/w_akm.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_akm"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-9.55451, -205.78278, -4.64911),
	ang = Angle(0, 90, 0),
	fov = 10.349,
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
						["Model"] = "models/cotz/zona/akm/w_akm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.16, -3.634, -10.568),
						["UniqueID"] = "1334692945",
						["Bone"] = "spine 2",
						["Name"] = "akm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5291328559",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_akm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3846241869",
	},
},
}
