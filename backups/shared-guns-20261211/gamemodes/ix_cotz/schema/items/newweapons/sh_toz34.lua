ITEM.name = "TOZ-34 Hunting Shotgun"
ITEM.description= "A break-action hunting shotgun firing 12 gauge shells."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThe cheap price and long barrel makes it useful for engaging animals and unarmed targets at ranges up to fifty meters.\nThe over-and-under barrel placement helps to place shots in the center, but makes the gun more mechanically complex."
ITEM.model = "models/cotz/gamma/world/w_toz34.mdl"
ITEM.exRender = true
ITEM.class = "cw_toz34"
ITEM.weaponCategory = "primary"
ITEM.price = 7500
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.3




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(9.37452, -224.26757, -1.20605),
	ang = Angle(0, 90, 0),
	fov = 11.131,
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
						["Model"] = "models/cotz/gamma/world/w_toz34.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.272, -5.687, -4.886),
						["UniqueID"] = "218602097",
						["Bone"] = "spine 2",
						["Name"] = "toz34",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2046864103",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_toz34@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3809082205",
	},
},
}
