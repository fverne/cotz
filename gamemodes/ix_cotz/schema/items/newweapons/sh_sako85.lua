ITEM.name = "Karabiner 98k"
ITEM.description = "A bolt-action rifle chambered for 7.92x33mm."
ITEM.longdesc = "One of the final developments in the long line of Mauser military rifles and the standard service rifle of the German Wehrmacht, the Kar98 was selected by Nazi Germany for its exceptional accuracy and effectiveness in long distance situations. In skilled hands with a ZF39 telescopic sight, these rifles had an effective range of up to 1000 meters. This model has been fitted with a sniper scope by MARCH, Japan."
	.. " along the stock suggests long waits outdoors with the sights kept on a distant clearing.\n"
	.. "\n"
	.. "Ammo: 7.62x51mm\n"
	.. "Magazine Capacity: 5"
ITEM.model = "models/cotz/gamma/world/w_k98.mdl"
ITEM.class = "cw_cotz_gamma_k98"
ITEM.previousAmmo = "7.62x51MM"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 26700
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 2.4




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(15.33978, -261.83729, 0.47785),
	ang = Angle(0, 90, 0),
	fov = 12.977,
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
						["Model"] = "models/cotz/gamma/world/w_k98.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.033, -5.038, -2.691),
						["UniqueID"] = "4732707987",
						["Bone"] = "spine 2",
						["Name"] = "k98",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1843571949",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_k98@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2680452751",
	},
},
}
