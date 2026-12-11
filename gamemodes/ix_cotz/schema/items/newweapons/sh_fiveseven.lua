ITEM.name = "Five-seveN"
ITEM.description= "A polymer-framed pistol chambered for 5.7x28mm."
ITEM.longdesc = "The Five-seveN and its iconic cartridge, the FN 5.7x28mm, was designed to replace the aging 9x19mm cartridge.\nThe cartridge sports excellent penetration power and impressively tight groupings.\nAcquiring the FiveseveN in the Zone is fairly tough and will cost you dearly, as will supplying the pistol with ammunition."
ITEM.model = "models/cotz/zona/fn57/w_fn57.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_fn57"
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
	pos = Vector(2.63023, -204.80458, -0.2294),
	ang = Angle(0, 90, 0),
	fov = 3.320,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/fn57/w_fn57.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.72, 6.095, 2.328),
						["UniqueID"] = "4482425866",
						["Bone"] = "pelvis",
						["Name"] = "fn57",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1598401652",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fn57@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2975823382",
	},
},
}
