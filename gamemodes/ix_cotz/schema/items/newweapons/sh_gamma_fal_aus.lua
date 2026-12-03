ITEM.name = "SA-58 AUS"
ITEM.description = "SA-58 AUS, chambered for 7.62x51mm."
ITEM.longdesc = "A assault-carbine variant of the paratrooper model FAL able to use any metric-measurement FAL magazines. Notable changes are the 21 inch barrel, Austrian foregrip and Nylon furniture. While civilians are limited to semi-automatic, military and law enforcement variants are equipped with a full-auto option."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/fal_aus.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_fal_aus"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.06437, -163.61686, 0.71759),
	ang = Angle(0, 90, 0),
	fov = 17.380,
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
						["Model"] = "models/cotz/gamma/world/fal_aus.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.814, -5.626, -2.843),
						["UniqueID"] = "3501986526",
						["Bone"] = "spine 2",
						["Name"] = "fal_aus",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3031759520",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fal_aus@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1796163778",
	},
},
}
