ITEM.name = "DVL-10 M1 Saboteur"
ITEM.description = "DVL-10 M1 Saboteur, chambered for .338 Lapua."
ITEM.longdesc = "A modular, lightweight and compact rifle developed for special service and combat missions where exceptional accuracy and range are needed. The Urbana comes equipped with a special carbon fiber tube barrel and proprietary titanium suppressor to provide increased strength and survivability of the weapons system, as well as reduced muzzle flash and sound propagation."
ITEM.category = "GAMMA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/gamma/world/w_dvl10_m1.mdl"

ITEM.price = 38500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 5.7
ITEM.bulletweight = 0.017

ITEM.class = "cw_cotz_gamma_dvl10_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.67273, -191.79066, 1.79679),
	ang = Angle(0, 90, 0),
	fov = 12.137,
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
						["Model"] = "models/cotz/gamma/world/w_dvl10_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.267, -4.447, -2.35),
						["UniqueID"] = "5257761997",
						["Bone"] = "spine 2",
						["Name"] = "dvl10_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1301150899",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_dvl10_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2201503441",
	},
},
}
