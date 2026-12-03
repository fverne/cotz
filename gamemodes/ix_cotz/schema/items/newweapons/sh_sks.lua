ITEM.name = "SKS"
ITEM.description= "An old Russian semi-automatic rifle chambered for 7.62x39mm."
ITEM.longdesc = "The SKS is a Soviet semi-automatic carbine chambered for the 7.62x39mm round, designed in 1943 by Sergei Gavrilovich Simonov.\nIn the early 1950s, the Soviets took the SKS carbine out of front-line service and replaced it with the AK-47; however, the SKS remained in second-line service for decades.\nThe SKS is currently popular on the civilian surplus market as a hunting and marksmanship semi-automatic rifle in many countries, including the Zone."
ITEM.model = "models/cotz/gamma/world/w_sks_b.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_sks_b"
ITEM.limitStoredAmmo = true
ITEM.weaponCategory = "primary"
ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1

ITEM.bulletweight = 0.016
ITEM.unloadedweight = 3.85




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(9.33425, -153.63973, 0.8742),
	ang = Angle(0, 90, 0),
	fov = 16.356,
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
						["Model"] = "models/cotz/gamma/world/w_sks_b.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.073, -5.055, -2.824),
						["UniqueID"] = "3249546716",
						["Bone"] = "spine 2",
						["Name"] = "sks_b",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3065451850",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sks_b@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "800998640",
	},
},
}
