ITEM.name = "Kiparis (9x19mm)"
ITEM.description = "A compact submachine gun converted to fire 9x19mm ammunition."
ITEM.longdesc = "Based on the Czechoslovak Skorpion vz.61, the OTs-02 is a blowback operated submachine gun used by the Russian Internal Affairs Ministry as a special purpose police weapon. This example has been converted from 9x18mm to 9x19mm. A folding stock folds up on top of the receiver."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_kiparis.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.71
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_kiparis_9x19"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = true
ITEM.validAttachments = {"md_tundra9mm"}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.82625, -204.09564, 0.05114),
	ang = Angle(0, 90, 0),
	fov = 7.8,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_kiparis.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.787, -4.879, -4.293),
						["UniqueID"] = "4096371209",
						["Bone"] = "spine 2",
						["Name"] = "kiparis",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2421187191",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_kiparis_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1047961621",
	},
},
}
