ITEM.name = "SR-2M Veresk"
ITEM.description = "SR-2M Veresk, chambered for 9x21MM."
ITEM.longdesc = "SR.2 \"Veresk\" is a Russian submachine gun (manufactured by TsNIITOCHMASH), designed to engage enemy personnel in close combat (at a distance of up to 200 m) using individual body armor. The main advantage of the SR-2 is its high firepower, high accuracy of fire and the destructive effect of a bullet at close range."
ITEM.category = "ZONA Weapons (9x21mm)"

ITEM.model = "models/cotz/zona/sr2_veresk/w_sr2_veresk.mdl"

ITEM.price = 18000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 1.65
ITEM.bulletweight = 0.01714

ITEM.class = "cw_cotz_zona_sr2_veresk"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.42745, -204.48572, -3.34766),
	ang = Angle(0, 90, 0),
	fov = 7.784,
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
						["Model"] = "models/cotz/zona/sr2_veresk/w_sr2_veresk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.593, -4.697, -7.487),
						["UniqueID"] = "5264572894",
						["Bone"] = "spine 2",
						["Name"] = "sr2_veresk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1302731168",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sr2_veresk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2147470274",
	},
},
}
