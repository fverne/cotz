ITEM.name = "USP45 Tactical"
ITEM.description = "USP45 Tactical, chambered for .45 ACP."
ITEM.longdesc = "Considered to be an improvement of the MK23 and USP, it's actually more an improvement of the USP itself in a more compact format. It incorporates an extended, threaded barrel with O-ring, which increases accuracy and reduces recoil as well as allows the integration of a suppressor by default, adjustable micrometer rear sight, with tritium sights for rear & front. All these enhancements, it's clear that this is not a \"fresh out of the manufacture\" USP Tactical, since the plastic is rather worn & cast while the trigger is tampered with. This could be modifications made in the black market, either way, still a worthy, reliable .45 ACP (or 9mm if you change the caliber) pistol."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/usp_match/w_usp_match.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.03
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_usp_match"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.67742, -204.81927, -0.40251),
	ang = Angle(0, 90, 0),
	fov = 3.749,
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
						["Model"] = "models/cotz/zona/usp_match/w_usp_match.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.783, 4.333, 3.179),
						["UniqueID"] = "3912124838",
						["Bone"] = "pelvis",
						["Name"] = "usp_match",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2101531096",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_usp_match@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1398870970",
	},
},
}
