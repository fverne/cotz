ITEM.name = "KS-23 Boar"
ITEM.description = "KS-23 Boar, chambered for 23x75MM."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled barrel when compared to the standard smoothbore barrels of conventional shotguns. The Drozd is a more compact version of the KS-23, featuring both a slimmed down 510mm barrel and pistol grip in pleace of the stand buttstock. The \"Boar\" features a threaded barrel for introduction of a suppressor and reflex sight for better target acquisition."
ITEM.category = "ZONA Weapons (23x75mm)"

ITEM.model = "models/cotz/zona/ks23_kaban_kab_up/w_ks23_kaban_kab_up.mdl"

ITEM.price = 8000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ks23_kaban_kab_up"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.8499, -207.49278, -4.04061),
	ang = Angle(0, 90, 0),
	fov = 13.110,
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
						["Model"] = "models/cotz/zona/ks23_kaban_kab_up/w_ks23_kaban_kab_up.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.063, -1.712, -8.302),
						["UniqueID"] = "4143018023",
						["Bone"] = "spine 2",
						["Name"] = "ks23_kaban_kab_up",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2466818137",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ks23_kaban_kab_up@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1017010747",
	},
},
}
