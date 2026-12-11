ITEM.name = "MP9a1"
ITEM.description= "A compact machine pistol. Fires 9x19mm."
ITEM.longdesc = "The Machine Pistol 9 is a Swiss-made submachinegun from the early 2000s, it is light and compact.\nIt features a drop, trigger and ambidextrious safety switch alongside a rapid automatic action."
ITEM.model = "models/cotz/gamma/world/w_mp9.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mp9"
ITEM.weaponCategory = "primary"
ITEM.price = 11100
ITEM.width = 2
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 1.4




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(-3.16198, -244.9223, -0.30752),
	ang = Angle(0, 90, 0),
	fov = 6.102,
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
						["Model"] = "models/cotz/gamma/world/w_mp9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.701, -5.338, -4.925),
						["UniqueID"] = "1969083513",
						["Bone"] = "spine 2",
						["Name"] = "mp9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "39511279",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2605954389",
	},
},
}
