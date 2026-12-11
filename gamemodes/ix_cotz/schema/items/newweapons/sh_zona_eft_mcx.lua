ITEM.name = "SIG MCX \"AR-15\""
ITEM.description = "SIG MCX \"AR-15\", chambered for 5.56x45MM."
ITEM.longdesc = "The SIG MCX is a family of firearms designed and manufactured by SIG Sauer, produced in both selective fire and semi-automatic only models, and features a short-stroke gas piston system, which is inherited from the earlier SIG MPX submachine gun. The MCX is available in rifle, carbine, short-barreled rifle, and pistol configurations (the latter configuration generally conforming to the definition of a compact carbine but for taking a pistol brace rather than a buttstock)."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/eft_mcx/w_eft_mcx.mdl"

ITEM.price = 23100
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 5
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_eft_mcx"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(15.15073, -206.97969, -3.37891),
	ang = Angle(0, 90, 0),
	fov = 7.356,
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
						["Model"] = "models/cotz/zona/eft_mcx/w_eft_mcx.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.239, -2.091, -6.608),
						["UniqueID"] = "3212319692",
						["Bone"] = "spine 2",
						["Name"] = "eft_mcx",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2877354930",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_mcx@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1965240784",
	},
},
}
