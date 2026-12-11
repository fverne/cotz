ITEM.name = "Bushmaster"
ITEM.description = "Bushmaster, chambered for 5.56x45MM."
ITEM.longdesc = "The Arbiter Bushmaster is a versatile pistol carbine that combines the compactness of a handgun with the precision and power of a rifle. Built on the AR-15 platform, this carbine is chambered in 5.56mm, offering formidable firepower in a lightweight package. Its standout feature is the integrated suppressor, providing stealthy operation without compromising on performance. The shotgun grip enhances control and maneuverability, making it ideal for close-quarters engagements. Whether for tactical operations or personal defense, the Arbiter Bushmaster excels as a reliable and adaptable firearm."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/arbiter_bushmaster/w_arbiter_bushmaster.mdl"

ITEM.price = 28500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 1.85
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_arbiter_bushmaster"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.62051, -204.84065, 1.21963),
	ang = Angle(0, 90, 0),
	fov = 10.935,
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
						["Model"] = "models/cotz/zona/arbiter_bushmaster/w_arbiter_bushmaster.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.276, -4.25, -2.934),
						["UniqueID"] = "3468191337",
						["Bone"] = "spine 2",
						["Name"] = "arbiter_bushmaster",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3133255191",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_arbiter_bushmaster@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1692628085",
	},
},
}
