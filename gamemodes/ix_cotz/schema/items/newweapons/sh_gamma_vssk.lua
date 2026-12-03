ITEM.name = "VSSK Vykhlop"
ITEM.description = "VSSK Vykhlop, chambered for 12.7x55mm."
ITEM.longdesc = "A integrally suppressed Russian bullpup, straight-pull bolt-action sniper rifle chambered for subsonic rounds. Intended for special stealth operations, typical targets for the VKS are combatants in heavy body armor or located behind cover."
ITEM.category = "GAMMA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/gamma/world/w_vssk.mdl"

ITEM.price = 95000
ITEM.width = 7
ITEM.height = 2
ITEM.unloadedweight = 7.5
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_gamma_vssk"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.63766, -204.27857, 1.69251),
	ang = Angle(0, 90, 0),
	fov = 13.788,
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
						["Model"] = "models/cotz/gamma/world/w_vssk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.247, -4.801, -2.45),
						["UniqueID"] = "3647711474",
						["Bone"] = "spine 2",
						["Name"] = "vssk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2911269004",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vssk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1663087342",
	},
},
}
