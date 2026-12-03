ITEM.name = "M249 SAW"
ITEM.description = "M249 SAW, chambered for 5.56x45mm."
ITEM.longdesc = "The M249 is a belt fed, American adaptation of the Belgian FN Minimi machine gun that has seen action in every major conflict involving the United States since the U.S. invasion of Panama in 1989. The M249 SAW provides infantry squads with a high rate of machine gun fire, combined with the accuracy and portability of a rifle."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_m249.mdl"

ITEM.price = 55000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.68
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_m249"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.64206, -258.12925, 3.21462),
	ang = Angle(0, 90, 0),
	fov = 10.267,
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
						["Model"] = "models/cotz/gamma/world/w_m249.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.093, -5.618, -0.919),
						["UniqueID"] = "1476414147",
						["Bone"] = "spine 2",
						["Name"] = "m249",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5032755901",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m249@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3788210399",
	},
},
}
