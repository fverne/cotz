ITEM.name = "L.A.R. Grizzly Win Mag (Full-Auto)"
ITEM.description = "A full-auto L.A.R. Grizzly pistol chambered in .357 Magnum."
ITEM.longdesc = "The Grizzly follows the 1911 layout with a longer slide and a substantial frame."
ITEM.model = "models/cotz/gamma/world/w_colt1911_camo.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_colt1911_camo_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.price = 20000
ITEM.width = 2
ITEM.height = 1


ITEM.bulletweight = 0.016153846
ITEM.unloadedweight = 1.79




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.90215, -254.82206, 0.89887),
	ang = Angle(0, 90, 0),
	fov = 2.684,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_colt1911_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.514, 6.309, 1.766),
						["UniqueID"] = "2600102404",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3992803986",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1962150696",
	},
},
}
