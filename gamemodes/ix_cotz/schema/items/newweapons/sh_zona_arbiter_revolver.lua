ITEM.name = "Judgement"
ITEM.description = "Judgement, chambered for 5.56x45MM."
ITEM.longdesc = "The Judgement Revolver is a formidable firearm, blending classic revolver aesthetics with modern firepower. Chambered in the popular 5.56x45mm NATO round, this revolver boasts a sleek, ergonomic design coupled with a 4-round cylinder capacity, offering a unique balance of power and precision. Whether for self-defense or sport shooting, the Arbiter Revolver promises reliable performance and a distinctive shooting experience."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/arbiter_revolver/w_arbiter_revolver.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.3
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_arbiter_revolver"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-4.71424, -205.77678, -3.12885),
	ang = Angle(0, 90, 0),
	fov = 3.602,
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
						["Model"] = "models/cotz/zona/arbiter_revolver/w_arbiter_revolver.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.982, -0.18, 6.895),
						["UniqueID"] = "4062060912",
						["Bone"] = "pelvis",
						["Name"] = "arbiter_revolver",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2522020110",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_arbiter_revolver@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1215376236",
	},
},
}
