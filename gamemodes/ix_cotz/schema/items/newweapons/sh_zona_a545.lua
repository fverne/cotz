ITEM.name = "A-545"
ITEM.description = "A-545, chambered for 5.45x39MM."
ITEM.longdesc = "The A-545 is a successor of the AEK-971 that saw limited service in the Russian Army, making it very rare even in The Zone. Other than its subtle improvements, which includes a more compact yet ergonomic sliding stock, a rotatory rear drum aperture sight and a two-round burst instead of three, the most obvious would be the lack of a dovetail mount in favour of a Picatinny rail, allowing it to use NATO scopes."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/a545/w_a545.mdl"

ITEM.price = 24200
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_a545"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-8.32353, -205.2386, -3.59052),
	ang = Angle(0, 90, 0),
	fov = 11.335,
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
						["Model"] = "models/cotz/zona/a545/w_a545.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-3.048, -4.141, -9.369),
						["UniqueID"] = "3256490351",
						["Bone"] = "spine 2",
						["Name"] = "a545",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2782855441",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_a545@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2009416563",
	},
},
}
