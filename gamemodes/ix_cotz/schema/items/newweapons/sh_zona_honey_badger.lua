ITEM.name = "Honey Badger"
ITEM.description = "Honey Badger, chambered for 5.56x45MM."
ITEM.longdesc = "The Honey Badger was developed with a standard M4 upper and lower receiver, a short barrel with a very short gas impingement system and fast rate of rifling twist, a large conventional detachable silencer, and a proprietary buffer tube and collapsible stock featuring two prongs."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/honey_badger/w_honey_badger.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.9
ITEM.bulletweight = 0.0185

ITEM.class = "cw_cotz_zona_honey_badger"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.63544, -206.71556, -3.80001),
	ang = Angle(0, 90, 0),
	fov = 8.076,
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
						["Model"] = "models/cotz/zona/honey_badger/w_honey_badger.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.795, -2.409, -7.409),
						["UniqueID"] = "1369222261",
						["Bone"] = "spine 2",
						["Name"] = "honey_badger",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5198144523",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_honey_badger@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3891240553",
	},
},
}
