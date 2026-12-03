ITEM.name = "SIG P226R Custom [Kit #2]"
ITEM.description = "SIG P226R Custom [Kit #2], chambered for 9x19mm."
ITEM.longdesc = "The P226 set the standard by which all other combat handguns are measured. Serving alongside the U.S. Navy SEALs for decades and seeing action around the globe, its accuracy and reliability have earned its reputation as the premiere combat pistol. The custom features a threaded barrel, ergonomic grip plates and optical sight with mounting plate."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_sig226_226sig_kit.mdl"

ITEM.price = 6900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.860
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_sig226_226sig_kit"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.62871, -296.86226, 1.42417),
	ang = Angle(0, 90, 0),
	fov = 2.261,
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
						["Model"] = "models/cotz/gamma/world/w_sig226_226sig_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.703, 6, 1.624),
						["UniqueID"] = "2218889485",
						["Bone"] = "pelvis",
						["Name"] = "sig226_226sig_kit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3761801587",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sig226_226sig_kit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5076073233",
	},
},
}
