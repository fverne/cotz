ITEM.name = "KS-23M Drozd \"Boar\""
ITEM.description = "KS-23M Drozd \"Boar\", chambered for 23x75mm."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled barrel when compared to the standard smoothbore barrels of conventional shotguns. The Drozd is a more compact version of the KS-23, featuring both a slimmed down 510mm barrel and pistol grip in pleace of the stand buttstock. The \"Boar\" features a threaded barrel for introduction of a suppressor and reflex sight for better target acquisition."
ITEM.category = "GAMMA Weapons (23x75mm)"

ITEM.model = "models/cotz/gamma/world/w_ks23_kaban_kab_up.mdl"

ITEM.price = 8000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.600
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_ks23_kaban_kab_up"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.77449, -216.94037, 0.09225),
	ang = Angle(0, 90, 0),
	fov = 8.248,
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
						["Model"] = "models/cotz/gamma/world/w_ks23_kaban_kab_up.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.577, -5.272, -4.237),
						["UniqueID"] = "2007833902",
						["Bone"] = "spine 2",
						["Name"] = "ks23_kaban_kab_up",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4492358992",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ks23_kaban_kab_up@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3252825906",
	},
},
}
