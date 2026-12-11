ITEM.name = "Baikal MP-153"
ITEM.description= "A semi-automatic shotgun. Fires 12 gauge."
ITEM.longdesc = "Originally made for the civilian market, its gas-operated action has found a new audience beyond"
	.. " the perimeter. Usually used for shooting skeet, or hunting small or medium game, however in the"
	.. " zone it becomes an excellent tool for survival.\n"
	.. "\n"
	.. "Ammo: 12 Gauge\n"
	.. "Magazine Capacity: 7"
ITEM.model = "models/cotz/gamma/world/w_mp153.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mp153"
ITEM.limitStoredAmmo = true
ITEM.weaponCategory = "primary"
ITEM.price = 11000
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.45




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(10.5703, -151.27529, -0.74118),
	ang = Angle(0, 90, 0),
	fov = 18.573,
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
						["Model"] = "models/cotz/gamma/world/w_mp153.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.422, -4.603, -4.35),
						["UniqueID"] = "46584611",
						["Bone"] = "spine 2",
						["Name"] = "mp153",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1975641013",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp153@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3972575759",
	},
},
}
