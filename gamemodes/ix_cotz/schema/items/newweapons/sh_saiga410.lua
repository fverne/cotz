ITEM.name = "Saiga-410"
ITEM.description= "A semi-automatic shotgun. Fires .410 gauge."
ITEM.longdesc = "The Saiga-410 is a shotgun firing .410 gauge available in a wide range of configurations, patterned after the Kalashnikov series of assault rifles and named for the Saiga antelope.\nLike the Kalashnikov rifle variants, it is a rotating bolt, gas-operated gun that feeds from a box magazine. The much slimmer profile of the .410 shell means that a greater amount of shots can be fit in the same size magazine."
ITEM.model = "models/cotz/gamma/world/w_saiga12s.mdl"
ITEM.exRender = true
ITEM.class = "cw_saiga410"
ITEM.weaponCategory = "primary"
ITEM.price = 20600
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.015
ITEM.unloadedweight = 3.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.76017, -204.35277, -1.44526),
	ang = Angle(0, 90, 0),
	fov = 10.879,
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
						["Model"] = "models/cotz/gamma/world/w_saiga12s.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.679, -4.848, -5.405),
						["UniqueID"] = "3436993737",
						["Bone"] = "spine 2",
						["Name"] = "saiga12s",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3151719519",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_saiga410@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "584203749",
	},
},
}
