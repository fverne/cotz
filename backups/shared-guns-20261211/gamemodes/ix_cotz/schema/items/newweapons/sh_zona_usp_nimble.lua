ITEM.name = "HK MK 23"
ITEM.description = "HK MK 23, chambered for .45 ACP."
ITEM.longdesc = "Developed during the 90s to replace the 1911A1 in service with Special Operations Forces. The Mk.23 SOCOM handgun was the winner of the Offensive Handgun Weapon System trials, beating out Colt's aptly dubbed \"OHWS\" pistol. With their own budget, USSOCOM was able to finance their own programs for adopting of weapons and tailored the requirements to meet their expectations. The design hinged on being able to use a suppressor reliably for extended operations in the field and to use the .45 ACP caliber. As such, it has been nicknamed the \"crew-served pistol\" by SOCOM operators due to its size. With the trials proving beyond a shadow of a doubt that it was more than good enough for Special Operations Forces, this pistol can be relied on for extended use in the Zone no matter what it might throw at you."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/usp_nimble/w_usp_nimble.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 2.02
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_usp_nimble"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.60888, -204.915, -0.36834),
	ang = Angle(0, 90, 0),
	fov = 3.424,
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
						["Model"] = "models/cotz/zona/usp_nimble/w_usp_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.727, 4.235, 3.131),
						["UniqueID"] = "5091760701",
						["Bone"] = "pelvis",
						["Name"] = "usp_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1534259779",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_usp_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2236690465",
	},
},
}
