ITEM.name = "Beretta M9A3 (Full Auto)"
ITEM.description = "Beretta M9A3 fitted with a full-auto selector."
ITEM.longdesc = "The modified Beretta M9A3 can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_beretta.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.08
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_beretta_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.03278, -262.59216, 0.81143),
	ang = Angle(0, 90, 0),
	fov = 2.599,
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
						["Model"] = "models/cotz/gamma/world/w_beretta.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.363, 6.425, 1.745),
						["UniqueID"] = "2831199276",
						["Bone"] = "pelvis",
						["Name"] = "beretta",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1835700406",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1427948970",
	},
},
}
