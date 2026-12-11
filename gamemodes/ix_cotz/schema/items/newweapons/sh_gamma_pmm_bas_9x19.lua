ITEM.name = "Makarov PMM (9x19mm)"
ITEM.description = "Makarov PMM converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard Makarov PMM."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pmm_bas.mdl"

ITEM.price = 1100
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.82
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pmm_bas_9x19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.95369, -204.01911, 0.65903),
	ang = Angle(0, 90, 0),
	fov = 2.672,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_pmm_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.109, 5.35, 2.013),
						["UniqueID"] = "2940470028",
						["Bone"] = "pelvis",
						["Name"] = "pmm_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "51383578",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pmm_bas_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "608070983",
	},
},
}
