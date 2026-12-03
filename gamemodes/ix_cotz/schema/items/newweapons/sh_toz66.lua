ITEM.name = "TOZ-66"
ITEM.description= "A break-action hunting shotgun firing 12 gauge shells."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThe cheap price and long barrel makes it useful for engaging animals and unarmed targets at ranges up to fifty meters.\nThe side-by-side barrels makes the weapon simpler built compared to the TOZ, but the sights are not aligned to both barrels."
ITEM.model = "models/cotz/gamma/world/w_bm16_full.mdl"

ITEM.width = 5
ITEM.height = 1
ITEM.price = 7900

ITEM.exRender = true
ITEM.class = "cw_toz66"
ITEM.weaponCategory = "primary"


ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.2




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(9.73836, -171.67226, -0.96832),
	ang = Angle(0, 90, 0),
	fov = 14.957,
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
						["Model"] = "models/cotz/gamma/world/w_bm16_full.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.616, -5.503, -4.625),
						["UniqueID"] = "962444845",
						["Bone"] = "spine 2",
						["Name"] = "bm16_full",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1314557627",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_toz66@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3612598017",
	},
},
}
