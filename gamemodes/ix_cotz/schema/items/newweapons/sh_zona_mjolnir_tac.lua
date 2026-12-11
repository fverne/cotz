ITEM.name = "MK 18 \"Stormbreaker\""
ITEM.description = "MK 18 \"Stormbreaker\", chambered for .338 Lapua."
ITEM.longdesc = "The MK 18 Stormbreaker rifle is a formidable weapon known for its exceptional performance and versatility. Engineered with precision and combat effectiveness in mind, this rifle combines cutting-edge technology with rugged durability. The MK 18 Stormbreaker boasts a compact and ergonomic design, allowing for ease of maneuverability in various environments. Its robust construction and advanced materials ensure reliability even in the harshest conditions. Equipped with a powerful and accurate barrel, this rifle delivers impressive firepower and effective range. It features customizable attachments, enabling the user to tailor the weapon to their specific needs and preferences. The MK 18 Stormbreaker rifle is a favored choice among tactical professionals and enthusiasts seeking a reliable and high-performance firearm for a range of mission profiles. Features an angled foregrip to help with recoil control and a LAM unit to help with close quarters combat."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/mjolnir_tac/w_mjolnir_tac.mdl"

ITEM.price = 65000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 8.2
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_zona_mjolnir_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.69761, -204.72513, 1.57532),
	ang = Angle(0, 90, 0),
	fov = 13.145,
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
						["Model"] = "models/cotz/zona/mjolnir_tac/w_mjolnir_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.296, -4.319, -2.239),
						["UniqueID"] = "2282855106",
						["Bone"] = "spine 2",
						["Name"] = "mjolnir_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3689444028",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mjolnir_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5129547998",
	},
},
}
