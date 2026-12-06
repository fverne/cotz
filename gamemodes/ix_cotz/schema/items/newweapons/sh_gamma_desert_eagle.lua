ITEM.name = "Desert Eagle (.357 Magnum)"
ITEM.description = "Desert Eagle, chambered for .357 Magnum."
ITEM.longdesc = "Gas tapped from the barrel cycles the Desert Eagle's rotating bolt. This .357 Magnum version shares the broad slide and heavy frame of the other variants."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/w_desert_eagle.mdl"

ITEM.price = 14000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.897
ITEM.bulletweight = 0.016153846

ITEM.class = "cw_cotz_gamma_desert_eagle"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.16818, -234.88638, 0.6833),
	ang = Angle(0, 90, 0),
	fov = 3.298,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_desert_eagle.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.089, 6.645, 1.921),
						["UniqueID"] = "1715419221",
						["Bone"] = "pelvis",
						["Name"] = "desert_eagle",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4332314667",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_desert_eagle@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3431735881",
	},
},
}
