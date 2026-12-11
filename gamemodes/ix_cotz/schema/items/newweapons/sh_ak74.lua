ITEM.name = "AK74"
ITEM.description= "A soviet-designed assault rifle chambered for 5.45x39mm."
ITEM.longdesc = "The AK-74 is the replacement for the AKM and the most notable difference between the two is the drop in caliber from 7.62x39mm to 5.45x39mm.\nThis means the recoil is less intense but the penetration of the bullet also suffers slightly.\nThe 5.45x39mm cartridge is popular with many stalkers since it takes care of mutant and armored humans alike."
ITEM.model = "models/cotz/gamma/world/w_ak74.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_ak74"
ITEM.weaponCategory = "primary"
ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 3.07




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.53307, -236.07176, 0.407),
	ang = Angle(0, 90, 0),
	fov = 9.869,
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
						["Model"] = "models/cotz/gamma/world/w_ak74.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.313, -5.219, -3.421),
						["UniqueID"] = "3513145473",
						["Bone"] = "spine 2",
						["Name"] = "ak74",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2791401495",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1063795117",
	},
},
}
