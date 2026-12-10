ITEM.name = "SIG Sauer P320 RXP"
ITEM.description = "SIG Sauer P320 RXP, chambered for 9x19MM."
ITEM.longdesc = "This is an amazing pistol that Nimble found, a very recent addition to the SIG-Sauer pistols, so consider yourself extra-lucky. Chambered in 9mm, one can easily re-chamber it to .45 ACP, just find yourself a technician. It uses a \"Strike-Action\" mechanism, which should heavily reduce recoil even with .45 ACP. It has unmatched reliability, very good accuracy and perfect recoil. The best pistol you can get, especially .45 ACP if rechambered for such."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/sig220_nimble/w_sig220_nimble.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.746
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_sig220_nimble"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.31221, -204.88002, -0.45112),
	ang = Angle(0, 90, 0),
	fov = 2.909,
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
						["Model"] = "models/cotz/zona/sig220_nimble/w_sig220_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.651, 4.918, 2.955),
						["UniqueID"] = "3817199597",
						["Bone"] = "pelvis",
						["Name"] = "sig220_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2271952787",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sig220_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1499006449",
	},
},
}
