ITEM.name = "AKS-74UNB (customised)"
ITEM.description = "AKS-74UNB (customised), chambered for 5.45x39MM."
ITEM.longdesc = "The AKS-74U was intended for use mainly by Spetsnaz units, airborne infantry, rear-echelon support units and armoured vehicle crews, who require a compact but relatively powerful individual automatic weapon. The AKS-74U is significantly more manoeuvrable in tight quarters than the AKS-74, but a significant decline in muzzle velocity resulted in a decrease in effective range. This special variant has a 45 round RPK magazine, an integrated Kobra sight and an integrated suppressor."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak74u_snag/w_ak74u_snag.mdl"

ITEM.price = 14500
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.48
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak74u_snag"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.48039, -205.43965, -3.22186),
	ang = Angle(0, 90, 0),
	fov = 9.054,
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
						["Model"] = "models/cotz/zona/ak74u_snag/w_ak74u_snag.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.716, -3.857, -8.363),
						["UniqueID"] = "4922511674",
						["Bone"] = "spine 2",
						["Name"] = "ak74u_snag",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1100122436",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74u_snag@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2402597670",
	},
},
}
