ITEM.name = "MP-153"
ITEM.description = "MP-153, chambered for 12 Gauge."
ITEM.longdesc = "The MP-153 self-loading shotgun was the first semi-automatic shotgun designed and manufactured by Izhevsk Mechanical Plant. It was developed along with the pump action MP-133 shotgun and shares many parts and assemblies with it. The MP-153 is one of the most popular semi-automatic shotguns of Russian origin, and is widely used to hunt various games in Russia. It is also sold for export, it is known as Remington \"Spartan\" SPR-453 autoloader in US. MP-153 shotguns are known for solid but somewhat heavy construction and reliability."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/mp153_bas/w_mp153_bas.mdl"

ITEM.price = 23500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_mp153_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(19.19873, -207.13806, -5.50183),
	ang = Angle(0, 90, 0),
	fov = 10.929,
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
						["Model"] = "models/cotz/zona/mp153_bas/w_mp153_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(24.495, -1.922, -8.275),
						["UniqueID"] = "2555265001",
						["Bone"] = "spine 2",
						["Name"] = "mp153_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3961706391",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp153_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4873850357",
	},
},
}
