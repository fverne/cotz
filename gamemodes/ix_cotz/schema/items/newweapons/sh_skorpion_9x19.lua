ITEM.name = "Skorpion (9x19mm)"
ITEM.description = "A compact submachine gun chambered for 9x19mm."
ITEM.longdesc = "Originally chambered for .32 ACP (vz.61), it was developed for use with security forces and was adopted by the Czechoslovak Army in 1961 as a personal sidearm for lower-ranking army staff, vehicle drivers, armoured vehicle personnel and special forces. Although mass production of the model vz.68 never took place, a large number of pre-production vz.68 models made their way into the Zone."

ITEM.model = "models/cotz/zona/vz61_scorpion_m1/w_vz61_scorpion_m1.mdl"

ITEM.price = 6200
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.44
ITEM.bulletweight = 0.010625

ITEM.class = "cw_skorpion_9x19"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.canRepair = true

ITEM.iconCam = {
	pos = Vector(2.33156, -204.32003, 0.48252),
	ang = Angle(0, 90, 0),
	fov = 6.856,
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
						["Model"] = "models/cotz/zona/vz61_scorpion_m1/w_vz61_scorpion_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.101, -4.841, -4.128),
						["UniqueID"] = "4618312921",
						["Bone"] = "spine 2",
						["Name"] = "vz61_scorpion_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1999320231",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_skorpion_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2845372101",
	},
},
}
