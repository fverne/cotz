ITEM.name = "FN P90 (3-round burst)"
ITEM.description = "FN P90, chambered for 5.7x28mm."
ITEM.longdesc = "Developed in the late 1980s as a personal defence weapon, the P90 is an unconventional submachine gun with a futuristic appearance, featuring a compact bullpup design with an integrated reflex sight, a unique top-mounted magazine and fully ambidextrous controls. Utilizing the SS90 round, the weapon was developed specifically to achieve high penetration against armored targets while keeping recoil low."
ITEM.category = "GAMMA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/gamma/world/w_p90.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.78
ITEM.bulletweight = 0.0045

ITEM.class = "cw_cotz_gamma_p90"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.71603, -250.76249, 2.5212),
	ang = Angle(0, 90, 0),
	fov = 6.373,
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
						["Model"] = "models/cotz/gamma/world/w_p90.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.858, -5.244, -2.54),
						["UniqueID"] = "4271952472",
						["Bone"] = "spine 2",
						["Name"] = "p90",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1792555558",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_p90@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3035498564",
	},
},
}
