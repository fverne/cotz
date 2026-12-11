ITEM.name = "H&K UMP"
ITEM.description= "A German submachine gun, firing the .45ACP cartridge."
ITEM.longdesc = "The UMP is a blowback operated, magazine-fed submachine gun firing from a closed bolt.\nAs originally designed, the UMP is chambered for larger cartridges than other submachine guns like the MP5, to provide more stopping power against unarmored targets."
ITEM.model = "models/cotz/gamma/world/w_ump45.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_ump45"
ITEM.weaponCategory = "primary"
ITEM.price = 14700
ITEM.width = 3
ITEM.height = 2

ITEM.bulletweight = 0.020714286
ITEM.unloadedweight = 2.65




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(0.61917, -302.54902, 0.50968),
	ang = Angle(0, 90, 0),
	fov = 7.962,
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
						["Model"] = "models/cotz/gamma/world/w_ump45.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.417, -6.135, -3.818),
						["UniqueID"] = "807238369",
						["Bone"] = "spine 2",
						["Name"] = "ump45",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1192905335",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ump45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3725794253",
	},
},
}
