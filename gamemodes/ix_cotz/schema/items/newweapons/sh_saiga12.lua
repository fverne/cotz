ITEM.name = "Saiga-12"
ITEM.description = "A semi-automatic Saiga-12 with a six-round magazine."
ITEM.longdesc = "A 12-gauge combat shotgun recognizable by its Kalashnikov design, intended for engaging targets at short range or in confined spaces. Known for its effectiveness and lethality, it has replaced the Armsel Protecta for Russian riot control and infantry combat."
ITEM.model = "models/cotz/gamma/world/w_vepr.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_vepr"
ITEM.limitStoredAmmo = true
ITEM.weaponCategory = "primary"
ITEM.price = 23500
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.81




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(8.00549, -287.31916, 0.96569),
	ang = Angle(0, 90, 0),
	fov = 9.538,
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
						["Model"] = "models/cotz/gamma/world/w_vepr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.688, -4.872, -3.02),
						["UniqueID"] = "4041433949",
						["Bone"] = "spine 2",
						["Name"] = "vepr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2279887819",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vepr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "518849137",
	},
},
}
