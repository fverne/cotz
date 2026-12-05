ITEM.name = "SKS (5.45x39mm)"
ITEM.description = "A semiautomatic SKS adapted to fire 5.45x39mm from a ten-round magazine."
ITEM.longdesc = "The gas-operated action and receiver sit in a long rifle stock. The stock gives the shooter more room to brace the carbine than a folding stock."
ITEM.model = "models/cotz/gamma/world/w_sks_b.mdl"
ITEM.exRender = true
ITEM.previousConvertedAmmo = "7.62x39MM"
ITEM.limitStoredAmmo = true
ITEM.class = "cw_saigasport545"
ITEM.weaponCategory = "primary"
ITEM.price = 16400
ITEM.width = 5
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 3.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(9.33425, -153.63973, 0.8742),
	ang = Angle(0, 90, 0),
	fov = 16.356,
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
						["Model"] = "models/cotz/gamma/world/w_sks_b.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.073, -5.055, -2.824),
						["UniqueID"] = "3305563448",
						["Bone"] = "spine 2",
						["Name"] = "sks_b",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2986464686",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_saigasport545@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "721978388",
	},
},
}
