ITEM.name = "Fort-17"
ITEM.description = "A polymer-frame Ukrainian pistol chambered in 9x18mm."
ITEM.longdesc = "The Fort-17 carries over the Fort-12's layout in a lighter frame. The backstrap can be removed to adjust the grip."
ITEM.model = "models/cotz/zona/fort17/w_fort17.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_fort17"
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 1500
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 0.830




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.39984, -204.54371, -0.22398),
	ang = Angle(0, 90, 0),
	fov = 3.615,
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
						["Model"] = "models/cotz/zona/fort17/w_fort17.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.962, 5.953, 2.531),
						["UniqueID"] = "1552029653",
						["Bone"] = "pelvis",
						["Name"] = "fort17",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4436983723",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fort17@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3595388361",
	},
},
}
