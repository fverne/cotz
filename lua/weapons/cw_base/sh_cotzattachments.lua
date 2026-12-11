local PROFILES = include("cotz/weapon_attachment_profiles.lua")
local FALLBACK_SOUNDS = {
	md_tundra9mm = "CW_M49MM_FIRE_SUPPRESSED",
	md_cobram2 = "CW_M1911_FIRE_SUPPRESSED",
	md_pbs1 = "CW_AK74_FIRE_SUPPRESSED",
	md_saker = "CW_G3A3_FIRE_SUPPRESSED",
}

-- zoom is the full-screen FOV change. lensZoom is the lighter view zoom while the lens renders the magnified scene.
local SCOPES = {
	cw_anomaly_1p29 = {
		zoom = 67.5,
		lensZoom = 15,
		reticleCenter = {0, -1.25 / 2048},
		overlay = "models/flaymi/stalker/anomaly/attachments/wpn_crosshair_1p29",
	},
	cw_anomaly_mosin = {
		zoom = 64.3,
		lensZoom = 15,
		reticleCenter = {-0.5 / 1024, -3.5 / 1024},
		overlay = "models/flaymi/stalker/anomaly/attachments/wpn_crosshair_mosin",
	},
}

-- Matches the FOV that CW's zoom amounts are measured against.
local SIMPLE_BASE_FOV = 90

local ALIGN_FIELDS = {
	md_acog = "ACOGAxisAlign",
	md_nightforce_nxs = "NXSAlign",
	md_pso1 = "PSO1AxisAlign",
	md_schmidt_shortdot = "SchmidtShortDotAxisAlign",
}

local OPTIC_VIEW_FIELDS = {
	"AimOverlay", "DrawBlackBarsOnAim", "ScaleOverlayToScreenHeight", "StretchOverlayToScreen",
	"MoveWepAwayWhenAiming", "InstantDissapearOnAim",
}

-- Saved separately: CW optics such as the PSO-1 set these in attachFunc, before the COTZ sight view applies.
local LENS_VIEW_FIELDS = {"SimpleTelescopicsFOV", "ZoomTextures"}

local poses
if CLIENT then
	poses = include("cotz/weapon_attachment_poses.lua")
end

local function setSlot(weapon, matches, header, choices)
	local slot
	for key, group in pairs(weapon.Attachments) do
		-- weapons.Get merges inherited tables and adds Attachments.BaseClass, which is not a category.
		if key ~= "BaseClass" then
			local remaining = {}
			for _, id in ipairs(group.atts) do
				if not matches(id) then
					remaining[#remaining + 1] = id
				end
			end

			group.atts = remaining
			if #remaining == 0 then
				if type(key) == "number" and (not slot or key < slot.key) then
					slot = {key = key, offset = group.offset}
				end
				weapon.Attachments[key] = nil
			end
		end
	end

	if #choices == 0 then return end

	local key = slot and slot.key
	if not key then
		key = 1
		while weapon.Attachments[key] do key = key + 1 end
	end

	weapon.Attachments[key] = {header = header, atts = choices, offset = slot and slot.offset or {800, -250}}
end

local function isAnomalyAttachment(id)
	return string.StartWith(id, "cw_anomaly_")
end

local function isSuppressor(id)
	return CustomizableWeaponry.suppressors[id] ~= nil
end

local function scopeFallback(definition, scope)
	local fallback = table.Copy(definition)
	fallback.aimPos = {definition.name .. "Pos", definition.name .. "Ang"}
	fallback.FOVModifier = scope.lensZoom or scope.zoom
	fallback.attachFunc = nil
	fallback.detachFunc = nil
	if CLIENT then
		fallback.overlay = surface.GetTextureID(scope.overlay)
		fallback.reticleCenter = scope.reticleCenter
		if scope.lensZoom then
			-- Complex telescopics draw into the lens; simple telescopics keep the full-screen reticle.
			fallback.lensScope = {
				zoom = SIMPLE_BASE_FOV / (SIMPLE_BASE_FOV - scope.zoom),
				simpleZoom = scope.zoom,
				reticlePath = scope.overlay,
				reticleCenter = scope.reticleCenter,
				zoomTextures = {{tex = fallback.overlay, offset = {0, 0}, center = scope.reticleCenter}},
			}
		end
	end

	return fallback
end

function SWEP:GetCotzAttachment(definition)
	if not definition or not self.cotzAttachmentDefinitions then return definition end

	return self.cotzAttachmentDefinitions[definition.name] or definition
end

function SWEP:ApplyCotzSightView(attachment)
	if not CLIENT or not self.cotzAttachmentDefinitions then return end
	if not attachment.isCotzGammaOptic
		and not table.HasValue(PROFILES.sights, attachment.cotzSource or attachment.name) then return end

	local native = self.AnomalyAttachmentOrder and table.HasValue(self.AnomalyAttachmentOrder, attachment.name)
	if native then return end

	local view = {}
	for _, field in ipairs(OPTIC_VIEW_FIELDS) do
		view[field] = self[field]
		self[field] = false
	end
	self.cotzSightView = view
	self.cotzSight = attachment.name

	local lens = attachment.lensScope
	if lens then
		for _, field in ipairs(LENS_VIEW_FIELDS) do
			view[field] = self[field]
		end
		self.cotzLensScope = lens
		self.SimpleTelescopicsFOV = lens.simpleZoom
		self.ZoomTextures = lens.zoomTextures
		self.ScaleOverlayToScreenHeight = true
	elseif attachment.overlay then
		self.AimOverlay = attachment.overlay
		self.cotzScopeReticleCenter = attachment.reticleCenter
		self.DrawBlackBarsOnAim = true
		self.ScaleOverlayToScreenHeight = true
		self.MoveWepAwayWhenAiming = true
	end
end

function SWEP:ResetCotzSightView(attachment)
	if not CLIENT or self.cotzSight ~= attachment.name then return end

	for _, field in ipairs(OPTIC_VIEW_FIELDS) do
		self[field] = self.cotzSightView[field]
	end
	if self.cotzLensScope then
		for _, field in ipairs(LENS_VIEW_FIELDS) do
			self[field] = self.cotzSightView[field]
		end
	end
	self.cotzLensScope = nil
	self.cotzSightView = nil
	self.cotzSight = nil
	self.cotzScopeReticleCenter = nil
	self.renderTargetFunc = nil
end

local function addModels(weapon, class)
	local layout = poses.weapons[class] or {}
	weapon.AttachmentModelsVM = table.Copy(weapon.AttachmentModelsVM or {})
	for id, values in pairs(layout) do
		if id ~= "bone" then
			weapon.AttachmentModelsVM[id] = {
				model = poses.models[id],
				bone = layout.bone,
				pos = Vector(values[1], values[2], values[3]),
				angle = Angle(values[4], values[5], values[6]),
				size = Vector(values[7], values[8], values[9]),
			}

			local attachment = weapon:GetCotzAttachment(CustomizableWeaponry:findAttachment(id))
			local aim = attachment and attachment.aimPos
			if aim then
				weapon[aim[1]] = Vector(values[10], values[11], values[12])
				weapon[aim[2]] = Vector()
			end
		end
	end

	for _, field in pairs(ALIGN_FIELDS) do
		weapon[field] = weapon[field] or {right = 0, up = 0, forward = 0}
	end
end

local function addMountedModel(weapon, kind, mount, definition)
	weapon.AttachmentModelsVM[mount.id] = {
		model = mount.model,
		bone = mount.bone or "muzzle_mount",
		pos = Vector(unpack(mount.pos)),
		angle = Angle(unpack(mount.angle)),
		size = mount.scale and Vector(mount.scale, mount.scale, mount.scale),
		lensMaterial = mount.lensMaterial,
		worldShift = mount.worldShift and Vector(unpack(mount.worldShift)),
		backupPos = kind == "canted" and Vector(unpack(mount.aimPos)),
		backupAng = kind == "canted" and Vector(unpack(mount.aimAng)),
	}
	if kind ~= "optics" then return end

	weapon[definition.aimPos[1]] = Vector(unpack(mount.aimPos))
	weapon[definition.aimPos[2]] = Vector(unpack(mount.aimAng))
	if mount.align then
		weapon[mount.align] = {right = 0, up = 0, forward = 0}
	end
end

local function addMountedModels(weapon, mounts)
	for _, kind in ipairs({"optics", "suppressors", "launchers", "canted"}) do
		for _, mount in ipairs(mounts[kind] or {}) do
			local definition = weapon:GetCotzAttachment(CustomizableWeaponry:findAttachment(mount.id))
			if definition then
				addMountedModel(weapon, kind, mount, definition)
				if mount.id ~= mount.sourceID then
					weapon.AttachmentModelsVM[mount.sourceID] = nil
				end
			end
		end
	end
end

local function addEmbeddedOptics(weapon, class)
	for legacy, id in SortedPairs(PROFILES.GetEmbeddedOptics(class, weapon.ViewModel) or {}) do
		local model = weapon.AttachmentModelsVM[legacy]
		local attachment = weapon:GetCotzAttachment(CustomizableWeaponry:findAttachment(id))
		if model and attachment and attachment.aimPos then
			weapon.AttachmentModelsVM[id] = model
			weapon.AttachmentModelsVM[legacy] = nil
			weapon[attachment.aimPos[1]] = model.cotzAimPos
			weapon[attachment.aimPos[2]] = model.cotzAimAng
		end
	end
end

function SWEP:BuildCotzAttachmentModels(class)
	if not PROFILES.GetForModel(class, self.ViewModel) then return end

	addModels(self, PROFILES.GetSourceClass(class, self.ViewModel))
	addEmbeddedOptics(self, class)
	local suppressor = self.CotzEmbeddedSuppressor
	if suppressor then
		local id = PROFILES.ResolveAttachmentID(suppressor, class)
		if id ~= suppressor and self.AttachmentModelsVM[suppressor] then
			self.AttachmentModelsVM[id] = self.AttachmentModelsVM[suppressor]
			self.AttachmentModelsVM[suppressor] = nil
		end
	end
	local mounts = PROFILES.GetExtraMounts(class, self.ViewModel)
	if mounts then addMountedModels(self, mounts) end
end

local function setAdditionalSlot(weapon, mounts, header)
	if not mounts then return end

	local choices = {}
	local previous = {}
	for _, mount in ipairs(mounts) do
		choices[#choices + 1] = mount.id
		previous[mount.sourceID] = true
	end
	setSlot(weapon, function(id) return previous[id] or table.HasValue(choices, id) end, header, choices)
end

local function applyAnomalyAdapters(weapon, suppressors)
	local applyAnomalyAttachments = weapon.ApplyAnomalyAttachments
	weapon.ApplyAnomalyAttachments = function(self, ...)
		local zoom = self.ZoomAmount
		applyAnomalyAttachments(self, ...)
		for _, id in ipairs(suppressors) do
			if self.ActiveAttachments[id] then
				self.dt.Suppressed = true
				break
			end
		end
		if CLIENT and self.cotzSight then
			self.ZoomAmount = zoom
			self.MoveWepAwayWhenAiming = self.AimOverlay and true or false
		end
	end

	if CLIENT then
		local drawAttachments = weapon.drawAttachments
		weapon.drawAttachments = function(self)
			drawAttachments(self)
			baseclass.Get("cw_base").drawAttachments(self)
		end

		local drawHUD = weapon.DrawHUD
		weapon.DrawHUD = function(self)
			if self.cotzSight then
				baseclass.Get("cw_base").DrawHUD(self)
			else
				drawHUD(self)
			end
		end
	end
end

function SWEP:ApplyCotzAttachmentProfile()
	local class = self:GetClass()
	local profile = PROFILES.GetForModel(class, self.ViewModel)
	if self.cotzAttachmentDefinitions then return end

	-- Anomaly firearms only take the COTZ CW 2.0 attachments, never the pack's own.
	local isAnomalyWeapon = string.StartWith(class, "cw_anomaly_")
	if not profile then
		if isAnomalyWeapon and self.Attachments then
			self.Attachments = table.Copy(self.Attachments)
			setSlot(self, isAnomalyAttachment, nil, {})
		end

		return
	end

	local suppressors = PROFILES.GetSuppressors(class, self.ViewModel)
	local mounts = PROFILES.GetExtraMounts(class, self.ViewModel)
	self.cotzAttachmentDefinitions = {}
	local sourceClass = PROFILES.GetSourceClass(class, self.ViewModel)
	local isPorted = string.StartWith(sourceClass, "cw_cotz_gamma_") or string.StartWith(sourceClass, "cw_cotz_zona_")
	local choices = {}
	for _, id in ipairs(PROFILES.GetSights(class, self.ViewModel)) do
		local definition = CustomizableWeaponry:findAttachment(id)
		if definition then
			choices[#choices + 1] = id
			local native = self.AnomalyAttachmentOrder and table.HasValue(self.AnomalyAttachmentOrder, id)
			if SCOPES[id] and not native then
				self.cotzAttachmentDefinitions[id] = scopeFallback(definition, SCOPES[id])
			end
		end
	end

	self.Attachments = table.Copy(self.Attachments)
	setSlot(self, function(id)
		return table.HasValue(choices, id)
			or isPorted and CustomizableWeaponry.sights[id] ~= nil
			or string.StartWith(id, "cw_anomaly_") and CustomizableWeaponry.sights[id] ~= nil
	end, "Sight", choices)
	-- Some legacy integrally suppressed variants use CW slots for their fixed muzzle models.
	if #suppressors > 0 or not self.SuppressedOnEquip then
		setSlot(self, isSuppressor, "Suppressor", suppressors)
	end
	if mounts then
		setAdditionalSlot(self, mounts.launchers, "Launcher")
		setAdditionalSlot(self, mounts.canted, "Backup sight")
	end
	if isAnomalyWeapon then
		setSlot(self, isAnomalyAttachment, nil, {})
	end
	if mounts and mounts.suppressedSound then
		local soundName = "CW_COTZ_GAMMA_" .. class
		CustomizableWeaponry:addFireSound(soundName, mounts.suppressedSound, 1, 95)
		self.FireSoundSuppressed = soundName
	elseif #suppressors > 0 and (not self.FireSoundSuppressed or self.FireSoundSuppressed == self.FireSound) then
		self.FireSoundSuppressed = FALLBACK_SOUNDS[suppressors[1]] or FALLBACK_SOUNDS.md_saker
	end

	if CLIENT then
		if isPorted and self.BackupSights then
			local backup = {}
			for id, pose in SortedPairs(self.BackupSights) do
				backup[PROFILES.ResolveAttachmentID(id, sourceClass)] = pose
			end
			self.BackupSights = backup
		end
		self:BuildCotzAttachmentModels(class)
	end
	if self.ApplyAnomalyAttachments then
		applyAnomalyAdapters(self, suppressors)
	end
end
