ITEM.name = "SVT 40"
ITEM.description= "A semi-automatic battle rifle that fires 7.62x54mm rounds."
ITEM.longdesc = "The SVT-40 is a Soviet semi-automatic battle rifle.\nThe SVT-40 saw widespread service during and after World War II.\nAfter the war, SVTs were mostly withdrawn from service and refurbished in arsenals, then stored.\nMany of these storages have since then been found, and black market operatives have ensured a steady influx of SVT-40's to the zone."
ITEM.model = "models/cotz/gamma/world/w_svt40.mdl"
ITEM.exRender = true
ITEM.class = "cw_svt40"
ITEM.weaponCategory = "primary"
ITEM.price = 33000
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.022
ITEM.unloadedweight = 3.85




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(12.94788, -235.24414, 0.86866),
	ang = Angle(0, 90, 0),
	fov = 12.353,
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
						["Model"] = "models/cotz/gamma/world/w_svt40.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.674, -4.612, -2.568),
						["UniqueID"] = "3382172072",
						["Bone"] = "spine 2",
						["Name"] = "svt40",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3197167934",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_svt40@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "664385668",
	},
},
}
