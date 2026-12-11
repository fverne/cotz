ITEM.name = "SKS Tactical"
ITEM.description = "SKS Tactical, chambered for 7.62x39MM."
ITEM.longdesc = "A semi-automatic, gas-operated, self-loading carbine used primarily during the Cold War, the SKS still sees service today with second-line and reserve army units. As it lacked a fire select and was limited to 10 rounds, it was made obsolete by the AK-47. This model has been modified with a lighter trigger allowing for a significantly increased rate of fire."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/sks_tac/w_sks_tac.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.7
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_sks_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.57048, -205.20709, -1.0742),
	ang = Angle(0, 90, 0),
	fov = 10.918,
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
						["Model"] = "models/cotz/zona/sks_tac/w_sks_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.47, -3.917, -5.116),
						["UniqueID"] = "1120850373",
						["Bone"] = "spine 2",
						["Name"] = "sks_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4943661499",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sks_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4177263577",
	},
},
}
