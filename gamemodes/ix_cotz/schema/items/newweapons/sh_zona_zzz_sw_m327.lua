ITEM.name = "Smith & Wesson 327 MPR8"
ITEM.description = "Smith & Wesson 327 MPR8, chambered for .357 Magnum."
ITEM.longdesc = "The Smith & Wesson Model 327 is an 8 shot, scandium alloy framed revolver chambered in .357 Magnum. Its development began 2003, when the Smith and Wesson Performace Center produced a variant of the SW Model 627 that featured a scandium alloy frame and titanium cylinder and barrel shroud which they marketed as the Model 327SC. Three years later, the Performace Centre introduced the MPR8, with a 5 inch barrel, steel cylinder and barrel shrouds and rails for attachments. Additionally, it features a gas-seal system, in which the cylinder moves forward when the gun is cocked, to close the gap between the cylinder and the barrel, providing a boost to the muzzle velocity of the bullet and allowing the weapon to be suppressed. Originally marketed towards police and gendarmerie special forces, ironically it has ended up in The Zone at the hands of Freedom, being used by some of its most veteran members."
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/zzz_sw_m327/w_zzz_sw_m327.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.018
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_zzz_sw_m327"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.75916, -207.26, -9.69489),
	ang = Angle(0, 90, 0),
	fov = 3.804,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/zzz_sw_m327/w_zzz_sw_m327.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(0.042, 3.923, 10.354),
						["UniqueID"] = "4154932765",
						["Bone"] = "pelvis",
						["Name"] = "zzz_sw_m327",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2345784931",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_zzz_sw_m327@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1106512897",
	},
},
}
