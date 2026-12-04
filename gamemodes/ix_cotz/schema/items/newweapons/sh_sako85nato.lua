ITEM.name = "Karabiner 98k (5.56mm)"
ITEM.description = "A bolt-action rifle converted to 5.56x45mm."
ITEM.longdesc = "The long Mauser-pattern action has been fitted with a barrel and magazine insert for 5.56x45mm."
	.. " Its owner has apparently taken more care over the sight fittings than the finish on the stock.\n"
	.. "\n"
	.. "Ammo: 5.56x45mm\n"
	.. "Magazine Capacity: 5"
ITEM.model = "models/cotz/gamma/world/w_k98.mdl"
ITEM.class = "cw_sako85nato"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 13500
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 2.4




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(15.33978, -261.83729, 0.47785),
	ang = Angle(0, 90, 0),
	fov = 12.977,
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
						["Model"] = "models/cotz/gamma/world/w_k98.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.033, -5.038, -2.691),
						["UniqueID"] = "4732707987",
						["Bone"] = "spine 2",
						["Name"] = "k98",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1843571949",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_sako85nato@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2680452751",
	},
},
}
