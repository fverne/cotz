ITEM.name = "Kiparis"
ITEM.description = "A compact submachine gun chambered for 9x18mm."
ITEM.longdesc = "Based on the Czechoslovak Skorpion vz.61, the OTs-02 is a blowback operated submachine gun used by the Russian Internal Affairs Ministry as a special purpose police weapon. Powered by free bolt recoil with shots fired from a closed bolt, the weapon's accuracy is surprisingly good, even under fully automatic fire. To further increase weapon stability, a folding stock is included that folds up on top of the receiver."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_kiparis.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.6
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_kiparis"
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_kiparis.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.793, -4.855, -4.805),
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
				["Arguments"] = "cw_cotz_gamma_kiparis@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1047961621",
	},
},
}
