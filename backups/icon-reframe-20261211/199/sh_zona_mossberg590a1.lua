ITEM.name = "590A1"
ITEM.description = "590A1, chambered for 12 Gauge."
ITEM.longdesc = "The Mossberg 590A1 shotgun is a rugged and reliable pump-action shotgun renowned for its military-grade durability and versatility. Featuring a 20-inch barrel, it is chambered to fire 12-gauge ammunition, making it suitable for various purposes such as home defense, law enforcement, and military applications. The 590A1 is known for its robust construction, including a heavy-walled barrel, metal trigger guard, and a durable synthetic stock, ensuring its performance in even the harshest conditions. Its capacity can vary, with models typically holding 6 to 9 rounds in the magazine tube, plus one in the chamber. With its reputation for reliability and durability, the Mossberg 590A1 is a popular choice among shooters who demand a dependable shotgun for tactical and defensive purposes."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/mossberg590a1/w_mossberg590a1.mdl"

ITEM.price = 10200
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_mossberg590a1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(32.1809, -206.77504, -3.31287),
	ang = Angle(0, 90, 0),
	fov = 11.775,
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
						["Model"] = "models/cotz/zona/mossberg590a1/w_mossberg590a1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(37.158, -2.073, -4.662),
						["UniqueID"] = "2548602785",
						["Bone"] = "spine 2",
						["Name"] = "mossberg590a1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3960569823",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mossberg590a1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4860396989",
	},
},
}
