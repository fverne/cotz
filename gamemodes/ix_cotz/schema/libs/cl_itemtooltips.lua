ix.itemTooltips = ix.itemTooltips or {}

local HINT_TEXT = "Hold Shift for details"
local HINT_COLOR = Color(150, 150, 140)
local ADMIN_COLOR = Color(120, 190, 255)
-- Both stay below Marked for Deletion, which uses 10000.
local HINT_ZPOS = 9000
local ADMIN_ZPOS = 9500
local ADMIN_WIDTH_FRACTION = 0.35
-- These keep the admin block within one label for items with large saved state.
local ADMIN_DATA_LIMIT = 12
local ADMIN_VALUE_LENGTH = 60

ix.option.Add("itemVerboseTooltips", ix.type.bool, false, {
	category = "_stalkersettings",
})

ix.option.Add("itemAdminInfo", ix.type.bool, false, {
	category = "_stalkersettings",
	hidden = function()
		local client = LocalPlayer()

		return not (IsValid(client) and client:IsAdmin())
	end,
})

function ix.itemTooltips.IsVerbose()
	return ix.option.Get("itemVerboseTooltips", false) or input.IsShiftDown()
end

local function addRow(tooltip, id, text)
	local row = tooltip:AddRow(id)
	row:SetText(text)
	row:SizeToContents()

	return row
end

-- Item definitions compose their descriptions in many ways, so the long description is cut out of the
-- finished text instead of changing what GetDescription returns to its other callers.
local function separateLore(tooltip, item)
	local lore = item.longdesc
	if item.entity or not isstring(lore) or lore == "" then return end

	local row = tooltip:GetRow("description")
	if not row then return end

	local description = item:GetDescription() or ""
	local first, last = description:find("\n\n" .. lore, 1, true)
	if not first then return end

	local summary = description:sub(1, first - 1):TrimRight() .. description:sub(last + 1):TrimRight()
	-- Helix only measures an unwrapped label correctly, as on a new row.
	row:SetWrap(false)
	row:SetText(summary)
	row:SizeToContents()

	local loreRow = tooltip:AddRowAfter("description", "cotz/lore")
	loreRow:SetText("\n" .. lore)
	loreRow:SizeToContents()
	loreRow.cotzDetail = true
end

local function formatValue(value)
	local text = istable(value) and util.TableToJSON(value) or tostring(value)
	text = text:gsub("%s+", " ")
	if #text <= ADMIN_VALUE_LENGTH then return text end

	return text:sub(1, ADMIN_VALUE_LENGTH) .. "..."
end

local function appendData(lines, data)
	local keys = {}
	for key in pairs(data or {}) do keys[#keys + 1] = key end
	if #keys == 0 then return end

	table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
	lines[#lines + 1] = "Instance data:"
	for index = 1, math.min(#keys, ADMIN_DATA_LIMIT) do
		local key = keys[index]
		lines[#lines + 1] = "  " .. tostring(key) .. " = " .. formatValue(data[key])
	end
	if #keys > ADMIN_DATA_LIMIT then
		lines[#lines + 1] = "  (" .. (#keys - ADMIN_DATA_LIMIT) .. " more)"
	end
end

function ix.itemTooltips.GetAdminLines(item)
	local lines = {"ADMIN:"}
	local function add(label, value)
		if value == nil or value == "" then return end

		lines[#lines + 1] = label .. ": " .. tostring(value)
	end

	add("Item ID", item.uniqueID)
	-- World tooltips read the shared definition; the saved instance ID is not networked for dropped items.
	if item.entity then
		add("Entity index", item.entity:EntIndex())
	else
		if (item.id or 0) > 0 then add("Instance ID", item.id) end
		if (item.invID or 0) > 0 then add("Inventory ID", item.invID) end
	end
	add("Base", item.base)
	add("Plugin", item.plugin)
	add(item.isWeapon and "Weapon class" or "Class", item.class)
	add("Ammo type", item.ammo)
	add("Attachment ID", item.attachName)
	add("Model", item.GetModel and item:GetModel() or item.model)
	add("Size", (item.width or 1) .. "x" .. (item.height or 1))
	add("Base price", item.price)
	appendData(lines, item.data)

	return lines
end

local function addAdminInfo(tooltip, item)
	local client = LocalPlayer()
	if not ix.option.Get("itemAdminInfo", false) or not client:IsAdmin() then return end

	local row = tooltip:AddRow("cotz/admin")
	row:SetMaxWidth(ScrW() * ADMIN_WIDTH_FRACTION)
	row:SetTextColor(ADMIN_COLOR)
	row:SetText("\n" .. table.concat(ix.itemTooltips.GetAdminLines(item), "\n"))
	row:SizeToContents()
	row:SetZPos(ADMIN_ZPOS)
end

-- Hidden rows keep their width, so the tooltip does not change width when Shift is pressed.
local function setShown(row, shown)
	if shown == not row.cotzHiddenHeight then return false end

	if shown then
		row:SetTall(row.cotzHiddenHeight)
		row.cotzHiddenHeight = nil
	else
		row.cotzHiddenHeight = row:GetTall()
		row:SetTall(0)
	end
	row:SetVisible(shown)

	return true
end

-- Applies the current detail state to every row. Returns whether any row changed.
local function applyDetails(tooltip, verbose)
	local changed = false
	for _, row in ipairs(tooltip:GetChildren()) do
		if row.cotzDetail then changed = setShown(row, verbose) or changed end
	end

	local hint = tooltip:GetRow("cotz/hint")
	if hint then changed = setShown(hint, not verbose) or changed end

	local header = tooltip:GetRow("propertyheader")
	if header then
		local hasVisibleProperty = false
		for _, row in ipairs(tooltip.cotzPropertyRows or {}) do
			if verbose or not row.cotzDetail then
				hasVisibleProperty = true
				break
			end
		end
		changed = setShown(header, hasVisibleProperty) or changed
	end

	tooltip.cotzVerbose = verbose
	tooltip.cotzRowCount = tooltip:ChildCount()

	return changed
end

-- Callers add rows after the item hooks, and Shift can change while the tooltip stays open.
local function refreshDetails(tooltip)
	local verbose = ix.itemTooltips.IsVerbose()
	if verbose == tooltip.cotzVerbose and tooltip:ChildCount() == tooltip.cotzRowCount then return end

	if applyDetails(tooltip, verbose) then tooltip:SizeToContents() end
end

local function hasDetails(tooltip)
	for _, row in ipairs(tooltip:GetChildren()) do
		if row.cotzDetail then return true end
	end

	return false
end

-- Call once all item rows exist. Set cotzDetail on a row to show it only in the detailed view.
function ix.itemTooltips.Finish(tooltip, item)
	if tooltip.cotzDetailsReady then return end
	tooltip.cotzDetailsReady = true

	separateLore(tooltip, item)
	if not ix.option.Get("itemVerboseTooltips", false) and hasDetails(tooltip) then
		local hint = addRow(tooltip, "cotz/hint", HINT_TEXT)
		hint:SetTextColor(HINT_COLOR)
		hint:SetZPos(HINT_ZPOS)
	end
	addAdminInfo(tooltip, item)
	applyDetails(tooltip, ix.itemTooltips.IsVerbose())

	local think = tooltip.Think
	tooltip.Think = function(panel)
		think(panel)
		if not panel.bClosing then refreshDetails(panel) end
	end

	tooltip:SizeToContents()
end
