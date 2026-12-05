ITEM.name = "Fort-17"
ITEM.description = "A polymer-frame Ukrainian pistol chambered in 9x18mm."
ITEM.longdesc = "The Fort-17 carries over the Fort-12's layout in a lighter frame. The backstrap can be removed to adjust the grip."
ITEM.model = "models/cotz/gamma/world/w_fort.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_fort17"
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 1500
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 0.830




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.02749, -257.33262, 0.4395),
	ang = Angle(0, 90, 0),
	fov = 2.192,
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
						["Model"] = "models/cotz/gamma/world/w_fort.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.064, 5.657, 2.541),
						["UniqueID"] = "4817558045",
						["Bone"] = "pelvis",
						["Name"] = "fort17",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1263202915",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fort17@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2507747329",
	},
},
}
