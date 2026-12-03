ITEM.name = "Thompson Model 1921"
ITEM.description = "Thompson Model 1921, chambered for .45 ACP."
ITEM.longdesc = "A heavy steel Thompson with a wooden stock and a straight sighting line."
ITEM.model = "models/cotz/gamma/world/w_thompson_1921.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_thompson_1921"
ITEM.weaponCategory = "primary"
ITEM.price = 18000
ITEM.width = 4
ITEM.height = 2

ITEM.bulletweight = 0.020714286
ITEM.unloadedweight = 4.9




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.74838, -242.69025, 0.47553),
	ang = Angle(0, 90, 0),
	fov = 8.923,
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
						["Model"] = "models/cotz/gamma/world/w_thompson_1921.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.54, -5.38, -3.779),
						["UniqueID"] = "1731237491",
						["Bone"] = "spine 2",
						["Name"] = "thompson_1921",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "272082661",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_thompson_1921@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2302605151",
	},
},
}

if (CLIENT) then
    function ITEM:DrawEntity(entity, item)
    	entity:SetBodygroup(1,2)

        entity:DrawModel()
    end
end
