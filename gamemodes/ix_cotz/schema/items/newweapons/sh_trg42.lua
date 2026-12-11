ITEM.name = "DVL-10 M1 Saboteur"
ITEM.description = "A bolt-action sniper rifle chambered for .338 Lapua."
ITEM.longdesc = "A modular bolt-action rifle built to be compact for its class. The Saboteur configuration carries its suppressor and long-range cartridge for work where the shooter would rather not be located."
ITEM.model = "models/cotz/gamma/world/w_dvl10_m1.mdl"
ITEM.class = "cw_cotz_gamma_dvl10_m1"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.price = 32000
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.017
ITEM.unloadedweight = 5.1




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(6.67273, -191.79066, 1.79679),
	ang = Angle(0, 90, 0),
	fov = 12.137,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_dvl10_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.267, -4.447, -2.35),
						["UniqueID"] = "5257761997",
						["Bone"] = "spine 2",
						["Name"] = "dvl10_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1301150899",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_dvl10_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2201503441",
	},
},
}
