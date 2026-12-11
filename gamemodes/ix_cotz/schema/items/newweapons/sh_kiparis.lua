ITEM.name = "OTs-02 Kiparis"
ITEM.description= "A submachinegun with a folded stock. Fires 9x18mm."
ITEM.longdesc = "A russian submachinegun, the OTS-02 is a blowback-operated weapon of a conventional design chambered in 9×18mm Makarov."
ITEM.model = "models/cotz/zona/kiparis/w_kiparis.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_kiparis"
ITEM.weaponCategory = "primary"
ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 1.6




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(-0.85706, -205.26081, -0.87638),
	ang = Angle(0, 90, 0),
	fov = 7.793,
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
						["Model"] = "models/cotz/zona/kiparis/w_kiparis.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.072, -3.969, -5.85),
						["UniqueID"] = "1770885270",
						["Bone"] = "spine 2",
						["Name"] = "kiparis",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4251224296",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_kiparis@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3544365706",
	},
},
}
