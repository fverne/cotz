ITEM.name = "SVU PMC"
ITEM.description = "SVU PMC, chambered for 7.62x54MMR."
ITEM.longdesc = "An exceedingly rare gun built in the zone. This weapon has been modified using a tactical chasis that has a combination of picatinny rails and M-LOK attachment points for further personalization. Internal modifications were done to give this weapon a high rate of fire, as well as an automatic firing mod for supression of enemy stalkers."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svu_pmc/w_svu_pmc.mdl"

ITEM.price = 49200
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.81
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svu_pmc"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-15.5302, -205.07243, -3.36636),
	ang = Angle(0, 90, 0),
	fov = 10.258,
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
						["Model"] = "models/cotz/zona/svu_pmc/w_svu_pmc.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-10.233, -4.396, -9.937),
						["UniqueID"] = "3004182487",
						["Bone"] = "spine 2",
						["Name"] = "svu_pmc",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3605587881",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svu_pmc@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4441447883",
	},
},
}
