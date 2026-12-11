ITEM.name = "Upgraded OTs-02 Kiparis"
ITEM.description = "Upgraded OTs-02 Kiparis, chambered for 9x18mm."
ITEM.longdesc = "Based on the Czechoslovak Skorpion vz.61, the OTs-02 is a blowback operated submachine gun used by the Russian Internal Affairs Ministry as a special purpose police weapon. Powered by free bolt recoil with shots fired from a closed bolt, the weapon's accuracy is surprisingly good, even under fully automatic fire. To further increase weapon stability, a folding stock is included that folds up on top of the receiver."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_kiparis_ots2_upgr_kit.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.9
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_kiparis_ots2_upgr_kit"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.26343, -204.21076, 1.04984),
	ang = Angle(0, 90, 0),
	fov = 8.387,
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
						["Model"] = "models/cotz/gamma/world/w_kiparis_ots2_upgr_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.984, -4.966, -3.79),
						["UniqueID"] = "3183808748",
						["Bone"] = "spine 2",
						["Name"] = "kiparis_ots2_upgr_kit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2846623890",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_kiparis_ots2_upgr_kit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1947876080",
	},
},
}
