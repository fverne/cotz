ITEM.name = "FARA 83"
ITEM.description = "FARA 83, chambered for 5.56x45MM."
ITEM.longdesc = "The FARA 83 (Fusil Automatico Republica Argentina) or FAA 81, (Fusil Automatico Argentino) was a rifle locally designed and developed for the Argentine Army in the 1980s. It is one of the first indigenously designed assault rifles in the continent.\nThe rifle has a trigger group that enables semi-automatic and fully automatic fire and originally used a proprietary 30-round Beretta AR70 magazine, but some crafty mechanic in the Zone converted the magwell and feeder to accept standard STANAG magazine."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/fara83/w_fara83.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.95
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_fara83"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.90395, -205.09078, -0.64493),
	ang = Angle(0, 90, 0),
	fov = 12.477,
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
						["Model"] = "models/cotz/zona/fara83/w_fara83.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.761, -4.033, -4.761),
						["UniqueID"] = "3143706837",
						["Bone"] = "spine 2",
						["Name"] = "fara83",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3482841259",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fara83@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4314772169",
	},
},
}
