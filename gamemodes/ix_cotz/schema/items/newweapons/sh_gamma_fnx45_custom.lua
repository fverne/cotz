ITEM.name = "FNX-45 [custom]"
ITEM.description = "FNX-45 [custom], chambered for .45 ACP."
ITEM.longdesc = "Improving on the FNP-45, the FNX-45 is the latest in technological advancements in handgun engineering, offering .45 ACP performance and a host of unique features that no other handgun can match. The cold hammer-forged stainless steel barrel has a threaded muzzle for the integrated suppressor and the stainless steel slide comes with high-profile combat night sights for easier target acquisition."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_fnx45_custom.mdl"

ITEM.price = 8000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.3
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_fnx45_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.20938, -134.89972, 0.74508),
	ang = Angle(0, 90, 0),
	fov = 4.693,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_fnx45_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.643, 5.562, 1.908),
						["UniqueID"] = "1857961831",
						["Bone"] = "pelvis",
						["Name"] = "fnx45_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4742895385",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fnx45_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3306229115",
	},
},
}
