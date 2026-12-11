ITEM.name = "RPK-16"
ITEM.description = "RPK-16, chambered for 5.45x39mm."
ITEM.longdesc = "Designed as a private venture by Kalashnikov Concern and intended for use by the Russian Army and special forces, the RPK-16 is based on the AK-12 assault rifle and is the proposed replacement for the venerable RPK-74. Capable of a hyperburst fire mode."
ITEM.model = "models/cotz/gamma/world/w_rpk74_16.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_rpk74_16"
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
	pos = Vector(5.64263, -204.37865, 0.39839),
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_rpk74_16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.425, -4.796, -3.576),
						["UniqueID"] = "1778200122",
						["Bone"] = "spine 2",
						["Name"] = "rpk74_16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "519708332",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpk74_16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2280869654",
	},
},
}
