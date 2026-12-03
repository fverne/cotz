ITEM.name = "Makarov"
ITEM.description= "A Russian steel-framed police pistol that fires 9x18 rounds."
ITEM.longdesc = "The Makarov is the replacement for the Tokarev pistol.\nIt's a cheap, compact and reliable choice, but it's not very comfortable and has a smaller magazine than other handguns of same weight category."
ITEM.model = "models/cotz/gamma/world/w_pm.mdl"
ITEM.exRender = true
ITEM.class = "cw_makarov"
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
	pos = Vector(1.20839, -175.22016, 0.28587),
	ang = Angle(0, 90, 0),
	fov = 3.1,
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
						["Model"] = "models/cotz/gamma/world/w_pm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.927, 4.717, 2.511),
						["UniqueID"] = "2921773141",
						["Bone"] = "pelvis",
						["Name"] = "pm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3642853571",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_makarov@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1076418937",
	},
},
}
