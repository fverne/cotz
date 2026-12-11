ITEM.name = "Dragunov SVD"
ITEM.description= "A sharpshooter rifle based on the AK. Fires 7.62x54mm."
ITEM.longdesc = "The SVD is a marksman's rifle designed to fill the gap between assault and sniper rifle for infantry squads. It was designed from the AK rifle. \nThe SVD is able to deliver accurate shots in rapid succession, but it is not as precise as a sniper rifle."
ITEM.model = "models/cotz/zona/svd_m1/w_svd_m1.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_svd_m1"
ITEM.weaponCategory = "primary"
ITEM.price = 44000
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.022
ITEM.unloadedweight = 4.0




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(16.17473, -204.98703, 0.22842),
	ang = Angle(0, 90, 0),
	fov = 11.943,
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
						["Model"] = "models/cotz/zona/svd_m1/w_svd_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.769, -3.98, -1.875),
						["UniqueID"] = "1715789077",
						["Bone"] = "spine 2",
						["Name"] = "svd_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4331418987",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svd_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3432640265",
	},
},
}
