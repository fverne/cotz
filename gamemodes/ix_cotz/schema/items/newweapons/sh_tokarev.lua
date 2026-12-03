ITEM.name = "Tokarev TT-33"
ITEM.description= "An old semi-automatic handgun. Fires 7.62x25mm."
ITEM.longdesc = "The TT-33 is a Russian semi-automatic pistol.\nIt was developed in the early 1930s by Fedor Tokarev as a service pistol for the Soviet military to replace the Nagant M1895 revolver that had been in use since Tsarist times, though it ended up being used in conjunction with rather than replacing the M1895.\nIt served until 1952, when it was replaced by the Makarov pistol."
ITEM.model = "models/cotz/gamma/world/w_tt33.mdl"
ITEM.exRender = true
ITEM.class = "cw_tokarev"
ITEM.weaponCategory = "secondary"
ITEM.price = 800
ITEM.width = 2
ITEM.height = 1


ITEM.bulletweight = 0.010625
ITEM.unloadedweight = 0.854




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.99559, -204.49171, 0.57934),
	ang = Angle(0, 90, 0),
	fov = 2.735,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_tt33.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.105, 5.417, 2.093),
						["UniqueID"] = "3564289577",
						["Bone"] = "pelvis",
						["Name"] = "tt33",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2742390463",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_tokarev@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "981262085",
	},
},
}
