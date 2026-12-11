ITEM.name = "Stechkin APS"
ITEM.description= "A fully-automatic handgun with a large magazine. Fires 9x18mm."
ITEM.longdesc = "When the Stetchkin automatic pistol was phased out of Soviet army service, a few hundred mysteriously made their way into the Zone.\nIt's low weight, fully automatic capacity and concealability makes it an useful alternative to a submachinegun.\nAutomatic fire makes recoil control an issue."
ITEM.model = "models/cotz/gamma/world/w_aps.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_aps"
ITEM.weaponCategory = "secondary"
ITEM.price =  7500
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 1.22




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end


ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_aps.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.904, 5.99, 1.379),
						["UniqueID"] = "266565401",
						["Bone"] = "pelvis",
						["Name"] = "aps",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2028226447",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aps@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3790411317",
	},
},
}

ITEM.iconCam = {
	pos = Vector(2.76262, -110.51568, 0.94472),
	ang = Angle(0, 90, 0),
	fov = 6.093,
}
