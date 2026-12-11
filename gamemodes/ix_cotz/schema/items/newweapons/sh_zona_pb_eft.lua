ITEM.name = "PB"
ITEM.description = "An integrally suppressed pistol chambered for 9x18mm."
ITEM.longdesc = "The PB (Pistolet Besshumnyj or Silent Pistol) was developed in 1967 for Spetsnaz units of the Soviet Army and KGB operatives. The pistol is based on a modified Makarov PM and features a unique integrated two-part suppressor that reduces bullet velocity to below subsonic levels."
ITEM.model = "models/cotz/zona/eft_pb/w_eft_pb.mdl"
ITEM.class = "cw_cotz_zona_eft_pb"
ITEM.limitStoredAmmo = true
ITEM.previousAmmo = ".22LR"
ITEM.exRender = true
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 300
ITEM.height = 1
ITEM.canAttach = false

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 0.900




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(3.84149, -205.09749, 0.65186),
	ang = Angle(0, 90, 0),
	fov = 3.280,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/eft_pb/w_eft_pb.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.843, 6.904, 1.036),
						["UniqueID"] = "4042232826",
						["Bone"] = "pelvis",
						["Name"] = "eft_pb",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2500492164",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_pb@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1251789286",
	},
},
}
