ITEM.name = "SKS Tactical"
ITEM.description = "SKS Tactical, chambered for 7.62x39mm."
ITEM.longdesc = "A semi-automatic, gas-operated, self-loading carbine used primarily during the Cold War, the SKS still sees service today with second-line and reserve army units. As it lacked a fire select and was limited to 10 rounds, it was made obsolete by the AK-47. This model has been modified with a lighter trigger allowing for a significantly increased rate of fire."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_sks_tac.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.700
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_sks_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.80666, -239.73324, 0.52539),
	ang = Angle(0, 90, 0),
	fov = 10.859,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_sks_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.537, -5.268, -3.361),
						["UniqueID"] = "3454200666",
						["Bone"] = "spine 2",
						["Name"] = "sks_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3121488676",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sks_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1672995142",
	},
},
}
