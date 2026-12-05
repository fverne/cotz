ITEM.name = "PB (22LR)"
ITEM.description = "An integrally suppressed pistol chambered for 22LR."
ITEM.longdesc = "The PB (Pistolet Besshumnyj or Silent Pistol) was developed in 1967 for Spetsnaz units of the Soviet Army and KGB operatives. The pistol is based on a modified Makarov PM and features a unique integrated two-part suppressor that reduces bullet velocity to below subsonic levels."
ITEM.model = "models/cotz/gamma/world/w_pb.mdl"
ITEM.class = "cw_rugermk3_22lr"
ITEM.limitStoredAmmo = true
ITEM.previousAmmo = ".22LR"
ITEM.exRender = true
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 300
ITEM.height = 1
ITEM.canAttach = false

ITEM.bulletweight = 0.0025
ITEM.unloadedweight = 0.900




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(4.07324, -240.20306, 0.49237),
	ang = Angle(0, 90, 0),
	fov = 3.626,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_pb.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.918, 7.537, 1.746),
						["UniqueID"] = "1840311058",
						["Bone"] = "pelvis",
						["Name"] = "pb",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4727513964",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_rugermk3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3286098190",
	},
},
}
