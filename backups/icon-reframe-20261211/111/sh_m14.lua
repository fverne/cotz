ITEM.name = "M14 EBR"
ITEM.description = "A selective-fire M14 rifle chambered in 7.62x51mm."
ITEM.longdesc = "The EBR chassis gives the M14 an adjustable stock and rail space for optics. Its steel action and chassis make this a substantial rifle to carry."
ITEM.model = "models/cotz/zona/m1a_ebr/w_m1a_ebr.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_m1a_ebr"
ITEM.weaponCategory = "primary"
ITEM.price = 37500
ITEM.width = 5
ITEM.height = 1

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 5.1




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(34.48707, -208.87513, -5.58934),
	ang = Angle(0, 90, 0),
	fov = 9.655,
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
						["Model"] = "models/cotz/zona/m1a_ebr/w_m1a_ebr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(39.679, 0.012, -6.714),
						["UniqueID"] = "3644419683",
						["Bone"] = "spine 2",
						["Name"] = "m1a_ebr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2906695197",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m1a_ebr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1667652735",
	},
},
}
