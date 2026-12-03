ITEM.name = "Beretta 92F (Full-Auto)"
ITEM.description = "Beretta 92F fitted with a full-auto selector."
ITEM.longdesc = "The modified Beretta 92F can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_beretta_alt.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.08
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_beretta_alt_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.05175, -288.8116, 0.90659),
	ang = Angle(0, 90, 0),
	fov = 2.363,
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
						["Model"] = "models/cotz/gamma/world/w_beretta_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.522, 6.455, 1.728),
						["UniqueID"] = "2673546546",
						["Bone"] = "pelvis",
						["Name"] = "beretta_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1231688886",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_alt_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1212615053",
	},
},
}
