ITEM.name = "Makarov"
ITEM.description= "A Russian steel-framed police pistol that fires 9x18 rounds."
ITEM.longdesc = "The Makarov is the replacement for the Tokarev pistol.\nIt's a cheap, compact and reliable choice, but it's not very comfortable and has a smaller magazine than other handguns of same weight category."
ITEM.model = "models/cotz/zona/eft_pm/w_eft_pm.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_eft_pm"
ITEM.weaponCategory = "secondary"
ITEM.price = 900
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 0.73




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.66799, -204.93197, 0.71156),
	ang = Angle(0, 90, 0),
	fov = 2.619,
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
				["Arguments"] = "cw_cotz_zona_eft_pm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5182347535",
	},
},
}
