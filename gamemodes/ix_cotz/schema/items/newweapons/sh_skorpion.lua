ITEM.name = "Skorpion (9x18mm)"
ITEM.description= "A compact machine pistol. Fires 9x18mm."
ITEM.longdesc = "The Škorpion vz. 61 is a Czechoslovak machine pistol developed in 1959.\nAlthough it was developed for use with security forces and special forces, the weapon was also accepted into service with the Czechoslovak Army, as a personal sidearm for lower-ranking army staff, vehicle drivers, armoured vehicle personnel and special forces.\nCurrently the weapon is in use with the armed forces of several countries as a sidearm."
ITEM.model = "models/cotz/zona/vz61_scorpion_m1/w_vz61_scorpion_m1.mdl"
ITEM.exRender = true
ITEM.class = "cw_skorpion"
ITEM.weaponCategory = "primary"
ITEM.price = 6200
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 1.30




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.33156, -204.32003, 0.48252),
	ang = Angle(0, 90, 0),
	fov = 6.856,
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
						["Model"] = "models/cotz/zona/vz61_scorpion_m1/w_vz61_scorpion_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.101, -4.841, -4.128),
						["UniqueID"] = "4018326998",
						["Bone"] = "spine 2",
						["Name"] = "vz61_scorpion_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2558917952",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_skorpion@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "25996538",
	},
},
}
