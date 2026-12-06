ITEM.name = "M4A1"
ITEM.description = "A selective-fire carbine chambered for 5.56x45mm."
ITEM.longdesc = "A short carbine with a collapsing stock and a flat-topped receiver for mounted sights. Its compact length suits tight rooms and doorways."
ITEM.model = "models/cotz/gamma/world/w_lr300.mdl"
ITEM.class = "cw_cotz_gamma_m4a1_siber"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 23100
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 3.1




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.10944, -220.9425, 1.45898),
	ang = Angle(0, 90, 0),
	fov = 9.976,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_lr300.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.755, -4.849, -2.85),
						["UniqueID"] = "1514513065",
						["Bone"] = "spine 2",
						["Name"] = "lr300",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5069630167",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m4a1_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3768236213",
	},
},
}
