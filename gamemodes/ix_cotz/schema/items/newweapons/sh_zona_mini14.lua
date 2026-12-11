ITEM.name = "Ruger Mini-14"
ITEM.description = "Ruger Mini-14, chambered for 5.56x45MM."
ITEM.longdesc = "The Ruger Mini-14 is a lightweight, semi-automatic rifle chambered in 5.56x45mm NATO cartridge, with a 30-rounds magazine. In production and service since 1973, the Mini-14 is heavily based on the M14 itself, looking very much alike, making people call it its Little Brother, despite the fact that neither the M14 nor the Mini-14 share their respective gas system designs. Still, to be considered as such, this weapon can be seen as a lighter M14 that also uses a lighter round, but still deadly enough, as well as a lot more reliable."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/mini14/w_mini14.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.9
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_mini14"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.04285, -205.34076, -0.64183),
	ang = Angle(0, 90, 0),
	fov = 13.024,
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
						["Model"] = "models/cotz/zona/mini14/w_mini14.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.884, -3.755, -4.527),
						["UniqueID"] = "4895852357",
						["Bone"] = "spine 2",
						["Name"] = "mini14",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1068060475",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mini14@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2382075225",
	},
},
}
