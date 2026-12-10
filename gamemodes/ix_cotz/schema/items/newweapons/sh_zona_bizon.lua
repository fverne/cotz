ITEM.name = "PP-19 Bizon"
ITEM.description = "PP-19 Bizon, chambered for 9x18MM."
ITEM.longdesc = "This submachine gun has been developed in Izhevsk at the famous IZHMASH state arms factory during the early 1990s, first appearing to the public in 1993. Influenced by the Calico submachine guns, Bizon (Bison) SMG combined high capacity helical magazine with more conventional appearance and layout. The Bizon is built on shortened AKS-74 receivers, made from stamped steel. It featured a simple blowback action, hammer fired from closed bolt. The Bizon is capable of semi-automatic and automatic fire, with typical AK-type safety - selector lever on the right side of the receiver. Sights are similar to ones found on the AKS-74U, with hooded front post and flip up rear."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/bizon/w_bizon.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.3
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_bizon"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.20562, -204.7205, 0.90065),
	ang = Angle(0, 90, 0),
	fov = 9.151,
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
						["Model"] = "models/cotz/zona/bizon/w_bizon.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.913, -4.408, -3.515),
						["UniqueID"] = "3128357009",
						["Bone"] = "spine 2",
						["Name"] = "bizon",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3464636655",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_bizon@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4297317005",
	},
},
}
