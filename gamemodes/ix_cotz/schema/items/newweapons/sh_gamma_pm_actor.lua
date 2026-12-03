ITEM.name = "Makarov PM (Veteran)"
ITEM.description = "Makarov PM (Veteran), chambered for 9x18mm."
ITEM.longdesc = "This Soviet legacy is one of the best compact self-defence handguns available. Small, highly reliable, easy to use and easy to maintain, the Pistol Makarova was selected because of its simplicity, easy manufacturing, accuracy and reasonable stopping power. Unfortunately though, it loses out to modern pistols in its class in terms of weight, magazine size and general performance. The \"Ceremonial\" was originally given to Alexander Degtyarev as a reward for \"Successful execution of highly dangerous state orders, as well as valor and courage shown in the line of duty\". Other than the addition of tritium iron sights, the pistol's differences are of little note."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pm_actor.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.73
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pm_actor"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.17416, -200.24912, 0.18035),
	ang = Angle(0, 90, 0),
	fov = 2.464,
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
						["Model"] = "models/cotz/gamma/world/w_pm_actor.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.782, 4.868, 2.941),
						["UniqueID"] = "3941292735",
						["Bone"] = "pelvis",
						["Name"] = "pm_actor",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2131145409",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm_actor@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1352691875",
	},
},
}
