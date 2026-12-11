ITEM.name = "PM (7.62x25mm)"
ITEM.description = "A Makarov pistol rechambered for 7.62x25mm."
ITEM.longdesc = "The familiar steel Makarov frame carries a barrel and magazine fitted for the bottlenecked Tokarev round."
ITEM.model = "models/cotz/zona/eft_pm/w_eft_pm.mdl"
ITEM.class = "cw_nagantrev"
ITEM.exRender = true
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 300
ITEM.height = 1

ITEM.bulletweight = 0.010625
ITEM.unloadedweight = 0.95

function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.66795, -204.93197, 0.71156),
	ang = Angle(0, 90, 0),
	fov = 2.318,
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
						["Model"] = "models/cotz/zona/eft_pm/w_eft_pm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.856, 8.623, 0.393),
						["UniqueID"] = "2125955859",
						["Bone"] = "pelvis",
						["Name"] = "eft_pm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3938618221",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_nagantrev@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5182347535",
	},
},
}
