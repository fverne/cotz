ITEM.name = "Serdyukov SR-1MP Gyurza 9x21 pistol"
ITEM.description = "Serdyukov SR-1MP Gyurza 9x21 pistol, chambered for 9x21mm."
ITEM.longdesc = "A semi-automatic pistol designed as an analogue of the famous Italian Beretta for the Russian military. However, the constructors decided to make their upcoming creation more powerful and effective in close combat. The result surpassed their greatest expectations, as the newly arrived SR-1 Gyurza was immediately adopted by the Federal Protective Services."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr1m.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.895
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr1m"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.94718, -212.89682, 0.52072),
	ang = Angle(0, 90, 0),
	fov = 2.470,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_sr1m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.901, 5.493, 2.385),
						["UniqueID"] = "2693118815",
						["Bone"] = "pelvis",
						["Name"] = "sr1m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3295433505",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr1m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4737110339",
	},
},
}
