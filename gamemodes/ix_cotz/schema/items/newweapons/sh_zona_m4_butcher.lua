ITEM.name = "М4 Butcher"
ITEM.description = "М4 Butcher, chambered for 5.56x45MM."
ITEM.longdesc = "Modernized model Colt M4A1 Commando (CQBR) is an assault rifle, designed in the USA on the basis of AR-15 platform for 5.56x45 NATO cartridge. It was developed primarily for use by vehicle operators and fireteams, who required a more compact and lighter weapon than a standard full-length rifle, but using the same ordnance. However, US SOCOM (United States Special Operations Command) was soon to adopt the M4A1 for all subordinate units, followed by general introduction of M4A1 into service in the US Army and Marine Corps."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m4_butcher/w_m4_butcher.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.95
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m4_butcher"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.15004, -205.07595, 1.04009),
	ang = Angle(0, 90, 0),
	fov = 9.414,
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
						["Model"] = "models/cotz/zona/m4_butcher/w_m4_butcher.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.857, -4.09, -3.72),
						["UniqueID"] = "4266381708",
						["Bone"] = "spine 2",
						["Name"] = "m4_butcher",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1780828658",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m4_butcher@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3028220816",
	},
},
}
