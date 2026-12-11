ITEM.name = "VSS Vintorez (Alternate)"
ITEM.description = "VSS Vintorez (Alternate), chambered for 9x39MM."
ITEM.longdesc = "VSS (Vintovka Sniperskaya Specialnaya - \"Special Sniper Rifle\") is an integrally suppressed sniper rifle, designed in the 80s in the TsNIITochMash institute for the needs of special-purpose teams and task forces."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/eft_vintorez_alt/w_eft_vintorez_alt.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.65
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_eft_vintorez_alt"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.46904, -207.80562, -5.62994),
	ang = Angle(0, 90, 0),
	fov = 12.667,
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
						["Model"] = "models/cotz/zona/eft_vintorez_alt/w_eft_vintorez_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.844, -1.409, -9.709),
						["UniqueID"] = "2943623580",
						["Bone"] = "spine 2",
						["Name"] = "eft_vintorez_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3682400738",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_vintorez_alt@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4381420416",
	},
},
}
