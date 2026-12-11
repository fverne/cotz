ITEM.name = "TOZ-106"
ITEM.description = "A compact, magazine-fed bolt-action shotgun chambered for 20-gauge buckshot."
ITEM.longdesc = "The stock folds beneath the action. Its short barrel and two-round magazine make the weapon compact enough to carry folded."
ITEM.model = "models/cotz/gamma/world/w_toz106.mdl"
ITEM.exRender = true
ITEM.previousAmmo = ".45 ACP"
ITEM.class = "cw_cotz_gamma_toz106"
ITEM.weaponCategory = "primary"
ITEM.width = 4
ITEM.price = 4000
ITEM.height = 1

ITEM.bulletweight = 0.031
ITEM.unloadedweight = 2.4




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.09547, -277.60548, 1.55486),
	ang = Angle(0, 90, 0),
	fov = 8.5,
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
						["Model"] = "models/cotz/gamma/world/w_toz106.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.739, -5.319, -2.47),
						["UniqueID"] = "3582151880",
						["Bone"] = "spine 2",
						["Name"] = "toz106",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2726591582",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz106@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "999108068",
	},
},
}
