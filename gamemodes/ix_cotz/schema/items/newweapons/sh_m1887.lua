ITEM.name = "TOZ-106 M1 (12 Gauge)"
ITEM.description = "A bolt-action shotgun chambered for 12 gauge."
ITEM.longdesc = "The folding stock wraps underneath the action. The magazine and bolt have been fitted for 12 gauge."
ITEM.model = "models/cotz/gamma/world/w_toz106_m1.mdl"
ITEM.class = "cw_m1887"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 9500
ITEM.width = 4
ITEM.height = 1
ITEM.canAttach = false

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.3




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.01323, -266.80245, 0.28707),
	ang = Angle(0, 90, 0),
	fov = 8.094,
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
				["Arguments"] = "cw_m1887@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1030890906",
	},
},
}
