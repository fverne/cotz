ITEM.name = "SV-98"
ITEM.description= "A Russian sniper rifle. Fires 7.62x54mm."
ITEM.longdesc = "The SV-98 is a Russian-made sniper rifle that was based on a civillian sport shooting rifle by Izhmash. \nAccording to the manufacturer, the rifle can be used to engage targets up to 1000 meters. But that requires match ammunition, which is hard to find in the Zone. \nEven without a sight or suppressor, the rifle is a substantial load."
ITEM.model = "models/cotz/zona/eft_sv98/w_eft_sv98.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_eft_sv98"
ITEM.weaponCategory = "primary"
ITEM.price = 38500
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.022
ITEM.unloadedweight = 5.8




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end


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
						["Model"] = "models/cotz/zona/eft_sv98/w_eft_sv98.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.284, -3.349, -2.555),
						["UniqueID"] = "3742610202",
						["Bone"] = "spine 2",
						["Name"] = "eft_sv98",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2329828196",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_sv98@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1422436614",
	},
},
}

ITEM.iconCam = {
	pos = Vector(12.64456, -205.66905, 0.95052),
	ang = Angle(0, 90, 0),
	fov = 12.984,
}
