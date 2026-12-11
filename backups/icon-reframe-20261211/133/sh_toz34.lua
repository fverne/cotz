ITEM.name = "TOZ-34 Hunting Shotgun"
ITEM.description= "A break-action hunting shotgun firing 12 gauge shells."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThe cheap price and long barrel makes it useful for engaging animals and unarmed targets at ranges up to fifty meters.\nThe over-and-under barrel placement helps to place shots in the center, but makes the gun more mechanically complex."
ITEM.model = "models/cotz/zona/toz34/w_toz34.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_toz34"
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
	pos = Vector(11.20136, -204.86011, -1.71378),
	ang = Angle(0, 90, 0),
	fov = 12.252,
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
						["Model"] = "models/cotz/zona/toz34/w_toz34.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.153, -4.229, -5.345),
						["UniqueID"] = "3964129838",
						["Bone"] = "spine 2",
						["Name"] = "toz34",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2553363024",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz34@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1184041010",
	},
},
}
