ITEM.name = "Korth NXS .357"
ITEM.description = "Korth NXS .357, chambered for .357 Magnum."
ITEM.longdesc = "The NXS is an high end, 8 shots capacity revolver manufactured by the renowned German company Korth, and it is chambered in .357 magnum. This weapon is built on a large frame (the same platform used for the companyвЂ™s .44 Remington Magnum revolvers) and its modern looks feature a ventilated barrel shroud for faster cooling and remarkable aesthetics. The hammer-forged precision barrel is housed with integrated Picatinny rails on top and bottom, for the option of a variety of accessories, making it very versatile. The cylinder includes a cut to accommodate moon clips for high reloading speeds. Finally, the NXS is finished in DLC, which makes this revolver as durable as it is beautifulвЂ¦ and deadly."
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/zzz_korth_nxs/w_zzz_korth_nxs.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.437
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_zzz_korth_nxs"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.68938, -207.20029, -9.69559),
	ang = Angle(0, 90, 0),
	fov = 3.939,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/zzz_korth_nxs/w_zzz_korth_nxs.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-0.174, 2.153, 11.095),
						["UniqueID"] = "3753801775",
						["Bone"] = "pelvis",
						["Name"] = "zzz_korth_nxs",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2209587281",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_zzz_korth_nxs@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1511088691",
	},
},
}
