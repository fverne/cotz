ITEM.name = "ShAK-12 (Suppressed)"
ITEM.description = "ShAK-12 (Suppressed), chambered for 12.7x55mm."
ITEM.longdesc = "A dedicated CQB/Urban Operations rifle, developed by request of the Russian FSB for special units that operate in urban environments against heavily armed and organized targets that need to be killed in one shot. Therefore, the ShAK-12 is designed with extreme short-range stopping power in mind."
ITEM.category = "GAMMA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/gamma/world/w_ash12_sup.mdl"

ITEM.price = 48000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 4.5
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_gamma_ash12_sup"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.92317, -260.93565, 0.54779),
	ang = Angle(0, 90, 0),
	fov = 7.086,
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
						["Model"] = "models/cotz/gamma/world/w_ash12_sup.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.86, -4.958, -4.421),
						["UniqueID"] = "3143737306",
						["Bone"] = "spine 2",
						["Name"] = "ash12_sup",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3482875812",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ash12_sup@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4314803654",
	},
},
}
