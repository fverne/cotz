ITEM.name = "Beretta M9A3"
ITEM.description = "Beretta M9A3, chambered for 9x19mm."
ITEM.longdesc = "The Beretta is perhaps best known as the standard pistol of the US Military that replaced the legendary M1911. Known for being accurate, durable and reliable, it's been adopted by several countries and has been setting the standards for military, police and tactical pistols for over a quarter century."
ITEM.model = "models/cotz/gamma/world/w_beretta.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_beretta"
ITEM.weaponCategory = "secondary"
ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 0.950




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(3.03278, -262.59216, 0.81143),
	ang = Angle(0, 90, 0),
	fov = 2.599,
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
						["Model"] = "models/cotz/gamma/world/w_beretta.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.363, 6.425, 1.745),
						["UniqueID"] = "2547358143",
						["Bone"] = "pelvis",
						["Name"] = "beretta",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3771902249",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2044459155",
	},
},
}
