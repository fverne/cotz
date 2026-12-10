ITEM.name = "Glastinghouse Pegasus 44"
ITEM.description = "Glastinghouse Pegasus 44, chambered for .357 Magnum."
ITEM.longdesc = "Although the details of its design are still classified, it is known that it is based in a large frame and, although it is not as heavy as its size seems to suggest, it cannot be said to be a light weapon. However, that weight and its excellent ergonomics help absorb a good part of the recoil of its powerful .44 cartridge. It is also very accurate compared to other revolvers in its category, although somewhat difficult to aim due to its size. However, where it especially stands out is in its firepower: with a capacity for 8 .44 rounds, it can finish off any known threat in The Zone without having to reload a single time. The biggest drawbacks are its exorbitant costs of acquisition and maintenance as it is such an exclusive ordnance. Although considering that money has never been more than a secondary problem for the mercenaries, it is likely that more and more of these handguns will be seen soon in The Zone"
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/zzz_glastinghouse_pegasus/w_zzz_glastinghouse_pegasus.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_zzz_glastinghouse_pegasus"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-4.95737, -207.37878, -8.70429),
	ang = Angle(0, 90, 0),
	fov = 5.237,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/zzz_glastinghouse_pegasus/w_zzz_glastinghouse_pegasus.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-0.666, 0.666, 10.685),
						["UniqueID"] = "4519770004",
						["Bone"] = "pelvis",
						["Name"] = "zzz_glastinghouse_pegasus",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2039144426",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_zzz_glastinghouse_pegasus@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2805540232",
	},
},
}
