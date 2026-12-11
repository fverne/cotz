ITEM.name = "SKS Carbine"
ITEM.description = "SKS Carbine, chambered for 7.62x39MM."
ITEM.longdesc = "The SKS is a Soviet semi-automatic carbine chambered for the 7.62x39mm round, designed in 1943 by Sergei Gavrilovich Simonov.\nIn the early 1950s, the Soviets took the SKS carbine out of front-line service and replaced it with the AK-47; however, the SKS remained in second-line service for decades.\nThe SKS is currently popular on the civilian surplus market as a hunting and marksmanship semi-automatic rifle in many countries, including the Zone."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/sks/w_sks.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.75
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_sks"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.03128, -205.4733, -1.21285),
	ang = Angle(0, 90, 0),
	fov = 13.560,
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
						["Model"] = "models/cotz/zona/sks/w_sks.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.953, -3.673, -5.429),
						["UniqueID"] = "3787413813",
						["Bone"] = "spine 2",
						["Name"] = "sks",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2243608907",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sks@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1477215017",
	},
},
}
