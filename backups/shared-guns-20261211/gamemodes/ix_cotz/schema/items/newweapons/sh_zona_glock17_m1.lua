ITEM.name = "Glock 17 Tactical"
ITEM.description = "Glock 17 Tactical, chambered for 9x19MM."
ITEM.longdesc = "The Glock 17 is a polymer-framed, short recoil-operated, locked-breech semi-automatic pistol designed and produced by Austrian manufacturer Glock Ges.m.b.H. The tactical variant of Glock 17 has some additional futures: integrated Aimtech glock base for Red Dot sights, installed Pachmayr tactical rubber grip and threaded barrel manufactured by Double Diamond."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/glock17_m1/w_glock17_m1.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.7
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_glock17_m1"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.77127, -204.99336, 0.29198),
	ang = Angle(0, 90, 0),
	fov = 2.905,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/glock17_m1/w_glock17_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.002, 4.187, 2.506),
						["UniqueID"] = "1533560339",
						["Bone"] = "pelvis",
						["Name"] = "glock17_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5092986477",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_glock17_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3778221071",
	},
},
}
