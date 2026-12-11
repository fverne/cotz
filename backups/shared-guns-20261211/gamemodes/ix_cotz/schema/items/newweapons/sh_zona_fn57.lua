ITEM.name = "FN Five-seveN"
ITEM.description = "FN Five-seveN, chambered for 5.7x28MM."
ITEM.longdesc = "The Five-seveN is a delayed blowback operated, semi-automatic firearm. The Five-seveN pistol was designed by FN Herstal as a complimentary sidearm for the P90 submachine gun. The P90 and Five-seveN share the same ammunition, the 5.7x28mm SS190 cartridge. The idea behind the ammunition and weapon is to provide good penetration against targets protected by body armour, while keeping the weapon's weight, dimensions and recoil at reasonable levels."
ITEM.category = "ZONA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/zona/fn57/w_fn57.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.625
ITEM.bulletweight = 0.006

ITEM.class = "cw_cotz_zona_fn57"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.62684, -204.80458, -0.2294),
	ang = Angle(0, 90, 0),
	fov = 3.147,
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
						["Model"] = "models/cotz/zona/fn57/w_fn57.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.72, 6.095, 2.328),
						["UniqueID"] = "4482425866",
						["Bone"] = "pelvis",
						["Name"] = "fn57",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1598401652",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fn57@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2975823382",
	},
},
}
