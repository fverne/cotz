ITEM.name = "AS Val"
ITEM.description= "A silenced special forces assault rifle chambered for 9x39mm."
ITEM.longdesc = "The AS 'Val' is a Soviet-designed assault rifle featuring an integrated suppressor.\nIts effective range is approximately 300 m, as it uses heavy subsonic 9x39mm SP-6 (high-performance armor-piercing) ammunition\nThe 'Val' has two modes of fire, semi-automatic and fully automatic fire at a rate of 900 RPM.\nAccording to its users, the 'Val' is reliable, accurate, and well liked.\nIt is a must have when getting the jump on your enemies is crucial."
ITEM.model = "models/cotz/gamma/world/w_val.mdl"
ITEM.exRender = true
ITEM.class = "cw_asval"
ITEM.weaponCategory = "primary"
ITEM.price = 42000
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.026428571
ITEM.unloadedweight = 2.5




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.96751, -184.23176, 0.32964),
	ang = Angle(0, 90, 0),
	fov = 10.699,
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
						["Model"] = "models/cotz/gamma/world/w_val.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.756, -4.677, -3.696),
						["UniqueID"] = "2326707928",
						["Bone"] = "spine 2",
						["Name"] = "val",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4255747662",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_asval@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1688264692",
	},
},
}
