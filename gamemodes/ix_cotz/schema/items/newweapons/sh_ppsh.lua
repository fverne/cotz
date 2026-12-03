ITEM.name = "PPSh-41"
ITEM.description= "A heavy submachinegun with a wooden stock. Fires 7.62x25mm."
ITEM.longdesc = "The PPSh is a Soviet submachinegun that gained a fearful reputation in World War II as a fast and effective weapon. \nIt's substantial weight coupled with a gas compensator grants it low recoil in bursts and automatic fire. It fires from the open bolt. \nThese have been a popular choice with rookies compared to western, newer submachineguns because of the price and ammunition accessibility."
ITEM.model = "models/cotz/gamma/world/w_ppsh41.mdl"
ITEM.exRender = true
ITEM.class = "cw_ppsh"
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
	pos = Vector(5.36688, -204.21786, 1.21875),
	ang = Angle(0, 90, 0),
	fov = 9.23,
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
						["Position"] = Vector(10.09, -4.947, -2.776),
						["Name"] = "ppsh",
						["ClassName"] = "model",
						["UniqueID"] = "3544245692",
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Bone"] = "spine 2",
						["Model"] = "models/cotz/gamma/world/w_ppsh41.mdl",
						["EditorExpand"] = true,
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1044232402",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_ppsh@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1513321183",
		["EditorExpand"] = true,
	},
},
}
