ITEM.name = "Saiga-12"
ITEM.description = "A semi-automatic Saiga-12 with a six-round magazine."
ITEM.longdesc = "A 12-gauge combat shotgun recognizable by its Kalashnikov design, intended for engaging targets at short range or in confined spaces. Known for its effectiveness and lethality, it has replaced the Armsel Protecta for Russian riot control and infantry combat."
ITEM.model = "models/cotz/gamma/world/w_saiga12s.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_saiga12s_m1"
ITEM.weaponCategory = "primary"
ITEM.price = 20600
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.76017, -204.35277, -1.44526),
	ang = Angle(0, 90, 0),
	fov = 10.879,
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
						["Model"] = "models/cotz/gamma/world/w_saiga12s.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.795, -4.985, -5.382),
						["UniqueID"] = "4041433949",
						["Bone"] = "spine 2",
						["Name"] = "saiga12s_m1",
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
				["Arguments"] = "cw_cotz_gamma_saiga12s_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "518849137",
	},
},
}
