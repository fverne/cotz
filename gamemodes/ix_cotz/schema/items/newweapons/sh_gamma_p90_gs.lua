ITEM.name = "FN P90 (Integrated Sight)"
ITEM.description = "FN P90 (Integrated Sight), chambered for 5.7x28mm."
ITEM.longdesc = "Developed in the late 1980s as a personal defence weapon, the P90 is an unconventional submachine gun with a futuristic appearance, featuring a compact bullpup design with an integrated reflex sight, a unique top-mounted magazine and fully ambidextrous controls. Utilizing the SS90 round, the weapon was developed specifically to achieve high penetration against armored targets while keeping recoil low."
ITEM.category = "GAMMA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/gamma/world/w_p90_gs.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.78
ITEM.bulletweight = 0.0045

ITEM.class = "cw_cotz_gamma_p90_gs"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.67079, -301.06853, 2.29089),
	ang = Angle(0, 90, 0),
	fov = 4.392,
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
						["Model"] = "models/cotz/gamma/world/w_p90_gs.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.936, -5.998, -2.748),
						["UniqueID"] = "1692285358",
						["Bone"] = "spine 2",
						["Name"] = "p90_gs",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4312981968",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_p90_gs@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3467715506",
	},
},
}
