ITEM.name = "PPSh-41"
ITEM.description= "A heavy submachinegun with a wooden stock. Fires 7.62x25mm."
ITEM.longdesc = "The PPSh is a Soviet submachinegun that gained a fearful reputation in World War II as a fast and effective weapon. \nIt's substantial weight coupled with a gas compensator grants it low recoil in bursts and automatic fire. It fires from the open bolt. \nThese have been a popular choice with rookies compared to western, newer submachineguns because of the price and ammunition accessibility."
ITEM.model = "models/cotz/zona/ppsh_bas/w_ppsh_bas.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_ppsh_bas"
ITEM.weaponCategory = "primary"
ITEM.price = 4200
ITEM.width = 3
ITEM.height = 1

ITEM.canAttach = false

ITEM.bulletweight = 0.010625
ITEM.unloadedweight = 3.63




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.78769, -204.99447, -0.01159),
	ang = Angle(0, 90, 0),
	fov = 9.230,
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
						["Model"] = "models/cotz/zona/ppsh_bas/w_ppsh_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.583, -4.132, -4.253),
						["UniqueID"] = "2153453279",
						["Bone"] = "spine 2",
						["Name"] = "ppsh_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3835035297",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ppsh_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5271209155",
	},
},
}
