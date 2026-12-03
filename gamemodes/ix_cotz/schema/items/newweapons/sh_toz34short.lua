ITEM.name = "TOZ-34 Sawnoff"
ITEM.description= "A sawnoff break-action hunting shotgun firing 12 gauge shells."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThis one has had its barrel cut, sacrificing accuracy for portability.\nThe over-and-under barrel placement helps to place shots in the center, but makes the gun more mechanically complex."
ITEM.model = "models/cotz/gamma/world/w_toz34_obrez.mdl"
ITEM.exRender = true
ITEM.class = "cw_toz34short"
ITEM.weaponCategory = "primary"
ITEM.price = 4000
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 1.95




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(6.63612, -178.88187, -0.06633),
	ang = Angle(0, 90, 0),
	fov = 7.562,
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
						["Model"] = "models/cotz/gamma/world/w_toz34_obrez.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.455, -5.403, -3.957),
						["UniqueID"] = "3676195720",
						["Bone"] = "spine 2",
						["Name"] = "toz34_obrez",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2887351070",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_toz34short@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "890251940",
	},
},
}
