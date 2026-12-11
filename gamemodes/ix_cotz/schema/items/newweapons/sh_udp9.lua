ITEM.name = "UDP-9 Carbine"
ITEM.description = "UDP-9 Carbine, chambered for 9x19mm."
ITEM.longdesc = "A straight-pull charging handle and an AR-style lower turn this carbine into a pistol-calibre rifle."
ITEM.model = "models/cotz/gamma/world/w_udp9.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_udp9"
ITEM.weaponCategory = "primary"
ITEM.price = 18000
ITEM.width = 3
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 2.9




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.29936, -220.26584, 0.43917),
	ang = Angle(0, 90, 0),
	fov = 5.925,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_udp9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.149, -5.405, -3.621),
						["UniqueID"] = "1069903059",
						["Bone"] = "spine 2",
						["Name"] = "udp9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1220697157",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_udp9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3519745535",
	},
},
}
