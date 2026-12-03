ITEM.name = "Five-seveN"
ITEM.description= "A polymer-framed pistol chambered for 5.7x28mm."
ITEM.longdesc = "The Five-seveN and its iconic cartridge, the FN 5.7x28mm, was designed to replace the aging 9x19mm cartridge.\nThe cartridge sports excellent penetration power and impressively tight groupings.\nAcquiring the FiveseveN in the Zone is fairly tough and will cost you dearly, as will supplying the pistol with ammunition."
ITEM.model = "models/cotz/gamma/world/w_fn57.mdl"
ITEM.exRender = true
ITEM.class = "cw_fiveseven"
ITEM.weaponCategory = "secondary"
ITEM.price = 17500
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.0045
ITEM.unloadedweight = 0.610




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.35292, -241.25641, 0.84682),
	ang = Angle(0, 90, 0),
	fov = 2.515,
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
						["Model"] = "models/cotz/gamma/world/w_fn57.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.414, 5.761, 1.89),
						["UniqueID"] = "1531746387",
						["Bone"] = "pelvis",
						["Name"] = "fn57",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "743155909",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_fiveseven@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3041065343",
	},
},
}
