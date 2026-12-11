ITEM.name = "TOZ-106 (12 Gauge)"
ITEM.description = "A compact bolt-action shotgun chambered for 12 gauge."
ITEM.longdesc = "The stock folds beneath the action. The short barrel keeps the weapon compact, and its action has been fitted for 12 gauge."
ITEM.model = "models/cotz/zona/toz106/w_toz106.mdl"
ITEM.class = "cw_m3supershort"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 7200
ITEM.width = 2
ITEM.height = 1
ITEM.canAttach = false

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 1.8




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.13082, -204.92821, -0.72371),
	ang = Angle(0, 90, 0),
	fov = 10.727,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/toz106/w_toz106.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.016, -4.233, -5.141),
						["UniqueID"] = "1768291616",
						["Bone"] = "spine 2",
						["Name"] = "toz106",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4253750622",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_m3supershort@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3543715644",
	},
},
}
