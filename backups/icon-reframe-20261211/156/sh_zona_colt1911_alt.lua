ITEM.name = "Smith & Wesson 659"
ITEM.description = "Smith & Wesson 659, chambered for 9x19MM."
ITEM.longdesc = "The Smith & Wesson Model 659 is a 9mm compact pistol manufactured in 1981 and discontinued in 1988, despite so, a lot of folks from the black market are able to obtain it, let alone even make some illegaly even. The S&W 659 is constructed almost entirely from stainless steel and is thus extremely resistant to harsh weather conditions. Since it's very easy to do so, any technician can change the caliber to .45 ACP, turning it into a S&W Model 645 lookalike. Overall, good backup pistol if you need less weight and better close quarter combat."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/colt1911_alt/w_colt1911_alt.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.78
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_colt1911_alt"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.46539, -205.0484, -0.69358),
	ang = Angle(0, 90, 0),
	fov = 2.937,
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
						["Model"] = "models/cotz/zona/colt1911_alt/w_colt1911_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.453, 4.154, 3.381),
						["UniqueID"] = "4788793623",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1233774953",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_colt1911_alt@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2535201547",
	},
},
}
