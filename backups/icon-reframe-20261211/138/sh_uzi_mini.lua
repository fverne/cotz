ITEM.name = "IMI Mini Uzi"
ITEM.description = "IMI Mini Uzi, chambered for 9x19mm."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.model = "models/cotz/gamma/world/w_uzi_mini.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_uzi_mini"
ITEM.weaponCategory = "primary"
ITEM.price = 9600
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 2.7




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.15798, -166.86782, 0.62841),
	ang = Angle(0, 90, 0),
	fov = 7.226,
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
						["Model"] = "models/cotz/gamma/world/w_uzi_mini.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.934, -5.013, -3.602),
						["UniqueID"] = "3460481716",
						["Bone"] = "spine 2",
						["Name"] = "uzi_mini",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3108368930",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_uzi_mini@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "541893528",
	},
},
}
