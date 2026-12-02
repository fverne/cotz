ITEM.name = "SIG P226R"
ITEM.description = "SIG P226R, chambered for 9x19mm."
ITEM.longdesc = "A single-action, semi-automatic pistol based on the ideas of American firearms inventor John Browning. Browning died in 1926 before finishing a production version, but FN arms designer Dieudonne Saive completed the pistol's development. The Hi-Power pistol was noted for its 13-round magazine, twice that of contemporary designs such as the Luger or Mauser 1910. Despite its venerable age, the Browning HP enjoys popularity around the world."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/hpsa.mdl"

ITEM.price = 1200
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.01
ITEM.bulletweight = 0.008

ITEM.class = "cw_cotz_gamma_hpsa"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.55401, -275.09781, 0.75667),
	ang = Angle(0, 90, 0),
	fov = 2.187,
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
						["Model"] = "models/cotz/gamma/world/hpsa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.441, 5.996, 1.964),
						["UniqueID"] = "1961154082",
						["Bone"] = "pelvis",
						["Name"] = "hpsa",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4580982364",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_hpsa@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3199861822",
	},
},
}
