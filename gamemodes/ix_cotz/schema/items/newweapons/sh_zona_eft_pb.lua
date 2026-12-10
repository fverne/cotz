ITEM.name = "PB (EFT)"
ITEM.description = "PB (EFT), chambered for 9x18MM."
ITEM.longdesc = "The PB silenced pistol (Pistolet Besshumnyy - \"Silenced Pistol\", GRAU Index 6П9) was designed with a two-part suppressor, the main suppressor and a section built into the barrel, which allows the weapon to be operated without problems even without the main suppressor attached, but operating the weapon this way will not mitigate the sound or muzzle flash. It was intended for army reconnaissance groups and USSR KGB personnel and introduced into service in 1967. Still operated nowadays by FSB special forces and internal troops of Ministry of Internal Affairs."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/eft_pb/w_eft_pb.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 2.2
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_eft_pb"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.84149, -205.09749, 0.65186),
	ang = Angle(0, 90, 0),
	fov = 3.280,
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
						["Model"] = "models/cotz/zona/eft_pb/w_eft_pb.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.843, 6.904, 1.036),
						["UniqueID"] = "4042232826",
						["Bone"] = "pelvis",
						["Name"] = "eft_pb",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2500492164",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_pb@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1251789286",
	},
},
}
