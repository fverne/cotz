ITEM.name = "Ingram MAC-10"
ITEM.description = "A compact .45 ACP machine pistol with a telescoping wire stock."
ITEM.longdesc = "The magazine feeds through the grip. The short receiver and close-set controls make the gun compact with the stock retracted."
ITEM.model = "models/cotz/gamma/world/w_mac10.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mac10"
ITEM.weaponCategory = "primary"
ITEM.price = 6000
ITEM.width = 2
ITEM.height = 2

ITEM.bulletweight = 0.020714286
ITEM.unloadedweight = 1.59




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.08855, -148.07825, 0.73489),
	ang = Angle(0, 90, 0),
	fov = 5.518,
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
						["Model"] = "models/cotz/gamma/world/w_mac10.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.859, -4.862, -3.577),
						["UniqueID"] = "75095439",
						["Bone"] = "spine 2",
						["Name"] = "mac10",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1937698073",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mac10@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3933715619",
	},
},
}
