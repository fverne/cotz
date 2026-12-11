ITEM.name = "AK-104"
ITEM.description = "AK-104, chambered for 7.62x39MM."
ITEM.longdesc = "The AK-104 is a 7.62x39mm carbine version of the AK-103 rifle. It features a shortened barrel that makes it a middle ground between a full rifle and the more compact AKS-74U. The rifle's receiver is made of stamped steel; the magazine is made out of reinforced fibreglass and the stock is made of hollow plastic, making it lighter, more durable, and allowing a field kit to be stored inside of it."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/ak104/w_ak104.mdl"

ITEM.price = 25150
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_ak104"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-6.70183, -206.14955, -4.09999),
	ang = Angle(0, 90, 0),
	fov = 9.537,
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
						["Model"] = "models/cotz/zona/ak104/w_ak104.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-1.39, -3.219, -9.716),
						["UniqueID"] = "4031390948",
						["Bone"] = "spine 2",
						["Name"] = "ak104",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2486103194",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak104@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1251292920",
	},
},
}
