ITEM.name = "SIG P220 (9x19mm)"
ITEM.description = "A SIG P220 chambered for 9x19mm, with a nine-round magazine."
ITEM.longdesc = "A double-action pistol with a reputation for accuracy that would not shame a competition handgun. This one carries a 9x19mm barrel and a nine-round magazine."
ITEM.model = "models/cotz/gamma/world/w_sig220.mdl"
ITEM.class = "cw_cz52"
ITEM.previousAmmo = "7.62x25MM"
ITEM.exRender = true
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 1500
ITEM.height = 1

ITEM.bulletweight = 0.010625
ITEM.unloadedweight = 0.95




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.40342, -241.25288, 0.60712),
	ang = Angle(0, 90, 0),
	fov = 2.649,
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
						["Model"] = "models/cotz/gamma/world/w_sig220.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.062, 5.941, 2.235),
						["UniqueID"] = "4097627134",
						["Bone"] = "pelvis",
						["Name"] = "sig220",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2419342208",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cz52@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1049758178",
	},
},
}
