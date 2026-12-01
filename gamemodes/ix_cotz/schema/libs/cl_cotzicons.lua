ix.cotzIcons = ix.cotzIcons or {}

-- The greyscale GAMMA icon set in cotz_ui. Its brightest tone is white, so a tint reads as the icon's colour.
local GAMMA_ICON_ROOT = "cotz/gamma_icons/"

-- Muted Zone colours shared by menu buttons, item property rows and item tile overlays.
ix.cotzIcons.palette = {
	gold = Color(232, 184, 72),
	teal = Color(104, 198, 186),
	steel = Color(116, 166, 202),
	parchment = Color(200, 200, 172),
	silver = Color(180, 186, 190),
	health = Color(218, 94, 94),
	blood = Color(204, 80, 68),
	thermal = Color(228, 138, 70),
	electric = Color(128, 188, 240),
	water = Color(102, 160, 224),
	chemical = Color(158, 204, 86),
	radiation = Color(208, 208, 78),
	stamina = Color(126, 192, 112),
	psychic = Color(200, 116, 190),
	impact = Color(160, 144, 214),
}

-- Gold is for menu buttons; tooltips and other panels use the teal property colour or a reading's own colour.
ix.cotzIcons.menuColor = ix.cotzIcons.palette.gold
ix.cotzIcons.propertyColor = ix.cotzIcons.palette.teal
ix.cotzIcons.equippedColor = Color(126, 204, 108)
ix.cotzIcons.unequippedColor = Color(198, 92, 78)

-- Tints for the greyscale icon16/ws2_grey set in cotz_ui. Its originals are multicoloured, so these only
-- approximate each dominant hue.
ix.cotzIcons.colors = {
	["icon16/ws2_grey/beer.png"] = Color(250, 255, 230),
	["icon16/ws2_grey/brain--exclamation.png"] = Color(255, 216, 180),
	["icon16/ws2_grey/bug.png"] = Color(130, 255, 133),
	["icon16/ws2_grey/cutlery.png"] = Color(244, 244, 246),
	["icon16/ws2_grey/eye-half.png"] = Color(255, 227, 186),
	["icon16/ws2_grey/pin.png"] = Color(255, 153, 153),
	["icon16/ws2_grey/skull-mad.png"] = Color(255, 251, 247),
	["icon16/ws2_grey/skull.png"] = Color(255, 255, 255),
	["icon16/ws2_grey/target.png"] = Color(255, 212, 212),
	["icon16/ws2_grey/water.png"] = Color(208, 255, 255),
}

-- Returns the menu tint for a greyscale icon path, or nil when the path is not a known greyscale icon.
function ix.cotzIcons.GetColor(path)
	if path:sub(1, #GAMMA_ICON_ROOT) == GAMMA_ICON_ROOT then
		return ix.cotzIcons.menuColor
	end

	return ix.cotzIcons.colors[path]
end

-- Sets a DMenuOption's image and tints it when the path is a greyscale icon; other icons keep their colours.
function ix.cotzIcons.SetMenuImage(option, path)
	option:SetImage(path)

	local color = ix.cotzIcons.GetColor(path)
	if not color then
		return
	end

	-- DMenuOption draws its icon through a child DImage created by SetImage.
	local image = option.m_Image
	if IsValid(image) then
		image:SetImageColor(color)
	end
end
