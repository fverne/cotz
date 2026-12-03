ITEM.name = "HK416"
ITEM.description = "A gas-piston carbine chambered in 5.56x45mm."
ITEM.longdesc = "The HK416 retains familiar AR-pattern controls. Its short-stroke piston keeps combustion gas out of the receiver."
ITEM.model = "models/cotz/gamma/world/w_hk416.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_hk416"
ITEM.weaponCategory = "primary"
ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 3.5




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.61496, -235.53652, 1.51317),
	ang = Angle(0, 90, 0),
	fov = 9.930,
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
						["Model"] = "models/cotz/gamma/world/w_hk416.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.321, -5.242, -2.534),
						["UniqueID"] = "2024199184",
						["Bone"] = "spine 2",
						["Name"] = "hk416",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "262268038",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_hk416@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2527638844",
	},
},
}
