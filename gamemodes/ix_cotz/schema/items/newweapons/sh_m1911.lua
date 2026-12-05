ITEM.name = "M1911"
ITEM.description= "An American military surplus semi-automatic pistol chambered for .45 ACP."
ITEM.longdesc = "The M1911 first came into service in the American army in 1911 and has yet to be phased out of production, this pistol is a military surplus from the Vietnam war.\nIt's very reliable even in an area as extreme as the Zone, plus the heavy round has exceptional stopping power against unarmored targets."
ITEM.model = "models/cotz/gamma/world/w_colt1911_n.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_colt1911_n"
ITEM.weaponCategory = "secondary"
ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.020714286
ITEM.unloadedweight = 1.12




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.7183, -228.16251, 0.61048),
	ang = Angle(0, 90, 0),
	fov = 2.697,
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
						["Model"] = "models/cotz/gamma/world/w_colt1911_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.918, 6.194, 2.049),
						["UniqueID"] = "4841141464",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1147346086",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2587944644",
	},
},
}
