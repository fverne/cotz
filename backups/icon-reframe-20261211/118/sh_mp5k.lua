ITEM.name = "MP5k"
ITEM.description= "A small, black submachinegun. Fires 9x19mm."
ITEM.longdesc = "A shorter version of the German MP5 submachinegun, mostly identical to the original. It lacks the stock and thus suffers from higher recoil.\nHowever, the gun is very compact and can be easily hidden under most jackets, making it a formidable backup solution.\nThe shorter design means that the bolt is lighter, leading to a higher rate of fire."
ITEM.model = "models/cotz/gamma/world/w_mp5_kurtz.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mp5_kurtz"
ITEM.limitStoredAmmo = true
ITEM.weaponCategory = "primary"
ITEM.width = 2
ITEM.price = 9500
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 1.95




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(0.77168, -264.26607, 1.3459),
	ang = Angle(0, 90, 0),
	fov = 3.723,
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
						["Model"] = "models/cotz/gamma/world/w_mp5_kurtz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.836, -5.778, -2.287),
						["UniqueID"] = "2088607599",
						["Bone"] = "spine 2",
						["Name"] = "mp5_kurtz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "192589817",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5_kurtz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2457075267",
	},
},
}
