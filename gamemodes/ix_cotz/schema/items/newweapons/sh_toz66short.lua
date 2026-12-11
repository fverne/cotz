ITEM.name = "TOZ BM-16 Sawnoff"
ITEM.description= "A sawn-off hunting shotgun. Fires 12 gauge."
ITEM.longdesc = "This sawn-off double barrelled shotgun is a must-have in many rookies eyes.\nIt dispatches mutants and unarmored stalkers with ease, and is cheap to keep supplied with ammo."
ITEM.model = "models/cotz/zona/bm16/w_bm16.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_bm16"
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
	pos = Vector(4.96534, -205.18165, 0.46878),
	ang = Angle(0, 90, 0),
	fov = 5.924,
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
						["Model"] = "models/cotz/zona/bm16/w_bm16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.711, -3.946, -3.87),
						["UniqueID"] = "4721004027",
						["Bone"] = "spine 2",
						["Name"] = "bm16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1837909381",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_bm16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2738487271",
	},
},
}
