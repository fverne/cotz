ITEM.name = "Korth Custom 4 (Full Auto)"
ITEM.description = "Korth Custom 4 fitted with a full-auto selector."
ITEM.longdesc = "The modified Korth Custom 4 can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_korth.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.23
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_korth_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.17787, -228.23029, 0.66045),
	ang = Angle(0, 90, 0),
	fov = 2.350,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_korth.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.234, 5.604, 2.036),
						["UniqueID"] = "1798996046",
						["Bone"] = "pelvis",
						["Name"] = "korth",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "539081090",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_korth_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3893078687",
	},
},
}
