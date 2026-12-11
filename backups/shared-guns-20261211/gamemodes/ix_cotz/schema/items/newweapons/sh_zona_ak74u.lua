ITEM.name = "AKS-74UN"
ITEM.description = "AKS-74UN, chambered for 5.45x39MM."
ITEM.longdesc = "The AKS-74U was intended for use mainly by Spetsnaz units, airborne infantry, rear-echelon support units and armoured vehicle crews, who require a compact but relatively powerful individual automatic weapon. The AKS-74U is significantly more manoeuvrable in tight quarters than the AKS-74, but a significant decline in muzzle velocity resulted in a decrease in effective range."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak74u/w_ak74u.mdl"

ITEM.price = 14500
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.48
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak74u"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.74973, -205.84336, -4.03793),
	ang = Angle(0, 90, 0),
	fov = 8.285,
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
						["Model"] = "models/cotz/zona/ak74u/w_ak74u.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.534, -3.473, -9.212),
						["UniqueID"] = "3709738329",
						["Bone"] = "spine 2",
						["Name"] = "ak74u",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2303915303",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74u@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1467035461",
	},
},
}
