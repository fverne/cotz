ITEM.name = "Ithaca M37 \"Sawn Off\""
ITEM.description = "Ithaca M37 \"Sawn Off\", chambered for 12 Gauge."
ITEM.longdesc = "An 'unofficial' shortened variant of the Ithaca M37, in other words, a field modification of it. By sawing off the stock, some weight is reduced and the length of the gun is shortened, making it better for conceal carry. Done mostly by Bandits and Renegades, who also carry such. One true benefit would be that it's at least just a bit better than the Stakeout, retaining the same barrel length, hence not having that severe accuracy loss."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/ithacam37_sawnoff/w_ithacam37_sawnoff.mdl"

ITEM.price = 10200
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ithacam37_sawnoff"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.12615, -204.74111, -0.30233),
	ang = Angle(0, 90, 0),
	fov = 10.924,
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
						["Model"] = "models/cotz/zona/ithacam37_sawnoff/w_ithacam37_sawnoff.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.942, -4.36, -4.279),
						["UniqueID"] = "4141859056",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_sawnoff",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2467977358",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ithacam37_sawnoff@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1017940716",
	},
},
}
