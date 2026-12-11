ITEM.name = "Dragunov SVD"
ITEM.description= "A sharpshooter rifle based on the AK. Fires 7.62x54mm."
ITEM.longdesc = "The SVD is a marksman's rifle designed to fill the gap between assault and sniper rifle for infantry squads. It was designed from the AK rifle. \nThe SVD is able to deliver accurate shots in rapid succession, but it is not as precise as a sniper rifle."
ITEM.model = "models/cotz/gamma/world/w_svd_m1.mdl"
ITEM.exRender = true
ITEM.class = "cw_dragunov"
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
	pos = Vector(13.09517, -255.13649, 2.52646),
	ang = Angle(0, 90, 0),
	fov = 12.001,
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
						["Model"] = "models/cotz/gamma/world/w_svd_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.702, -5.116, -0.896),
						["UniqueID"] = "2057969515",
						["Bone"] = "spine 2",
						["Name"] = "svd_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "229453821",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_dragunov@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2493808199",
	},
},
}
