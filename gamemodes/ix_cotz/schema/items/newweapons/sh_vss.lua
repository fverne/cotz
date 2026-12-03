ITEM.name = "VSS Vintorez"
ITEM.description= "A special forces sniper rifle chambered for 9x39mm."
ITEM.longdesc = "The VSS 'Vintorez' is issued primarily to Spetsnaz units for undercover or clandestine operations, a role made evident by its ability to be stripped down for transport in a specially fitted briefcase.\nFor this reason, it is hard to get ahold of in the Zone.\nThe weapon has an integral suppressor which wraps around the barrel.\nThe barrel itself has a series of small ports drilled in the rifling grooves, leading into the suppressor which slows and cools the exhaust gases.\nIt uses a subsonic 9x39 mm SP-5 cartridge to avoid a sonic boom."
ITEM.model = "models/cotz/gamma/world/vintorez_n1.mdl"
ITEM.exRender = true
ITEM.class = "cw_vss"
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
	pos = Vector(5.31907, -208.47384, 0.9149),
	ang = Angle(0, 90, 0),
	fov = 10.720,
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
						["Model"] = "models/cotz/gamma/world/vintorez_n1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.064, -4.765, -3.085),
						["UniqueID"] = "2633881052",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_n1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3959088458",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_vss@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1928574192",
	},
},
}
