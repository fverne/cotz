ITEM.name = "Glock 17 \"Bruder\""
ITEM.description = "Glock 17 \"Bruder\", chambered for 9x19mm."
ITEM.longdesc = "A classic polymer-framed, short recoil-operated pistol trusted by law enforcement officers and military personnel around the globe because of its unsurpassed reliability, optimal magazine capacity and low weight. The Glock 17 is easy to operate and maintain and is a versatile weapon that can be used for self-defense, target shooting, or combat situations. The \"Bruder\" has been equipped with an integrated base for sight installation, a tactical rubber grip and a threaded barrel among various intermal modifications."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_glock17_m1.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.700
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_glock17_m1"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.61163, -203.74102, 0.83113),
	ang = Angle(0, 90, 0),
	fov = 2.908,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_glock17_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.804, 5.238, 2.678),
						["UniqueID"] = "2945058680",
						["Bone"] = "pelvis",
						["Name"] = "glock17_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3681488646",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_glock17_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4384413028",
	},
},
}
