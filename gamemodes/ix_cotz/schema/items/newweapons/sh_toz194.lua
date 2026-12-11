ITEM.name = "TOZ-194"
ITEM.description = "A 12-gauge TOZ-194 pump-action shotgun."
ITEM.longdesc = "Fresh shells feed into the tube below the barrel. Cycling the fore-end extracts the spent shell and brings the next one up from the tube."
ITEM.model = "models/cotz/gamma/world/w_wincheaster1300.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_wincheaster1300"
ITEM.weaponCategory = "primary"
ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 2.9




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(12.82286, -206.76537, 1.02669),
	ang = Angle(0, 90, 0),
	fov = 9.084,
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
						["Model"] = "models/cotz/gamma/world/w_wincheaster1300.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.542, -5.244, -2.41),
						["UniqueID"] = "2869942060",
						["Bone"] = "spine 2",
						["Name"] = "wincheaster1300",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3691571130",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_wincheaster1300@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1157740032",
	},
},
}
