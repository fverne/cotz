ITEM.name = "9A-91"
ITEM.description = "A compact assault rifle chambered for 9x39mm."
ITEM.longdesc = "A compact rifle with a stamped receiver and an over-folding stock."
ITEM.model = "models/cotz/zona/eft_9a91/w_eft_9a91.mdl"
ITEM.class = "cw_cotz_zona_eft_9a91"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 35000
ITEM.width = 4
ITEM.height  	= 2

ITEM.bulletweight = 0.026428571
ITEM.unloadedweight = 1.8




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.22673, -208.08979, -4.2935),
	ang = Angle(0, 90, 0),
	fov = 11.024,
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
						["Model"] = "models/cotz/zona/eft_9a91/w_eft_9a91.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.484, -1.167, -8.965),
						["UniqueID"] = "3010715160",
						["Bone"] = "spine 2",
						["Name"] = "eft_9a91",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3615307366",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_9a91@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4448513028",
	},
},
}
