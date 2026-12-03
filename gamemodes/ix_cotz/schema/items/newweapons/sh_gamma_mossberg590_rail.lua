ITEM.name = "Mossberg 590A1 [rail]"
ITEM.description = "Mossberg 590A1 [rail], chambered for 12 Gauge."
ITEM.longdesc = "Developed as a modification of the Mossberg model 500 shotgun for adoption by the US Military, this was the standard shotgun of the US Armed forces until being officially replaced by the Benelli M1014. Modifications included strengthening of the receiver, installation of a vented heatshield around the barrel, a bayonet lug, extended magazine and an aluminium trigger guard. Since 1987, Mossberg 590A1 shotguns are still used by the US Navy and US Marine Corp."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_mossberg590_rail.mdl"

ITEM.price = 10200
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_mossberg590_rail"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.14316, -171.00102, -0.37386),
	ang = Angle(0, 90, 0),
	fov = 16.823,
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
						["Model"] = "models/cotz/gamma/world/w_mossberg590_rail.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.968, -4.987, -4.223),
						["UniqueID"] = "4858595328",
						["Bone"] = "spine 2",
						["Name"] = "mossberg590_rail",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1163972734",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mossberg590_rail@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2604864028",
	},
},
}
