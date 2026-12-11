local BACKUP_ROLL = -45
local BACKUP_SIDE_OFFSET = 2
local OPTIC_CLEARANCE = 0.75
local UNSAMPLED_SCOPE_OFFSET = 3.5
local RETICLE_POSITION_TOLERANCE = 0.1
local RETICLE_ANGLE_TOLERANCE = 6

function SWEP:CanUseCotzBackupAim()
	return not self.dt.M203Active and (self.SightBackUpPos ~= nil or self.CurIronsightPos ~= nil)
end

function SWEP:IsUsingCotzBackupAim()
	return self.cotzBackupAimAng ~= nil and self.AimAng == self.cotzBackupAimAng
		and self.AimPos == self.cotzBackupAimPos
end

function SWEP:SetCotzCantedSight(id)
	if self:IsUsingCotzBackupAim() then
		self:ToggleCotzBackupAim()
	end
	self.cotzCantedSight = id
end

function SWEP:DrawCotzCantedReticle(width, height)
	if not self.cotzCantedSight or not self:IsUsingCotzBackupAim() or self.dt.M203Active then return end

	local attachment = CustomizableWeaponry:findAttachment(self.cotzCantedSight)
	if not attachment or not attachment.cotzCantedDot then return end
	if (self.BlendPos - self.AimPos):LengthSqr() > RETICLE_POSITION_TOLERANCE ^ 2
		or (self.BlendAng - self.AimAng):LengthSqr() > RETICLE_ANGLE_TOLERANCE ^ 2 then return end

	surface.SetDrawColor(235, 60, 35, 245)
	surface.DrawRect(width * 0.5 - 1, height * 0.5 - 1, 2, 2)
end

function SWEP:ToggleCotzBackupAim()
	if self:IsUsingCotzBackupAim() then
		self.AimPos = self.ActualSightPos or self.CurIronsightPos
		self.AimAng = self.ActualSightAng or self.CurIronsightAng
		self.cotzBackupAimPos = nil
		self.cotzBackupAimAng = nil
		return
	end

	local pos, ang = self.SightBackUpPos, self.SightBackUpAng
	local canted = self.cotzCantedSight and self.AttachmentModelsVM and self.AttachmentModelsVM[self.cotzCantedSight]
	if canted and canted.backupPos then
		pos, ang = canted.backupPos, canted.backupAng
	elseif not pos and self.CotzIronBackupPos and not self:isAttachmentActive("sights") then
		-- A pose the weapon's source authored for its iron sights, such as ZONA's alternative aim.
		pos, ang = self.CotzIronBackupPos, self.CotzIronBackupAng
	elseif not pos then
		local ironPos = self.CurIronsightPos
		local ironAng = self.CurIronsightAng
		if not ironPos or not ironAng then return end

		-- Local right rolls with the weapon, so the offset also lowers it beside the aim line.
		local left = ironPos.x - BACKUP_SIDE_OFFSET
		local opticEdge = self:GetCotzOpticSideExtent()
		if opticEdge then
			left = math.min(left, -opticEdge - OPTIC_CLEARANCE)
		elseif self.cotzAimModel or self:GetCotzIntegratedScope() then
			left = math.min(left, self.AimPos.x - UNSAMPLED_SCOPE_OFFSET)
		end

		pos = Vector(left, ironPos.y, ironPos.z)
		ang = Vector(ironAng.x, ironAng.y, ironAng.z + BACKUP_ROLL)
	end
	if not ang then return end

	self.ActualSightPos = self.AimPos
	self.ActualSightAng = self.AimAng
	self.cotzBackupAimPos = pos
	self.cotzBackupAimAng = ang
	self.AimPos = pos
	self.AimAng = ang
end
