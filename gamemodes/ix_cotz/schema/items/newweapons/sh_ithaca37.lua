ITEM.name = "Ithaca 37"
ITEM.description= "A 12 gauge pump-action shotgun."
ITEM.longdesc = "As one of the only pre-World War II shotguns still being produced, the Ithaca 37 is a well designed, well tested shotgun made for both the military, police and civilian markets. The loading and ejection port is situated on the bottom, leading to both left and right handed users being able to use it equally. It gained a great reputation during the Vietnam War, where the hostile jungle environment caused many other weapon platforms to jam and misfire, however the well protected mechanism of the Ithaca 37 was more or less unaffected. This reliability makes it a sought after weapon for use in the Zone."
ITEM.model = "models/cotz/zona/ithacam37_mag/w_ithacam37_mag.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_ithacam37_mag"
ITEM.weaponCategory = "primary"
ITEM.price = 13500
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 2.26




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.model = "models/khrcw2/doipack/w_ithaca37.mdl"
ITEM.iconCam = {
	pos = Vector(3.78859, -204.75746, -1.10408),
	ang = Angle(0, 90, 0),
	fov = 13.697,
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
						["Model"] = "models/cotz/zona/ithacam37_mag/w_ithacam37_mag.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.72, -4.416, -5.554),
						["UniqueID"] = "5007495834",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_mag",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1048689380",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ithacam37_mag@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2418247814",
	},
},
}
