ITEM.name = "Kiparis (9x19mm)"
ITEM.description = "A compact submachine gun chambered for 9x19mm."
ITEM.longdesc = "The OTs-02 is a blowback submachine gun of conventional design. This one has been fitted for 9x19mm in place of its usual Makarov round."
ITEM.model = "models/cotz/gamma/world/w_kiparis.mdl"
ITEM.class = "cw_cotz_gamma_kiparis_9x19"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 6500
ITEM.width = 4
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 4.25




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(-1.03081, -204.09564, 0.17476),
	ang = Angle(0, 90, 0),
	fov = 7.803,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_kiparis.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.793, -4.855, -4.805),
						["UniqueID"] = "4096371209",
						["Bone"] = "spine 2",
						["Name"] = "kiparis",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2421187191",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_kiparis_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1047961621",
	},
},
}
