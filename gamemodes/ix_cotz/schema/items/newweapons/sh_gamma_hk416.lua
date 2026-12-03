ITEM.name = "HK416"
ITEM.description = "HK416, chambered for 5.56x45mm."
ITEM.longdesc = "Developed for United States special operations forces as a major product improvement of the M4, the HK416 uses the proprietary gas piston system found on the G36 and therefore does not introduce propellant gases and carbon fouling back into the weapon's interior, making it the most reliable of any M4/M16 type weapons. The rifle has been combat-proven and has rightfully gained worldwide attention of military and law enforcement."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_hk416.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.74
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_hk416"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.61496, -235.53652, 1.51317),
	ang = Angle(0, 90, 0),
	fov = 9.930,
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
						["Model"] = "models/cotz/gamma/world/w_hk416.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.261, -5.185, -2.844),
						["UniqueID"] = "4201522020",
						["Bone"] = "spine 2",
						["Name"] = "hk416",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2390944538",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_hk416@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1075919224",
	},
},
}
