ITEM.name = "Remington 870"
ITEM.description = "Remington 870, chambered for 12 Gauge."
ITEM.longdesc = "The Remington Model 870 is a pump-action shotgun manufactured by Remington Arms Company, LLC.\nIt is widely used by the public for sport shooting, hunting, and self-defense. It is also commonly used by law enforcement and military organizations worldwide.\nOn April 13, 2009, the ten millionth Model 870 was produced; the 870 holds the record for best-selling shotgun in history."
ITEM.model = "models/cotz/gamma/world/w_remington870.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_remington870"
ITEM.weaponCategory = "primary"
ITEM.width = 5
ITEM.price = 10200
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.1




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(9.94526, -341.7111, -0.02596),
	ang = Angle(0, 90, 0),
	fov = 6.658,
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
						["Model"] = "models/cotz/gamma/world/w_remington870.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.743, -4.222, -3.689),
						["UniqueID"] = "1555708093",
						["Bone"] = "spine 2",
						["Name"] = "remington870",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "733808683",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_remington870@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2998163857",
	},
},
}
