ITEM.name = "P99"
ITEM.description= "A German handgun, firing the 9x19mm cartridge."
ITEM.longdesc = "The Walther P99 is a semi-automatic pistol developed by the German company Carl Walther GmbH Sportwaffen of Ulm.\nIt is designed for law enforcement, security forces and the civilian shooting market as a replacement for the Walther P5 and the P88."
ITEM.model = "models/cotz/gamma/world/w_walther.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_walther"
ITEM.weaponCategory = "secondary"
ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 0.630




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.63501, -243.48134, 0.42723),
	ang = Angle(0, 90, 0),
	fov = 2.646,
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
						["Model"] = "models/cotz/gamma/world/w_walther.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.176, 5.135, 2.392),
						["UniqueID"] = "2585366579",
						["Bone"] = "pelvis",
						["Name"] = "walther_p99",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3978207397",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_walther@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1947726111",
	},
},
}
