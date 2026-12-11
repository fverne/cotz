ITEM.name = "Glock 19 Tan"
ITEM.description = "Glock 19 Tan, chambered for 9x19MM."
ITEM.longdesc = "The Glock 19X is an Austrian pistol based on the Glock 19 Modular Handgun System developed by Glock. Glock 19X is a hybrid of the Glock 17 and Glock 19 models: bolt and barrel of the 19th model, and the long handle of the very first 17th model. Also, the Glock 19X is devoid of sub-finger recesses, but has a loop for a safety cord. The gun is made in the Coyote color. Comes in semi full auto by default. Can not hold a silencer. Has bit more RPM, barely higher change to misfire."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/eft_glock19/w_eft_glock19.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.625
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_glock19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.0707, -205.33788, -1.38025),
	ang = Angle(0, 90, 0),
	fov = 2.545,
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
						["Model"] = "models/cotz/zona/eft_glock19/w_eft_glock19.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.099, 12.226, 0.619),
						["UniqueID"] = "4909372503",
						["Bone"] = "pelvis",
						["Name"] = "eft_glock19",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1088027689",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_glock19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2397849163",
	},
},
}
