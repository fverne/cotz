ITEM.name = "FN F2000"
ITEM.description = "FN F2000, chambered for 5.56x45mm."
ITEM.longdesc = "The rounded bullpup receiver houses a forward ejection chute."
ITEM.model = "models/cotz/gamma/world/w_fn2000_nimble.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_fn2000_nimble"
ITEM.weaponCategory = "primary"
ITEM.price = 28500
ITEM.width = 4
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 3.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(0.13731, -102.7343, 0.87858),
	ang = Angle(0, 90, 0),
	fov = 17.562,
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
						["Model"] = "models/cotz/gamma/world/w_fn2000_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.901, -5.004, -3.502),
						["UniqueID"] = "1252608869",
						["Bone"] = "spine 2",
						["Name"] = "fn2000_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1034845171",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fn2000_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2762418761",
	},
},
}
