ITEM.name = "AK74U - Rattler"
ITEM.description = "AK74U - Rattler, chambered for 7.62x39MM."
ITEM.longdesc = "The 'Rattler' is a modified AK-74U rifle, featuring a distinctive 80-round drum magazine that gives it a fearsome appearance and unmatched firepower. Customized for rapid, close-quarters combat, the Rattler boasts a shortened barrel and an ergonomic design, making it highly maneuverable in tight spaces. Its black matte finish and rugged construction exude durability and reliability, ideal for intense urban operations. The Rattler's reputation for relentless performance and its iconic design have made it a favorite among soldiers and mercenaries alike."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/ak_drummag/w_ak_drummag.mdl"

ITEM.price = 37000
ITEM.width = 5
ITEM.height = 3
ITEM.unloadedweight = 4.5
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_ak_drummag"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.14383, -204.86301, 0.81746),
	ang = Angle(0, 90, 0),
	fov = 9.687,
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
						["Model"] = "models/cotz/zona/ak_drummag/w_ak_drummag.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.841, -4.229, -3.277),
						["UniqueID"] = "2334039062",
						["Bone"] = "spine 2",
						["Name"] = "ak_drummag",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3746788456",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak_drummag@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5124501002",
	},
},
}
