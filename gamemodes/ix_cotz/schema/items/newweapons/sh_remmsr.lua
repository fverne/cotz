ITEM.name = "DVL-10 M2 Urbana (.338 Lapua)"
ITEM.description = "A bolt-action precision rifle chambered for .338 Lapua Magnum."
ITEM.longdesc = "The Urbana's M2 chassis leaves the barrel clear of the fore-end. The detachable magazine loads from beneath the action."
ITEM.category = "GAMMA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/gamma/world/w_dvl10.mdl"

ITEM.price = 98000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 6.0
ITEM.bulletweight = 0.017

ITEM.class = "cw_remmsr"
ITEM.weaponCategory = "primary"
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.68789, -183.74581, 1.66193),
	ang = Angle(0, 90, 0),
	fov = 14.522,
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
							["Model"] = "models/cotz/gamma/world/w_dvl10.mdl",
							["ClassName"] = "model",
							["Position"] = Vector(14.278, -4.375, -2.152),
							["UniqueID"] = "4435337647",
							["Bone"] = "spine 2",
							["Name"] = "dvl10",
						},
					},
				},
				["self"] = {
					["AffectChildrenOnly"] = true,
					["ClassName"] = "event",
					["UniqueID"] = "1553152465",
					["Event"] = "weapon_class",
					["Invert"] = false,
					["Name"] = "weapon class find simple\"@@1\"",
					["Arguments"] = "cw_remmsr@@0",
				},
			},
		},
		["self"] = {
			["ClassName"] = "group",
			["UniqueID"] = "2989550515",
		},
	},
}
