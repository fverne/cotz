ITEM.name = "SVT 40"
ITEM.description= "A semi-automatic battle rifle that fires 7.62x54mm rounds."
ITEM.longdesc = "The SVT-40 is a Soviet semi-automatic battle rifle.\nThe SVT-40 saw widespread service during and after World War II.\nAfter the war, SVTs were mostly withdrawn from service and refurbished in arsenals, then stored.\nMany of these storages have since then been found, and black market operatives have ensured a steady influx of SVT-40's to the zone."
ITEM.model = "models/cotz/zona/svt40/w_svt40.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_svt40"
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
	pos = Vector(16.23862, -205.24156, -3.78678),
	ang = Angle(0, 90, 0),
	fov = 14.535,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/svt40/w_svt40.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.384, -3.823, -6.857),
						["UniqueID"] = "2952792855",
						["Bone"] = "spine 2",
						["Name"] = "svt40",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3556311913",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svt40@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4459282699",
	},
},
}
