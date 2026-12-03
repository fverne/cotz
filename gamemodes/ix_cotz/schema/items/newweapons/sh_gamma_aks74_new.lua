ITEM.name = "AK-74N"
ITEM.description = "AK-74N, chambered for 5.45x39mm."
ITEM.longdesc = "Developed in the early 1970s by Mikhail Kalashnikov to replace the AKM, the AK-74 is an adaptation of the 7.62x39mm AKM assault rifle and features several important design improvements including the use of the newer, high velocity 5.45x39mm round. Compared with the preceding AKM, it has better effective firing range, accuracy and reliability. All AKS-74 rifles came with a side-folding metal shoulder stock."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/aks74_new.mdl"

ITEM.price = 16000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_aks74_new"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.53307, -236.07176, 0.407),
	ang = Angle(0, 90, 0),
	fov = 9.869,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/aks74_new.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.313, -5.219, -3.421),
						["UniqueID"] = "3599955417",
						["Bone"] = "spine 2",
						["Name"] = "aks74_new",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2992512423",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aks74_new@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1548216261",
	},
},
}
