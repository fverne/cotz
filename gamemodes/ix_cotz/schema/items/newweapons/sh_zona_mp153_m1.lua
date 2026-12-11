ITEM.name = "MP-153 \"Carabineer\""
ITEM.description = "MP-153 \"Carabineer\", chambered for 12 Gauge."
ITEM.longdesc = "The first semi-automatic shotgun designed and manufactured by the Izhevsk Mechanical Plant, the MP-153 is one of the most popular semi-automatic shotguns of Russian origin and is widely used for various game hunting. Developed alongside the pump action MP-133 shotgun, it shares many of its parts and is known for its reliability and solid, heavy construction. The \"Carabineer\" includes a muzzle break and Picatinny rail."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/mp153_m1/w_mp153_m1.mdl"

ITEM.price = 23500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_mp153_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(24.52334, -206.68291, -4.30138),
	ang = Angle(0, 90, 0),
	fov = 15.612,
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
						["Model"] = "models/cotz/zona/mp153_m1/w_mp153_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(29.658, -2.284, -6.486),
						["UniqueID"] = "2784941504",
						["Bone"] = "spine 2",
						["Name"] = "mp153_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3254402494",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp153_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4492888028",
	},
},
}
