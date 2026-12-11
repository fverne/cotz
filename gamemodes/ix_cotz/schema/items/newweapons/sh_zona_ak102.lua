ITEM.name = "AK-102"
ITEM.description = "AK-102, chambered for 5.56x45MM."
ITEM.longdesc = "The AK-102 is a 5.56x45mm carbine version of the AK-101 rifle. It features a shortened barrel that makes it a middle ground between a full rifle and the more compact AKS-74U. The rifle's receiver is made of stamped steel; magazine is made out of reinforced fibreglass and the stock is made of hollow plastic; making it lighter, more durable, and allowing a field kit to be stored inside of it."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/ak102/w_ak102.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_ak102"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-7.06461, -206.02003, -4.31029),
	ang = Angle(0, 90, 0),
	fov = 9.587,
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
						["Model"] = "models/cotz/zona/ak102/w_ak102.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-1.726, -3.358, -9.962),
						["UniqueID"] = "4615453150",
						["Bone"] = "spine 2",
						["Name"] = "ak102",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1994318240",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak102@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2831492034",
	},
},
}
