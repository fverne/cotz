ITEM.name = "MP5SD6 (9x18mm)"
ITEM.description = "MP5SD6 converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard MP5SD6."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_mp5sd.mdl"

ITEM.price = 15000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_mp5sd_9x18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.55241, -273.88917, 2.3425),
	ang = Angle(0, 90, 0),
	fov = 7.280,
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
						["Model"] = "models/cotz/gamma/world/w_mp5sd.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.203, -5.637, -1.78),
						["UniqueID"] = "1634663770",
						["Bone"] = "spine 2",
						["Name"] = "mp5sd",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "100293154",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5sd_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "873853472",
	},
},
}
