ITEM.name = "Glock 19"
ITEM.description = "Glock 19, chambered for 9x19mm."
ITEM.longdesc = "Reliability, durability and simplicity have made the Glock 19 one of the most widely used sidearms in law enforcement. Due to its reduced dimensions when compared to the Glock 17, it is ideal for use as a backup weapon or for concealed carry purposes. This example fires in semi-auto or full-auto and takes a 17-round magazine."
ITEM.model = "models/cotz/gamma/world/glock_modern.mdl"
ITEM.exRender = true
ITEM.class = "cw_glock18"
ITEM.weaponCategory = "secondary"
ITEM.price = 6700
ITEM.width = 2
ITEM.height = 1


ITEM.bulletweight = 0.008
ITEM.unloadedweight = 0.625




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.87858, -170.49763, 0.53992),
	ang = Angle(0, 90, 0),
	fov = 3.360,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/glock_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.043, 5.299, 2.127),
						["UniqueID"] = "632065962",
						["Bone"] = "pelvis",
						["Name"] = "glock_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1386987324",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_glock18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3416452742",
	},
},
}
