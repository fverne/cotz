ITEM.name = "Karabiner 98k (.22 LR)"
ITEM.description = "A bolt-action rifle converted to .22 LR."
ITEM.longdesc = "A rimfire barrel and magazine insert let this full-length Mauser pattern rifle fire .22 LR. It keeps the weight and handling of the larger rifle."
	.. " meet. A previous owner has left careful adjustment marks around the sight fittings.\n"
	.. "\n"
	.. "Ammo: .22LR\n"
	.. "Magazine Capacity: 5"
ITEM.model = "models/cotz/gamma/world/w_k98.mdl"
ITEM.class = "cw_sako85varmint"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 4500
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.0025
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
				["Arguments"] = "cw_sako85varmint@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2680452751",
	},
},
}
