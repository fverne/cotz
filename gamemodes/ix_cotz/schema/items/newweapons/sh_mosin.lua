ITEM.name = "Mosin Nagant"
ITEM.description= "An old bolt action rifle mostly made out of wood. Fires 7.62x54mm."
ITEM.longdesc = "The Mosin Nagant is an old bolt action design with it's origins in the Russian Empire, 1891.\nIt was used extensively as the official service rifle for multiple states and remains in arsenals of guerillas and other formations that needs to utilize a reliable, powerful and cheap rifle.\nIt's especially popular with the hunters in the Zone as the large bullet takes a wild animal out in a single shot.\nVery devastating towards unarmored personnel and personnel in armor alike, with the right ammunition."
ITEM.model = "models/cotz/gamma/world/w_mosin.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mosin"
ITEM.weaponCategory = "primary"
ITEM.price = 26000
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.022
ITEM.unloadedweight = 4.1




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(13.14785, -249.19081, 0.7354),
	ang = Angle(0, 90, 0),
	fov = 11.935,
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
						["Model"] = "models/cotz/gamma/world/w_mosin.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.885, -4.804, -2.683),
						["UniqueID"] = "936011197",
						["Bone"] = "spine 2",
						["Name"] = "mosin",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1087198507",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mosin@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3653502097",
	},
},
}
