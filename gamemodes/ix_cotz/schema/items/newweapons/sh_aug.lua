ITEM.name = "Steyr AUG"
ITEM.description= "A bull-pup assault rifle. Fires 5.56x45mm."
ITEM.longdesc = "The AUG is an Austrian assault rifle designed around the 60-70's and remains a viable solution to this day. \nIt's a bullpup configuration rifle, the magazine behind the handguard results in a shorter length. \nIt's not fully ambidextrious, but it can be changed for left-hand shooters if one changes the bolt with one that has the extractor and ejector on the other side."
ITEM.model = "models/cotz/gamma/world/w_aug.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_aug"
ITEM.weaponCategory = "primary"
ITEM.price = 28500
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 3.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.81851, -182.2849, 1.32523),
	ang = Angle(0, 90, 0),
	fov = 10.781,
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
						["Model"] = "models/cotz/gamma/world/w_aug.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.546, -5.266, -2.928),
						["UniqueID"] = "1887029822",
						["Bone"] = "spine 2",
						["Name"] = "aug",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "125762216",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aug@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2658642706",
	},
},
}
