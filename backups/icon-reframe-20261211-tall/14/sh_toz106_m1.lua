ITEM.name = "TOZ-106 (4 Rounds)"
ITEM.description = "A compact, magazine-fed bolt-action shotgun chambered for 20-gauge buckshot."
ITEM.longdesc = "The folding stock wraps underneath the action. Its four-round magazine holds two more shells than the standard model."
ITEM.model = "models/cotz/gamma/world/w_toz106_m1.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_toz106_m1"
ITEM.weaponCategory = "primary"
ITEM.price = 5800
ITEM.width = 6
ITEM.height = 2

ITEM.bulletweight = 0.031
ITEM.unloadedweight = 3.3




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.02277, -266.80245, 0.28707),
	ang = Angle(0, 90, 0),
	fov = 12.081,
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
						["Model"] = "models/cotz/gamma/world/w_toz106_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.814, -5.571, -3.796),
						["UniqueID"] = "3548136630",
						["Bone"] = "spine 2",
						["Name"] = "toz106_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2759554080",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz106_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1030890906",
	},
},
}
