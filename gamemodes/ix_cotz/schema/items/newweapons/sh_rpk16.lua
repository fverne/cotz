ITEM.name = "RPK-16"
ITEM.description = "RPK-16, chambered for 5.45x39mm."
ITEM.longdesc = "Designed as a private venture by Kalashnikov Concern and intended for use by the Russian Army and special forces, the RPK-16 is based on the AK-12 assault rifle and is the proposed replacement for the venerable RPK-74. Capable of a hyperburst fire mode."
ITEM.model = "models/cotz/zona/rpk74_16/w_rpk74_16.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_rpk74_16"
ITEM.weaponCategory = "primary"
ITEM.price = 35000
ITEM.width = 6
ITEM.height = 2

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 4.8




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.04042, -205.04432, -1.45558),
	ang = Angle(0, 90, 0),
	fov = 10.358,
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
						["Model"] = "models/cotz/zona/rpk74_16/w_rpk74_16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.987, -4.094, -5.55),
						["UniqueID"] = "5052765576",
						["Bone"] = "spine 2",
						["Name"] = "rpk74_16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1497759222",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rpk74_16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2271233940",
	},
},
}
