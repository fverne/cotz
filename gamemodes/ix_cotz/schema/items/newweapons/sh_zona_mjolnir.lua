ITEM.name = "MK 18 \"Mjolnir\""
ITEM.description = "MK 18 \"Mjolnir\", chambered for .338 Lapua."
ITEM.longdesc = "The MK 18 Mjolnir rifle is a formidable weapon known for its exceptional performance and versatility. Engineered with precision and combat effectiveness in mind, this rifle combines cutting-edge technology with rugged durability. The MK 18 Mjolnir boasts a compact and ergonomic design, allowing for ease of maneuverability in various environments. Its robust construction and advanced materials ensure reliability even in the harshest conditions. Equipped with a powerful and accurate barrel, this rifle delivers impressive firepower and effective range. It features customizable attachments, enabling the user to tailor the weapon to their specific needs and preferences. The MK 18 Mjolnir rifle is a favored choice among tactical professionals and enthusiasts seeking a reliable and high-performance firearm for a range of mission profiles."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/mjolnir/w_mjolnir.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.8
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_zona_mjolnir"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.6972, -205.48762, 1.55952),
	ang = Angle(0, 90, 0),
	fov = 13.148,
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
						["Model"] = "models/cotz/zona/mjolnir/w_mjolnir.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.289, -3.557, -2.271),
						["UniqueID"] = "4740977879",
						["Bone"] = "spine 2",
						["Name"] = "mjolnir",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1851554985",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mjolnir@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2689255115",
	},
},
}
