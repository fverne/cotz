ITEM.name = "Colt M1911A1 .45 ACP (Duty)"
ITEM.description = "Colt M1911A1 (Duty), chambered for .45 ACP."
ITEM.longdesc = "Designed by John Browning, the M1911 is an extremely reliable and robust pistol that remained the standard-issue side arm of the US military from 1911 to 1985. To this day, it remains very popular for military, police and civilian use around the world. The \"Aries\" has been modified with a feather-trigger for faster firing, lightweight parts for easier concealed carry and a tritium ironsight."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/colt1911_duty.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.075
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_colt1911_duty"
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
						["UniqueID"] = "5104832456",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_duty",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1412204470",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_duty@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2325396948",
	},
},
}
