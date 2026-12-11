ITEM.name = "PP19 'Bizon'"
ITEM.description= "A folding-stock sub machine gun chambered for 9x18mm."
ITEM.longdesc = "The Bizon is a submachinegun that features an uncommon large helical magazine, doubling as a grip.\nIt's very similiar to the AK74 rifles and 60 percent of the parts for the weapons are interchangable.\nAn effective submachinegun for police and security purposes."
ITEM.model = "models/cotz/gamma/world/w_bizon.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_bizon"
ITEM.weaponCategory = "primary"
ITEM.price = 16000
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 2.1




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.07399, -273.87775, 2.01049),
	ang = Angle(0, 90, 0),
	fov = 6.111,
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
						["Model"] = "models/cotz/gamma/world/w_bizon.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.747, -5.546, -2.073),
						["UniqueID"] = "594535331",
						["Bone"] = "spine 2",
						["Name"] = "bizon",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1416155957",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_bizon@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3445719695",
	},
},
}
