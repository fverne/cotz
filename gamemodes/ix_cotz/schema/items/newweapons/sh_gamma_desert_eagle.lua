ITEM.name = "Desert Eagle"
ITEM.description = "Desert Eagle, chambered for .357 Magnum."
ITEM.longdesc = "The IMI Desert Eagle is a semi-automatic handgun notable for chambering the largest centrefire cartridge of any magazine fed, self-loading pistol and also being the heaviest and blockiest gun of its type. You can use it to bludgeon your enemies to death because of its blockiness and weight. Rumour is that there's a stalker with a crowbar wandering around the Zone with a rechambered version of this gun."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/desert_eagle.mdl"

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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/desert_eagle.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.276, 6.577, 1.809),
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
