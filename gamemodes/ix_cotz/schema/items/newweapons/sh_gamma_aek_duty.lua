ITEM.name = "AEK-971 (Duty)"
ITEM.description = "AEK-971 (Duty), chambered for 5.45x39mm."
ITEM.longdesc = "The AEK-971 is an experimental assault rifle released around the same time as the AN-94 'Abakan'.\nThe AN-94 was chosen over it, but it was still put into limited production.\nIt has a built-in recoil compensator, meaning its recoil is felt much less by the user.\nIt's a rare specimen since it was only given out to a few select groups of the military."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/aek_duty.mdl"

ITEM.price = 24200
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_aek_duty"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.50728, -124.92971, 0.92116),
	ang = Angle(0, 90, 0),
	fov = 18.468,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/aek_duty.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.245, -4.356, -2.997),
						["UniqueID"] = "4047982356",
						["Bone"] = "spine 2",
						["Name"] = "aek_duty",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2503133034",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aek_duty@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1268022536",
	},
},
}
