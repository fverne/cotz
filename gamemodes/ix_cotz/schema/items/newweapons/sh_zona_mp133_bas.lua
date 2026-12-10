ITEM.name = "MP-133 (BAS)"
ITEM.description = "MP-133 (BAS), chambered for 12 Gauge."
ITEM.longdesc = "The MP-133 is a product of the Izhevsk Mechanical Plant. This shotgun is an evolution of the earlier IZh-81 pump action shotgun, and is intended for civilian and security markets. It is produced in two basic versions: standard MP-133 with tubular magazine and MP-133K with detachable box magazine, both versions can be in various barrel lengths and styles, wood or polymer furniture, fixed or side folding polymer stock or pistol grip only. The MP-133 shotgun uses traditional pump action with sliding forend that has dual action bars. Locking is achieved by a tilting locking piece, installed in the bolt and engages the notch in the barrel extension when in battery. Feed is from tubular underbarrel magazine that holds 4 rounds, though capacity can be enhanced by installing magazine extension tubes."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/mp133_bas/w_mp133_bas.mdl"

ITEM.price = 10200
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_mp133_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(30.61073, -206.82181, -4.26305),
	ang = Angle(0, 90, 0),
	fov = 11.184,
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
						["Model"] = "models/cotz/zona/mp133_bas/w_mp133_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(35.702, -2.065, -5.78),
						["UniqueID"] = "4012481033",
						["Bone"] = "spine 2",
						["Name"] = "mp133_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2605740663",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp133_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1165406229",
	},
},
}
