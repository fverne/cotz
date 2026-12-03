ITEM.name = "Fort-17 (SNAG)"
ITEM.description = "Fort-17 (SNAG), chambered for 9x18mm."
ITEM.longdesc = "The Fort-17 is an improvement of the Fort-12 by replacing the frame from steel to polymer, which decreases weight, although the recoil might be just a little bit worse. Comes with magazines size 13 by default instead of 12 or 13. It also has a removable grip backstrap, which can improve ergonomics."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/fort_snag.mdl"

ITEM.price = 1500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.68
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_fort_snag"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.02749, -257.33262, 0.4395),
	ang = Angle(0, 90, 0),
	fov = 2.192,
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
						["Model"] = "models/cotz/gamma/world/fort_snag.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.255, 5.537, 2.335),
						["UniqueID"] = "2195276107",
						["Bone"] = "pelvis",
						["Name"] = "fort_snag",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3869235509",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fort_snag@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5251664727",
	},
},
}
