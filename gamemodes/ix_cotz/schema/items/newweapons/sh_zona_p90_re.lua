ITEM.name = "FN P90"
ITEM.description = "FN P90, chambered for 5.7x28MM."
ITEM.longdesc = "The FN P90 submachine gun was developed in the late 1980s as a personal defence weapon for troops whose primary activities does not include small arms, such as vehicle and tank crew members, artillery crews etc. Standard pistols and submachine guns were proven ineffective against enemies wearing body armour. FN designers developed a new round, initially designated as SS90, to achieve high penetration while keeping recoil low FN used a small-bore approach, creating a round that looked like the scaled down 5.56 NATO round. The result was FN P90 personal defence weapon, introduced in 1990 along with improved 5.7x28 SS190 ammunition which replaced polymer cored bullets with heavier dual core, steel and aluminium, bullets for better penetration against body armour."
ITEM.category = "ZONA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/zona/p90_re/w_p90_re.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.78
ITEM.bulletweight = 0.006

ITEM.class = "cw_cotz_zona_p90_re"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.97833, -204.42943, 2.15767),
	ang = Angle(0, 90, 0),
	fov = 6.596,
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
						["Model"] = "models/cotz/zona/p90_re/w_p90_re.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.626, -4.742, -2.831),
						["UniqueID"] = "4665487069",
						["Bone"] = "spine 2",
						["Name"] = "p90_re",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1910269603",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_p90_re@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2613746881",
	},
},
}
