ITEM.name = "Desert Eagle “Steppe Eagle”"
ITEM.description = "Desert Eagle “Steppe Eagle”, chambered for .357 Magnum."
ITEM.longdesc = "The Steppe Eagle keeps the Desert Eagle's gas-operated action but adds a two-round burst setting. Its heavier frame is fitted with a magazine that holds twelve .357 Magnum cartridges."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/w_desert_eagle_nimble.mdl"

ITEM.price = 13500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.995
ITEM.bulletweight = 0.016153846

ITEM.class = "cw_ragingbull"
ITEM.weaponCategory = "secondary"
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true
ITEM.previousAmmo = ".44 Magnum"

ITEM.iconCam = {
	pos = Vector(2.98709, -214.43757, 0.56692),
	ang = Angle(0, 90, 0),
	fov = 3.662,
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
							["Model"] = "models/cotz/gamma/world/w_desert_eagle_nimble.mdl",
							["ClassName"] = "model",
							["Position"] = Vector(-7.958, 6.481, 2.033),
							["UniqueID"] = "1390033945",
							["Bone"] = "pelvis",
							["Name"] = "desert_eagle_nimble",
						},
					},
				},
				["self"] = {
					["AffectChildrenOnly"] = true,
					["ClassName"] = "event",
					["UniqueID"] = "5211346023",
					["Event"] = "weapon_class",
					["Invert"] = false,
					["Name"] = "weapon class find simple\"@@1\"",
					["Arguments"] = "cw_ragingbull@@0",
				},
			},
		},
		["self"] = {
			["ClassName"] = "group",
			["UniqueID"] = "3909422597",
		},
	},
}
