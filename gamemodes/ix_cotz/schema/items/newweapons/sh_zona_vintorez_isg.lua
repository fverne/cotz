ITEM.name = "Rifle Dynamics RD-9x39 ISG"
ITEM.description = "Rifle Dynamics RD-9x39 ISG, chambered for 9x39MM."
ITEM.longdesc = "A custom model developed on the basis of the VSS Vintorez by the Las Vegas-based American company Rifle Dynamics. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care and is often used by ISG special units. It has been modified to allow two-round burst fire."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/vintorez_isg/w_vintorez_isg.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_vintorez_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.60548, -205.17829, 0.29607),
	ang = Angle(0, 90, 0),
	fov = 8.525,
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
						["Model"] = "models/cotz/zona/vintorez_isg/w_vintorez_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.329, -3.866, -3.31),
						["UniqueID"] = "2068269698",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4549952252",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vintorez_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3247734942",
	},
},
}
