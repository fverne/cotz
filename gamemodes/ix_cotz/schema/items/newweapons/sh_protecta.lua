ITEM.name = "Armsel Protecta"
ITEM.description = "Armsel Protecta, chambered for 12 Gauge."
ITEM.longdesc = "The uniquely designed Armsel Protecta (also known as the Striker) is a rotating cylinder-fed 12-gauge shotgun developed for riot control and infantry combat and was intended to provide extreme firepower for militarized units. Antiquated now by the Russian Saiga-12 and the American AA-12, the Protecta was a revolutionary weapon at the time benefiting from a large magazine and a high effective rate of fire, though its bulkiness, considerable weight and long reload time are the trade-offs for these advantages."
ITEM.model = "models/cotz/gamma/world/w_protecta.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_protecta"
ITEM.weaponCategory = "primary"
ITEM.price = 28900
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 4.2




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.06231, -262.1963, 2.37093),
	ang = Angle(0, 90, 0),
	fov = 9.789,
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
						["Model"] = "models/cotz/gamma/world/w_protecta.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.707, -5.674, -1.639),
						["UniqueID"] = "3845060802",
						["Bone"] = "spine 2",
						["Name"] = "protecta",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2452211796",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_protecta@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "186685934",
	},
},
}
