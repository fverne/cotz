ITEM.name = "Colt M1911 \"Classic\""
ITEM.description = "Colt M1911 \"Classic\", chambered for .45 ACP."
ITEM.longdesc = "This is the original Colt 1911, made by John Moses Browning in 1910 and patented the next year, hence the 1911 designation. Coming to service in 1913, this is considered to be the very first self-loading handgun that is vastly successful, being able to use the .45 ACP and shoot at least 1000 rounds flawlessly. You can tell it's a classic 1911 and not an 1911A1 by the fact it has a smaller ejection port, longer trigger and especially the diamond-shaped grip, also its only magazine of 7, keep it with you. Thanks to the black market going on in The Zone, this true classic has been acquired, though it might have been modified a bit, good luck figuring that out. If you want accuracy using a strong caliber without too much recoil, this might be for you, but it's best used as a backup gun if anything, since it has no way to have a suppressor."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/colt1911/w_colt1911.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.075
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_colt1911"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.6886, -204.82964, -0.77838),
	ang = Angle(0, 90, 0),
	fov = 3.993,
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
						["Model"] = "models/cotz/zona/colt1911/w_colt1911.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.572, 4.442, 3.47),
						["UniqueID"] = "3929688312",
						["Bone"] = "pelvis",
						["Name"] = "colt1911",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2118045830",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_colt1911@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1348801252",
	},
},
}
