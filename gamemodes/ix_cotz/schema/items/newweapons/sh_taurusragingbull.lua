ITEM.name = "Desert Eagle (.44 Magnum)"
ITEM.description= "A large semi-automatic pistol chambered for .44 Magnum"
ITEM.longdesc = "The IMI Desert Eagle is a semi-automatic handgun notable for chambering the largest centerfire cartridge of any magazine fed, self-loading pistol.\nThis variant is chambered in .44 Magnum.\nCompared to its larger sibling, this variant has a larger magazine and more controllable recoil.\nMore common than the .50 AE variant, but doesn't hit as hard."
ITEM.model = "models/cotz/gamma/world/w_desert_eagle_nimble.mdl"
ITEM.exRender = true
ITEM.class = "cw_deagle44"
ITEM.weaponCategory = "secondary"
ITEM.previousConvertedAmmo = ".357 Magnum"
ITEM.price = 14000
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.019
ITEM.unloadedweight = 1.995




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.98709, -214.43757, 0.56692),
	ang = Angle(0, 90, 0),
	fov = 3.662,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_desert_eagle_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.145, 6.404, 1.904),
						["UniqueID"] = "245178794",
						["Bone"] = "pelvis",
						["Name"] = "desert_eagle_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2040140092",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_deagle44@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3767746694",
	},
},
}
