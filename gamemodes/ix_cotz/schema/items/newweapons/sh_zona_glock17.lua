ITEM.name = "Glock 17 (GLOCK17)"
ITEM.description = "Glock 17 (GLOCK17), chambered for 9x19MM."
ITEM.longdesc = "A classic polymer-framed, short recoil-operated pistol trusted by law enforcement officers and military personnel around the globe because of its unsurpassed reliability, optimal magazine capacity and low weight. The Glock 17 is easy to operate and maintain and is a versatile weapon that can be used for self-defense, target shooting, or combat situations. This pistol has been equipped with an integrated base for sight installation, a tactical rubber grip and a threaded barrel among various internal modifications."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/glock17/w_glock17.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.625
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_glock17"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.04651, -204.8639, -0.48466),
	ang = Angle(0, 90, 0),
	fov = 3.294,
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
						["Model"] = "models/cotz/zona/glock17/w_glock17.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.67, 4.685, 3.087),
						["UniqueID"] = "1552904062",
						["Bone"] = "pelvis",
						["Name"] = "glock17",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4436174592",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_glock17@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3594280290",
	},
},
}
