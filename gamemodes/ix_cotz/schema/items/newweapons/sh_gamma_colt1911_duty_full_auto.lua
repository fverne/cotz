ITEM.name = "Colt M1911A1 .45 ACP (Duty) (Full-Auto)"
ITEM.description = "Colt M1911A1 .45 ACP (Duty) fitted with a full-auto selector."
ITEM.longdesc = "The modified Colt M1911A1 .45 ACP (Duty) can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/colt1911_duty.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.165
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_colt1911_duty_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.7183, -228.16251, 0.61048),
	ang = Angle(0, 90, 0),
	fov = 2.697,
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
						["Model"] = "models/cotz/gamma/world/colt1911_duty.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.108, 6.115, 1.893),
						["UniqueID"] = "3434178170",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_duty",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "951220022",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_duty_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3181881708",
	},
},
}
