ITEM.name = "AK-12"
ITEM.description= "A Russian assault rifle. Fires 5.45x39mm."
ITEM.longdesc = "The AK-12, also known as the AK-200, is the newest member of the AK family.\nWhile the Russian army had no interest in purchasing any of these because of their massive supply of AK-74's, the AK-12 is still a highly modular and effective weapon platform.\nThis rifle is rare to find, but easy to keep in good condition and easy to find ammunition for."
ITEM.model = "models/cotz/gamma/world/w_ak12_m1.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_ak12_m1"
ITEM.weaponCategory = "primary"
ITEM.price = 29600
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 3.3





function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.82993, -121.99974, 0.94636),
	ang = Angle(0, 90, 0),
	fov = 19.735,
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
						["Model"] = "models/cotz/gamma/world/w_ak12_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.519, -4.451, -3.092),
						["UniqueID"] = "4034952175",
						["Bone"] = "spine 2",
						["Name"] = "ak12_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2273790841",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak12_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "512629443",
	},
},
}
