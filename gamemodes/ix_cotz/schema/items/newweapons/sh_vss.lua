ITEM.name = "VSS Vintorez"
ITEM.description= "A special forces sniper rifle chambered for 9x39mm."
ITEM.longdesc = "The VSS 'Vintorez' is issued primarily to Spetsnaz units for undercover or clandestine operations, a role made evident by its ability to be stripped down for transport in a specially fitted briefcase.\nFor this reason, it is hard to get ahold of in the Zone.\nThe weapon has an integral suppressor which wraps around the barrel.\nThe barrel itself has a series of small ports drilled in the rifling grooves, leading into the suppressor which slows and cools the exhaust gases.\nIt uses a subsonic 9x39 mm SP-5 cartridge to avoid a sonic boom."
ITEM.model = "models/cotz/zona/eft_vintorez/w_eft_vintorez.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_eft_vintorez"
ITEM.weaponCategory = "primary"
ITEM.width = 5
ITEM.price = 45000
ITEM.height = 1

ITEM.bulletweight = 0.026428571
ITEM.unloadedweight = 2.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.51243, -208.07813, -4.56278),
	ang = Angle(0, 90, 0),
	fov = 11.077,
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
						["Model"] = "models/cotz/zona/eft_vintorez/w_eft_vintorez.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.767, -1.115, -8.65),
						["UniqueID"] = "2004265620",
						["Bone"] = "spine 2",
						["Name"] = "eft_vintorez",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4621820650",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_vintorez@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3173621896",
	},
},
}
