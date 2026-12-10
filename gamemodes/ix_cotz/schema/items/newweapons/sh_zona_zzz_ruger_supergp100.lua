ITEM.name = "Ruger Super GP100"
ITEM.description = "Ruger Super GP100, chambered for .357 Magnum."
ITEM.longdesc = "The Ruger GP100 has been the mainstay of the companyвЂ™s large-frame .357 Magnum line since it was introduced in 1985. It quickly became popular as a durable and serviceable double-action revolver at an attractive price. When revolvers saw a bit of a resurgence in popularity at the beginning of the 21st century, Ruger made the decision to update this modern classic with the Super GP100. Although presented as an evolution of its predecessor, is significantly different in both function and appearance, being a hybrid of the frame of the Redhawk with the dual-spring lockwork from the GP100. This makes it a big gun, with a striking presence accentuated by the vents cut into the barrel sleeve that look like go-fast stripes on a car. It is pretty accurate at short to medium ranges thanks to its 5.5 inch barrel and its 8-shots .357 Magnum capability gives it a non-negligible firepower. Other key features of this revolver include a high-strength stainless steel cylinder with a matte PVD finish, a Hogue hardwood grip, fibre optic front and adjustable rear sights, and a half-lug 5.50\" sleeve and shroud barrel contoured for fast manual ejection. Built with shooting competition in mind, it is not as reliable as other more combat oriented handguns, but it is comparatively more affordable and still a lethal weapon in the hands of the stalker who decides to use it."
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/zzz_ruger_supergp100/w_zzz_ruger_supergp100.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.33
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_zzz_ruger_supergp100"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.82702, -207.38663, -9.35269),
	ang = Angle(0, 90, 0),
	fov = 3.568,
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
						["Model"] = "models/cotz/zona/zzz_ruger_supergp100/w_zzz_ruger_supergp100.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-0.127, 2.809, 10.414),
						["UniqueID"] = "1497056203",
						["Bone"] = "pelvis",
						["Name"] = "zzz_ruger_supergp100",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5053467573",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_zzz_ruger_supergp100@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3817871831",
	},
},
}
