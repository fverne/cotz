ITEM.name = "FN Five-seveN (BAS)"
ITEM.description = "FN Five-seveN (BAS), chambered for 5.7x28MM."
ITEM.longdesc = "The Five-seveN is a delayed blowback operated, semi-automatic firearm. The Five-seveN pistol was designed by FN Herstal as a complimentary sidearm for the P90 submachine gun. The P90 and Five-seveN share the same ammunition, the 5.7x28mm SS190 cartridge. The idea behind the ammunition and weapon is to provide good penetration against targets protected by body armour, while keeping the weapon's weight, dimensions and recoil at reasonable levels."
ITEM.category = "ZONA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/zona/fn57_bas/w_fn57_bas.mdl"

ITEM.price = 7500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.61
ITEM.bulletweight = 0.006

ITEM.class = "cw_cotz_zona_fn57_bas"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.32599, -205.0229, -0.1056),
	ang = Angle(0, 90, 0),
	fov = 2.856,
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
						["Model"] = "models/cotz/zona/fn57_bas/w_fn57_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.004, 4.655, 2.176),
						["UniqueID"] = "3689182365",
						["Bone"] = "pelvis",
						["Name"] = "fn57_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2282593507",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fn57_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1438082689",
	},
},
}
