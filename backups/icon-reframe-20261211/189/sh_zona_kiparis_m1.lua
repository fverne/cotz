ITEM.name = "OTs-02 Kiparis \"Nonpro\""
ITEM.description = "OTs-02 Kiparis \"Nonpro\", chambered for 9x18MM."
ITEM.longdesc = "OTs-02 \"Kiparis\" (Cypress) is a sub-machine gun, developed in 1972 by order of the Ministry of Defence of the USSR by weapon designers from TsKIB COO of Tula. The layout is based on the Czechoslovak sub-machine gun Scorpion Vz.61 (1961 variant). The OTs-02 \"Kiparis\" automatic mechanism is powered by a free bolt recoil. Shots are fired from closed bolt, which increases the accuracy of fire. To increase stability of the weapon, a folding stock is used, which in the compact position is folded on top of the receiver. In the Zone, this weapon is not uncommon and usually used by bandits and loners who can't afford a better weapon.\nMechanic Polimer, as it turned out, considers himself a true fun of the old, but very affordable cartridge 9x18 in the southern regions of the Zone. The line of inexpensive submachine guns he developed is very popular among stalkers in all fuctions in Zone.\nThis model differs from the standard mainly in some simple attachments and slightly increased rate of fire."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/kiparis_m1/w_kiparis_m1.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.4
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_kiparis_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-7.95775, -205.2318, -1.46907),
	ang = Angle(0, 90, 0),
	fov = 8.006,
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
						["Model"] = "models/cotz/zona/kiparis_m1/w_kiparis_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-2.919, -4.101, -7.221),
						["UniqueID"] = "1529490007",
						["Bone"] = "spine 2",
						["Name"] = "kiparis_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5088666153",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_kiparis_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3782549579",
	},
},
}
