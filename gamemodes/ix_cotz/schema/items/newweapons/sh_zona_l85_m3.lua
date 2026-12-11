ITEM.name = "L85 A2 Tactic"
ITEM.description = "L85 A2 Tactic, chambered for 5.56x45MM."
ITEM.longdesc = "The development of the SA80 system, which included two weapons - the SA80 IW assault rifle and SA80 LSW light machine gun, began in the late 1960s when the British Army decided to develop a new rifle, to replace the ageing 7.62x51mm L1 SLR British made FN FAL. The standard individual weapon for the British armed forces, the L85 (in its original A1 version) had numerous performance issues. The A2 variant came to be as the result of a significant upgrade in the early 2000s by Heckler & Koch and remains in service as of 2020. L85A2 is extremely reliable over a range of climates for various operational scenarios. The current L85A2 rifles are recognised as reliable and accurate, especially when using standard issue SUSAT telescope sights."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/l85_m3/w_l85_m3.mdl"

ITEM.price = 28500
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_l85_m3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.42186, -205.12697, -0.33822),
	ang = Angle(0, 90, 0),
	fov = 9.295,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/l85_m3/w_l85_m3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.267, -4.036, -4.841),
						["UniqueID"] = "1290565934",
						["Bone"] = "spine 2",
						["Name"] = "l85_m3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5251637584",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_l85_m3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3869205298",
	},
},
}
