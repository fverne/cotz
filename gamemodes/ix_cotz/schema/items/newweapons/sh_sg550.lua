ITEM.name = "SIG SG 550"
ITEM.description = "SIG SG 550, chambered for 5.56x45mm."
ITEM.longdesc = "A marksman variant of the popular SG 550 rifle, the 550-1 constitutes a perfect middle ground between a sniper and an assault rifle while retaining the strong points of both types of weaponry. Though it is somewhat lacking in stopping power and accuracy when compared to a dedicated sniper rifle, it retains the reliability and build quality of the SG 550."
ITEM.model = "models/cotz/gamma/world/w_sig552.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_sig552"
ITEM.weaponCategory = "primary"
ITEM.price = 24000
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 3.2




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(8.14185, -204.44956, 0.73279),
	ang = Angle(0, 90, 0),
	fov = 12.395,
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
						["Model"] = "models/cotz/gamma/world/w_sig552.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.269, -4.956, -2.955),
						["UniqueID"] = "3753298532",
						["Bone"] = "spine 2",
						["Name"] = "sig550",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2830236402",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sig552@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "834186056",
	},
},
}
