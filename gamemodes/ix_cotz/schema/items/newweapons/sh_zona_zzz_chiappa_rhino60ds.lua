ITEM.name = "Chiappa Rhino 60DS"
ITEM.description = "Chiappa Rhino 60DS, chambered for .357 Magnum."
ITEM.longdesc = "The Chiappa Rhino is a revolver produced by Italian manufacturer Chiappa Firearms. The Rhino's frame is CNC-machined from a solid block of high-tensile aluminium alloy and all internal parts are CNC-machined from steel. Its most distinctive feature is that the barrel is on a much lower bore axis, as the Rhino fires from the lowermost chamber of the cylinder rather than from the topmost chamber in conventional revolvers. In order to reduce weight, the frame of the Rhino is made of Ergal (an aluminium alloy), and the receiver is CNC-machined from a solid block of high-tensile aluminium. Virtually all components are CNC-machined as well; this manufacturing process yields a very precise fit with minimal tolerances. The version mainly avaible in the zone is the 60DS (6-inch barrel) chambered in .357 Magnum."
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/zzz_chiappa_rhino60ds/w_zzz_chiappa_rhino60ds.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.936
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_zzz_chiappa_rhino60ds"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.06871, -207.19924, -9.0324),
	ang = Angle(0, 90, 0),
	fov = 3.475,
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
						["Model"] = "models/cotz/zona/zzz_chiappa_rhino60ds/w_zzz_chiappa_rhino60ds.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-0.477, 2.55, 10.336),
						["UniqueID"] = "2029612252",
						["Bone"] = "pelvis",
						["Name"] = "zzz_chiappa_rhino60ds",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4513113250",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_zzz_chiappa_rhino60ds@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3265683136",
	},
},
}
