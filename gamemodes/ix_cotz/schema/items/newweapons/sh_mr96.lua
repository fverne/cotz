ITEM.name = "MR96"
ITEM.description= "A double-action revolver chambered for .357 Magnum."
ITEM.longdesc = "This French-made example has a six-inch barrel.\n"
	.. "Every MR96 is match grade accurate, shipped with its own factory test target fired at 25 meters.\n"
	.. "Averaging 15 rounds, no group over 20mm diameter with selected ammunition is allowed.\n"
	.. "\n"
	.. "Ammo: .357 Magnum\n"
	.. "Magazine Capacity: 6"
ITEM.model = ("models/weapons/w_pist_mr_96s.mdl")
ITEM.class = "cw_mr96"
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 8400
ITEM.height = 1

ITEM.canAttach = false

ITEM.bulletweight = 0.016153846
ITEM.unloadedweight = 1.05




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.exRender = false
ITEM.img = ix.util.GetMaterial("vgui/hud/weapons/mr96.png")

ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Model"] = "models/weapons/w_pist_mr_96s.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["Position"] = Vector(-8.929, 9.712, 0.126),
						["EditorExpand"] = true,
						["UniqueID"] = "3589648235",
						["Bone"] = "pelvis",
						["Name"] = "mr96",
						["Angles"] = Angle(0, 270, -30),
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1486277682",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_mr96@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1977895467",
		["EditorExpand"] = true,
	},
},
}