ITEM.name = "PB (modern) (BAS)"
ITEM.description = "PB (modern) (BAS), chambered for 9x18MM."
ITEM.longdesc = "The PB (Pistolet Besshumnyj or Silent Pistol), also known in the Soviet army as 6P9, has been developed in 1967 for Spetsnaz units of the Soviet Army, as well as for KGB operatives. The pistol is based on a modified Makarov PM pistol and features an unique integral two part suppressor. Issued into service in 1967, the PB (GRAU index 6P9) is a Soviet silenced pistol based on the Makarov PM. It was intended for use by the KGB and army reconnaissance groups. The front part of the suppressor is detachable, so that the pistol can be broken down into two parts for convenient carry. The PB's integral suppressor also reduces the bullet velocity to below subsonic levels."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/pb_bas_custom/w_pb_bas_custom.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.15
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_pb_bas_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.72231, -208.17702, -0.26064),
	ang = Angle(0, 90, 0),
	fov = 4.249,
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
						["Model"] = "models/cotz/zona/pb_bas_custom/w_pb_bas_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-2.829, 16.397, -3.706),
						["UniqueID"] = "1762518768",
						["Bone"] = "pelvis",
						["Name"] = "pb_bas_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4242747022",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pb_bas_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3535860972",
	},
},
}
