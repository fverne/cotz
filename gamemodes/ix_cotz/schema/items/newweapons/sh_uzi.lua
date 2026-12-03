ITEM.name = "IMI Uzi"
ITEM.description = "An automatic submachine gun chambered in 9x19mm."
ITEM.longdesc = "The Uzi feeds through the pistol grip. Its open-bolt action and telescoping bolt fit inside a short stamped receiver."
ITEM.model = "models/cotz/gamma/world/w_uzi.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_uzi"
ITEM.weaponCategory = "primary"
ITEM.width = 3
ITEM.price = 7500
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 3.5




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.24711, -263.72846, 0.84645),
	ang = Angle(0, 90, 0),
	fov = 5.435,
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
						["Model"] = "models/cotz/gamma/world/w_uzi.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.013, -5.827, -3.366),
						["UniqueID"] = "3085223456",
						["Bone"] = "spine 2",
						["Name"] = "uzi",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3236165302",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_uzi@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1508550412",
	},
},
}
