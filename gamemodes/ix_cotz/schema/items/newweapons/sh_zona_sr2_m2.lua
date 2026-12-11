ITEM.name = "Mangun's SR-2M"
ITEM.description = "Mangun's SR-2M, chambered for 9x21MM."
ITEM.longdesc = "SR.2 \"Veresk\" is a Russian submachine gun (manufactured by TsNIITOCHMASH), designed to engage enemy personnel in close combat (at a distance of up to 200 m) using individual body armor. The main advantage of the SR-2 is its high firepower, high accuracy of fire and the destructive effect of a bullet at close range."
ITEM.category = "ZONA Weapons (9x21mm)"

ITEM.model = "models/cotz/zona/sr2_m2/w_sr2_m2.mdl"

ITEM.price = 18000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 1.8
ITEM.bulletweight = 0.01714

ITEM.class = "cw_cotz_zona_sr2_m2"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.26621, -204.23127, -1.95354),
	ang = Angle(0, 90, 0),
	fov = 6.264,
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
						["Model"] = "models/cotz/zona/sr2_m2/w_sr2_m2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.159, -4.893, -4.956),
						["UniqueID"] = "1529632261",
						["Bone"] = "spine 2",
						["Name"] = "sr2_m2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5088067195",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sr2_m2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3781133337",
	},
},
}
