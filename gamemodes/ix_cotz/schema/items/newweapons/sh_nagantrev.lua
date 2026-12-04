ITEM.name = "PM (7.62x25mm)"
ITEM.description = "A Makarov pistol rechambered for 7.62x25mm."
ITEM.longdesc = "The familiar steel Makarov frame carries a barrel and magazine fitted for the bottlenecked Tokarev round."
ITEM.model = "models/cotz/gamma/world/w_pm.mdl"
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_pm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.731, 4.858, 2.793),
						["UniqueID"] = "4294515707",
						["Bone"] = "pelvis",
						["Name"] = "pm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1677718405",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_nagantrev@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3114676711",
	},
},
}
