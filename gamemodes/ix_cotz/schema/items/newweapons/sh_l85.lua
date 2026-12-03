ITEM.name = "L85"
ITEM.description= "A bullpup assault rifle. Fires 5.56x45mm."
ITEM.longdesc = "The standard rifle for the British armed forces. This rifle was designed to be fitted with various attachments."
ITEM.model = "models/cotz/gamma/world/l85_m2.mdl"
ITEM.exRender = true
ITEM.class = "cw_l85"
ITEM.weaponCategory = "primary"
ITEM.price = 24600
ITEM.width = 4
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 3.82




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.32624, -204.43225, 0.79609),
	ang = Angle(0, 90, 0),
	fov = 9.401,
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
						["Model"] = "models/cotz/gamma/world/l85_m2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.091, -4.773, -3.5),
						["UniqueID"] = "2393863345",
						["Bone"] = "spine 2",
						["Name"] = "l85_m2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4188554279",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_l85@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1621169565",
	},
},
}
