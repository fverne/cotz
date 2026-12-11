ITEM.name = "Karabiner 98 Forest Hunter"
ITEM.description = "Karabiner 98 Forest Hunter, chambered for 7.92x33MM."
ITEM.longdesc = "Modified version of the German WWII sniper rifle Mauser Karabiner 98k - another work of the Forester, known for his love for the restoration and modernization of old captured weapons of the WWII era. The original wooden stock has been slightly lightened; a handguard is installed on its front part, allowing the installation of an additional night sight. The rifle is equipped with an excellent sniper scope manufactured by March, Japan. According to the Forester, this rifle is more suitable for hunting intruders in the Red Forest than mutants."
ITEM.category = "ZONA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/zona/kar98_retrotac/w_kar98_retrotac.mdl"

ITEM.price = 19000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_kar98_retrotac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.28465, -205.24392, 0.98742),
	ang = Angle(0, 90, 0),
	fov = 15.455,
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
						["Model"] = "models/cotz/zona/kar98_retrotac/w_kar98_retrotac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.938, -3.804, -2.77),
						["UniqueID"] = "2237876218",
						["Bone"] = "spine 2",
						["Name"] = "kar98_retrotac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3784167300",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_kar98_retrotac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5087172070",
	},
},
}
