ITEM.name = "McMillan Tac-50"
ITEM.description = "McMillan Tac-50, chambered for .338 Lapua."
ITEM.longdesc = "The McMillan Tac-50 is a renowned and highly effective sniper rifle known for its exceptional long-range precision and power. Manufactured by McMillan Firearms in the United States, this bolt-action sniper rifle is chambered in .50 BMG (Browning Machine Gun) caliber, making it capable of delivering remarkable accuracy and stopping power at extreme distances. It features a robust construction, with a durable fiberglass stock and a heavy, free-floating match-grade barrel that ensures consistent accuracy. The Tac-50 is widely used by military and law enforcement agencies worldwide and is favored for its ability to engage targets at distances exceeding 1,500 meters, making it an indispensable tool for long-range sniping missions. Rechambered in 12.7x55 by Zone techs for easier access to ammunition."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/mctac50/w_mctac50.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_mctac50"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.38906, -205.34598, 2.11309),
	ang = Angle(0, 90, 0),
	fov = 12.758,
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
						["Model"] = "models/cotz/zona/mctac50/w_mctac50.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.893, -3.627, -1.201),
						["UniqueID"] = "1455630327",
						["Bone"] = "spine 2",
						["Name"] = "mctac50",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5145227145",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mctac50@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3709351403",
	},
},
}
