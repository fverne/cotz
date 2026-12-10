ITEM.name = "Mk 14 EBR (SASS)"
ITEM.description = "Mk 14 EBR (SASS), chambered for 7.62x51MM."
ITEM.longdesc = "United States Navy Mark 14 Enhanced Battle Rifle (Mk 14 Enhanced Battle Rifle, \"improved combat rifle\") - American Marksman rifle, created by special operations of the US Navy based on the M14 rifle. Used by a number of special units of the Navy, including SEAL."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/m1a_sass/w_m1a_sass.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 5.1
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_m1a_sass"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(31.4049, -208.85344, -4.76228),
	ang = Angle(0, 90, 0),
	fov = 11.569,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/m1a_sass/w_m1a_sass.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(36.525, -0.034, -6.231),
						["UniqueID"] = "2184074999",
						["Bone"] = "spine 2",
						["Name"] = "m1a_sass",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3863199369",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m1a_sass@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5240882411",
	},
},
}
