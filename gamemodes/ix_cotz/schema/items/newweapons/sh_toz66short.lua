ITEM.name = "TOZ BM-16 Sawnoff"
ITEM.description= "A sawn-off hunting shotgun. Fires 12 gauge."
ITEM.longdesc = "This sawn-off double barrelled shotgun is a must-have in many rookies eyes.\nIt dispatches mutants and unarmored stalkers with ease, and is cheap to keep supplied with ammo."
ITEM.model = "models/cotz/gamma/world/w_bm16.mdl"
ITEM.exRender = true
ITEM.class = "cw_toz66short"
ITEM.weaponCategory = "primary"
ITEM.price = 4400
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 1.54




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(6.14462, -179.96168, 0.43081),
	ang = Angle(0, 90, 0),
	fov = 6.695,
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
						["Model"] = "models/cotz/gamma/world/w_bm16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.929, -5.57, -3.495),
						["UniqueID"] = "3551267258",
						["Bone"] = "spine 2",
						["Name"] = "bm16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2762684716",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_toz66short@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1034053782",
	},
},
}
