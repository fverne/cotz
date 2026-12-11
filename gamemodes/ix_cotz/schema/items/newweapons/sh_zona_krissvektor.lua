ITEM.name = "KRISS Vector Custom"
ITEM.description = "KRISS Vector Custom, chambered for .45 ACP."
ITEM.longdesc = "KRISS Vector is a family of modern submachine guns developed by the American company KRISS USA. They use an unconventional delayed blowback system combined with in-line design to reduce felt recoil and muzzle climb of the weapon. The Vector shoots with incredibly high cyclic rate of 1200 rounds per minute, but the recoil reducing mechanism makes it easy to control. In The Zone it is used by mercenary groups and loners who need a compact and light weapon for use as PDW, but due to it's extremely high rate of fire it is also used as weapon for mutant hunting - even short burst can send lots of bullets down range, increasing the chance of critical hits. This model includes a vertical grip and LAM Module, making it better in CQB."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/krissvektor/w_krissvektor.mdl"

ITEM.price = 14700
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_krissvektor"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(15.10694, -208.8668, -9.18506),
	ang = Angle(0, 90, 0),
	fov = 8.586,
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
						["Model"] = "models/cotz/zona/krissvektor/w_krissvektor.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.816, -0.319, -12.422),
						["UniqueID"] = "4556464664",
						["Bone"] = "spine 2",
						["Name"] = "krissvektor",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2069555814",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_krissvektor@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2773039108",
	},
},
}
