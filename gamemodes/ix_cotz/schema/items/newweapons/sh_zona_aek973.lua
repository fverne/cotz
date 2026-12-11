ITEM.name = "AEK-973"
ITEM.description = "AEK-973, chambered for 7.62x39MM."
ITEM.longdesc = "The AEK-973 is a 7.62x39mm version of AEK-971 developed at the Kovrov Mechanical Plant under the direction of Stanislav Ivanovich Koksharov based on SA-006 system. Based on previous AK rifles in internal design and layout, the AEK-973 is also equipped with a recoil-balancing mechanism, resulting in more controllable automatic fire. Small batches of this rifle were manufactured for the Russian MVD."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/aek973/w_aek973.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.25
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_aek973"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-9.1419, -205.58549, -3.4816),
	ang = Angle(0, 90, 0),
	fov = 11.541,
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
						["Model"] = "models/cotz/zona/aek973/w_aek973.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-3.877, -3.803, -9.358),
						["UniqueID"] = "2888919352",
						["Bone"] = "spine 2",
						["Name"] = "aek973",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3628642630",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_aek973@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4401820452",
	},
},
}
