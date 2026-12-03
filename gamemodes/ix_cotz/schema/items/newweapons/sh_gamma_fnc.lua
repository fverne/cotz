ITEM.name = "FN FNC"
ITEM.description = "FN FNC, chambered for 5.56x45mm."
ITEM.longdesc = "A selective fire, gas-operated assault rifle developed as a less expensive alternative to the M16. Using mostly pressed steel and plastic components, the FN FNC is surprisingly light and controllable and when comparing its cost to similar imports, the true value of the rifle becomes even more apparent."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_fnc.mdl"

ITEM.price = 22500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.06
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_fnc"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.3974, -245.00646, 1.57067),
	ang = Angle(0, 90, 0),
	fov = 10.278,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_fnc.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.03, -5.516, -2.583),
						["UniqueID"] = "2359100502",
						["Bone"] = "spine 2",
						["Name"] = "fnc",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4174646312",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fnc@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4948350538",
	},
},
}
