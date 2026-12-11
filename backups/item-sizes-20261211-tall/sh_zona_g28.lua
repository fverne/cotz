ITEM.name = "HK G28 7.62x51 marksman rifle"
ITEM.description = "HK G28 7.62x51 marksman rifle, chambered for 7.62x51MM."
ITEM.longdesc = "The HK G28 rifle was developed by Heckler&Koch specifically for the Bundeswehr as a support weapon for small infantry units. The G28 is based on the HK MR308, which, in turn, is a civilian version of the HK 417 automatic rifle. Despite several differences, the HK G28 is 75% interchangeable with the HK 417. This rifle is designed to shoot at distances inaccessible to standard 5.56mm assault rifles.\nThe Schmidt & Bender PM II 3-12x50 riflescope was originally created for elite military forces for high-quality target acquisition and pinpoint accuracy. The scope is outfitted with an illuminate Tremor2 reticle that offers a variety of markings to calculate precise shots while taking distance and windage into account."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/g28/w_g28.mdl"

ITEM.price = 42000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_g28"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.76031, -205.7319, 2.50776),
	ang = Angle(0, 90, 0),
	fov = 16.446,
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
						["Model"] = "models/cotz/zona/g28/w_g28.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.288, -3.384, -2.098),
						["UniqueID"] = "2533891878",
						["Bone"] = "spine 2",
						["Name"] = "g28",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4075878232",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_g28@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4778569018",
	},
},
}
