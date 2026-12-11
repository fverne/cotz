ITEM.name = "MP-133"
ITEM.description = "MP-133, chambered for 12 Gauge."
ITEM.longdesc = "An evolution of the earlier IZh-81 pump action shotgun, the MP-133 was intended for civilian and security markets as a reliable and practical hunting and self-defence weapon."
ITEM.model = "models/cotz/gamma/world/w_mp133.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mp133"
ITEM.weaponCategory = "primary"
ITEM.price = 11500
ITEM.width = 4
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.27




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.6502, -203.13722, -0.56398),
	ang = Angle(0, 90, 0),
	fov = 11.367,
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
						["Model"] = "models/cotz/gamma/world/w_mp133.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.502, -5.252, -4.38),
						["UniqueID"] = "3286659599",
						["Bone"] = "spine 2",
						["Name"] = "mp133",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3034661529",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp133@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "770183971",
	},
},
}
