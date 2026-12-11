ITEM.name = "TOZ-34 Sawnoff"
ITEM.description= "A sawnoff break-action hunting shotgun firing 12 gauge shells."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThis one has had its barrel cut, sacrificing accuracy for portability.\nThe over-and-under barrel placement helps to place shots in the center, but makes the gun more mechanically complex."
ITEM.model = "models/cotz/zona/toz34_obrez/w_toz34_obrez.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_toz34_obrez"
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
	pos = Vector(0.9813, -205.16912, -0.95897),
	ang = Angle(0, 90, 0),
	fov = 6.646,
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
						["Model"] = "models/cotz/zona/toz34_obrez/w_toz34_obrez.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.909, -4.038, -5.727),
						["UniqueID"] = "2930076737",
						["Bone"] = "spine 2",
						["Name"] = "toz34_obrez",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3670844479",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz34_obrez@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4378484317",
	},
},
}
