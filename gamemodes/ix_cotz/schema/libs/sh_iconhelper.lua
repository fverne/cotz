ix.util.text = ix.util.text or {}

local weaponPreviews = setmetatable({}, {__mode = "k"})
-- Share of the icon's half-width or half-height that the mounted gun and attachments may fill.
local MOUNTED_ICON_FILL = 0.94

local function addBoxCorners(points, entity)
	local mins, maxs = entity:GetModelBounds()
	local pos, ang = entity:GetPos(), entity:GetAngles()
	for i = 0, 7 do
		local corner = Vector(
			bit.band(i, 1) == 0 and mins.x or maxs.x,
			bit.band(i, 2) == 0 and mins.y or maxs.y,
			bit.band(i, 4) == 0 and mins.z or maxs.z)
		points[#points + 1] = LocalToWorld(corner, angle_zero, pos, ang)
	end
end

-- Keeps the view direction and recentres the camera and field of view on the gun and its placed attachments,
-- so a suppressor or optic that extends the outline stays inside the item's fixed footprint.
local function frameMountedIcon(class, attachments, entity, view, width, height)
	if not view.origin or not view.angles then return end

	entity:SetupBones()
	local points = {}
	addBoxCorners(points, entity)
	CustomizableWeaponry:DrawCotzWeaponIconAttachments(class, entity, attachments, points)

	local forward, right, up = view.angles:Forward(), view.angles:Right(), view.angles:Up()
	local mins = Vector(math.huge, math.huge, math.huge)
	local maxs = -mins
	for _, point in ipairs(points) do
		local x, y, z = point:Dot(right), point:Dot(up), point:Dot(forward)
		mins.x, mins.y, mins.z = math.min(mins.x, x), math.min(mins.y, y), math.min(mins.z, z)
		maxs.x, maxs.y, maxs.z = math.max(maxs.x, x), math.max(maxs.y, y), math.max(maxs.z, z)
	end

	local mid = (mins + maxs) / 2
	local center = right * mid.x + up * mid.y + forward * mid.z
	local radius = (maxs - mins):Length() / 2
	local distance = math.max((center - view.origin):Dot(forward), radius * 2)
	local origin = center - forward * distance

	local spread = 0
	for _, point in ipairs(points) do
		local offset = point - origin
		local depth = offset:Dot(forward)
		spread = math.max(spread, math.abs(offset:Dot(right)) / depth,
			math.abs(offset:Dot(up)) / depth * width / height)
	end

	view.origin = origin
	view.fov = 2 * math.deg(math.atan(spread / MOUNTED_ICON_FILL))
end

local iconKeys = setmetatable({}, {__mode = "k"})

-- Rendered icons are cached on disk by key, so the key carries what the render depends on (model, camera, size).
-- A reframed, resized or remodelled item then renders a new icon instead of showing the old file.
local function getIconKey(item, skin)
	local model = item:GetModel()
	local cached = iconKeys[item]
	if cached and cached.model == model and cached.skin == skin then return cached.key end

	local camera = item.iconCam or {}
	local signature = table.concat({tostring(model), tostring(item.width), tostring(item.height),
		tostring(camera.pos), tostring(camera.ang), tostring(camera.fov)}, " ")
	local key = item.uniqueID .. "_" .. util.CRC(signature) .. (skin and ("_skin_" .. skin) or "")
	iconKeys[item] = {model = model, skin = skin, key = key}
	return key
end

local function getWeaponPreview(item, finish)
	if not item.isWeapon or not CustomizableWeaponry or not CustomizableWeaponry.DrawCotzWeaponIconAttachments then
		return
	end

	local attachments = item:GetData("attachments")
	if not attachments or #attachments == 0 then return end

	local preview = weaponPreviews[item]
	if not preview or preview.attachments ~= attachments or preview.finish ~= finish then
		local weapon = weapons.Get(item.class)
		if not weapon or not weapon.DrawWorldAttachments then return end

		local itemModel = item:GetModel()
		local model = weapon.WM or weapon.WorldModel or itemModel
		local skin = finish and finish.world or weapon.CotzWorldModelSkin or item:GetSkin()
		local class = item.class
		local sorted = table.Copy(attachments)
		table.sort(sorted)
		local signature = table.concat(sorted, " ") .. model .. skin .. getIconKey(item)
			.. tostring(weapon.WorldAttachmentScale) .. tostring(weapon.WorldAttachmentShift)
			.. tostring(weapon.WorldAttachmentAngle)
		local camera = model == itemModel and item.iconCam and table.Copy(item.iconCam) or nil
		preview = {
			attachments = attachments,
			finish = finish,
			key = item.uniqueID .. "_mounted_v2_" .. util.CRC(signature),
			model = model,
			camera = camera,
			appearance = {
				skin = skin,
				draw = function(entity)
					CustomizableWeaponry:DrawCotzWeaponIconAttachments(class, entity, sorted)
				end,
				frame = function(entity, view, width, height)
					frameMountedIcon(class, sorted, entity, view, width, height)
				end,
			},
		}
		weaponPreviews[item] = preview
	end

	local icon = ikon:GetIcon(preview.key)
	if icon then return icon end
	ikon:renderIcon(preview.key, item.width, item.height, preview.model, preview.camera, true,
		item:GetMaterial(), preview.appearance)
	return ikon:GetIcon(preview.key)
end

-- returns material of the given item - either img or the exIcon
function ix.util.GetItemIcon(item)
	local finish = item.GetFinishAppearance and item:GetFinishAppearance()
	local preview = getWeaponPreview(item, finish)
	if preview then return preview end
	local image = item:GetData("img", item.img)
	if image then return ix.util.GetMaterial(image) end
	if ix.gearAppearance and item.appearanceCustomization and item:GetData("gearAppearance") then
		return ix.gearAppearance.GetIcon(item)
	end
	local skin = finish and finish.world
	local key = getIconKey(item, skin)
	local icon = ikon:GetIcon(key)
	if icon then return icon end
	ikon:renderIcon(key, item.width, item.height, item:GetModel(), item.iconCam, true, item:GetMaterial(),
		skin and {skin = skin})

	-- The material loads on the next tick. Callers retry on later paints.
	return ikon:GetIcon(key)
end


function ix.util.DrawItemIcon(item, width, height, maxScale)
	local material = ix.util.GetItemIcon(item)
	if not material then return end
	local scale = math.min(width / item.width, height / item.height, maxScale or math.huge)
	local iconWidth, iconHeight = item.width * scale, item.height * scale
	if item.legacyAttachmentSize then
		local definition = ix.item.list[item.uniqueID]
		if definition then
			local artScale = math.min(iconWidth / definition.width, iconHeight / definition.height)
			iconWidth, iconHeight = definition.width * artScale, definition.height * artScale
		end
	end
	surface.SetMaterial(material)
	surface.SetDrawColor(color_white)
	surface.DrawTexturedRect((width - iconWidth) / 2, (height - iconHeight) / 2, iconWidth, iconHeight)
end

-- draws status icons, such as hunger, thirst, radiation, with a coloured circle background
function ix.util.DrawStatusIcon(iconstring, value, posX, posY, padding)
    local background = ix.util.GetMaterial("stalker/ui/circle.png", "noclamp smooth")
    local icon = ix.util.GetMaterial(iconstring, "noclamp smooth")
    local sizeX, sizeY = ScrW() * 0.018, ScrH() * 0.030
    padding = padding or 0.1
    local paddingX, paddingY = sizeX * padding, sizeY * padding

    --draw the circle background, and color it accordingly
    surface.SetMaterial(background)
    if value > 90 then
        surface.SetDrawColor(Color(0, 0, 0, 0))
    elseif value > 60 then
        surface.SetDrawColor(Color(131, 131, 131))
    elseif value > 40 then
        surface.SetDrawColor(Color(177, 255, 103))
    elseif value > 20 then
        surface.SetDrawColor(Color(255, 255, 0))
    elseif value > 0 then
        surface.SetDrawColor(Color(255, 183, 88))
    elseif value <= 0 then
        surface.SetDrawColor(Color(255, 0, 0))
    end
    surface.DrawTexturedRect(posX, posY, sizeX, sizeY)

    --draw the icon on top of the background
    if value <= 90 then
        surface.SetMaterial(icon)
        surface.SetDrawColor(Color(0, 0, 0, 255))
        surface.DrawTexturedRect(posX + paddingX, posY + paddingY, sizeX - (paddingX * 2), sizeY - (paddingY * 2))
    end
end


-- draws buff icons, such as healing, psyblock, staminaregen with a white square background
function ix.util.DrawBuffIcon(iconstring, posX, posY, sizeX, sizeY, col, text)
    local background = ix.util.GetMaterial("stalker/ui/square.png", "noclamp smooth")
    local icon = ix.util.GetMaterial(iconstring, "noclamp smooth")
    local padding = sizeX * 0.1
    local color = col or Color(255, 255, 255)

    --draw the square background, and color it accordingly
    surface.SetMaterial(background)
    surface.SetDrawColor(color)
    surface.DrawTexturedRect(posX, posY, sizeX, sizeY)

    --draw the icon on top of the background
    surface.SetMaterial(icon)
    surface.SetDrawColor(Color(0, 0, 0, 255))
    surface.DrawTexturedRect(posX, posY + padding, sizeX, sizeY - (padding * 2))
    --draw centered text if provided
    if text then
        surface.SetTextColor(255,255,255,255)
        surface.SetFont("TargetIDSmall")
        surface.SetTextPos( posX+sizeX/2-surface.GetTextSize(text)/2, posY+sizeY/2 )
        surface.DrawText( text ) -- Draw the text
    end
end
