ITEM.name = "Barrett M82A2"
ITEM.description = "Barrett M82A2, chambered for 12.7x99mm."
ITEM.longdesc = "The M82A2 is a rare, prototype bullpup version of the Barrett M82A1, an Anti-Materiel Rifle (AMR), designed for shoulder firing to compensate for heavy recoil. It features a pistol grip and trigger ahead of the magazine, hence the bullpup design, it also has a buttpad below the receiver and a forward grip. Only a small number were ever manufactured, primarily for testing. Comes with a 29-inch (73cm) barrel."
ITEM.category = "ZONA Weapons (12.7x99mm)"

ITEM.model = "models/cotz/zona/m82a2/w_m82a2.mdl"

ITEM.price = 65000
ITEM.width = 7
ITEM.height = 2
ITEM.unloadedweight = 10.7
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_m82a2"
ITEM.previousAmmo = ".338 Lapua"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.04273, -204.66259, 3.20762),
	ang = Angle(0, 90, 0),
	fov = 18.911,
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
						["Model"] = "models/cotz/zona/m82a2/w_m82a2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.515, -4.462, -1.57),
						["UniqueID"] = "1793186255",
						["Bone"] = "spine 2",
						["Name"] = "m82a2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4279714225",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m82a2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3500999635",
	},
},
}
