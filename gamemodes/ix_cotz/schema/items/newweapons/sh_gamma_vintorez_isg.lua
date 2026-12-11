ITEM.name = "RD-939"
ITEM.description = "RD-939, chambered for 9x39mm."
ITEM.longdesc = "A custom model developed on the basis of the VSS Vintorez by the Las Vegas-based American company Rifle Dynamics. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care and is often used by ISG special units. It has been modified to allow two-round burst fire."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_vintorez_isg.mdl"

ITEM.price = 45000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.100
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_vintorez_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.83988, -294.53613, 2.06703),
	ang = Angle(0, 90, 0),
	fov = 7.698,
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
						["Model"] = "models/cotz/gamma/world/w_vintorez_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.421, -5.159, -2.158),
						["UniqueID"] = "4095277514",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2413830580",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vintorez_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1036379094",
	},
},
}
