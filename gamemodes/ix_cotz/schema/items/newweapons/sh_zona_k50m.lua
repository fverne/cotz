ITEM.name = "K-50M"
ITEM.description = "K-50M, chambered for 7.62x25MM."
ITEM.longdesc = "The K-50M is a Vietnamese-made submachine gun, produced between 1958 and 1964, based on the Type 50s supplied by China during the Vietnam War. The K-50M differs from the Type 50 in its cooling sleeve being truncated to 76mm, the front sight being based on the Type 56's, the addition of a pistol grip (From the AK) and a collapsible wire stock (From the MAT-49). All these changes make the gun weight lower, at 3.4kg, also making it have slightly worse recoil, but better handling and better accuracy due to the stock and ergonomics. This weapon uses a 35-round stick magazine of 7.62x25mm Tokarev."
ITEM.category = "ZONA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/zona/k50m/w_k50m.mdl"

ITEM.price = 6200
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.01063

ITEM.class = "cw_cotz_zona_k50m"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(17.35566, -209.0934, -0.03784),
	ang = Angle(0, 90, 0),
	fov = 9.577,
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
						["Model"] = "models/cotz/zona/k50m/w_k50m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(22.038, 0.116, -3.09),
						["UniqueID"] = "1086865548",
						["Bone"] = "spine 2",
						["Name"] = "k50m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4910536946",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_k50m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4212329104",
	},
},
}
