AddCSLuaFile("shared.lua")
include("shared.lua")

local fx = include("cotz/anomalies/sv_fx.lua")

-- Explicit balancing parameters used by the spreadsheet export/import tool.
ENT.BalanceDamage = 30
ENT.BalanceCooldown = 0.5
-- Seconds the flare keeps burning after the last contact.
ENT.FlareTime = 3

ENT.cooldown = 0

hook.Add( "OnDamagedByExplosion", "DisableSound", function()
	return true
end )

sound.Add( {
	name = "par_blast",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 100,
	pitch = 100,
	sound = "anomaly/par_blast.wav"
} )

function ENT:Initialize()
	self:SetModel("models/props_junk/watermelon01.mdl")

	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)  
	self:SetSolid(SOLID_BBOX)	
	self:SetCollisionGroup(COLLISION_GROUP_WORLD)
	self:SetName("Steam Anomaly")
	self:SetTrigger(1)
	self:SetCollisionBounds( Vector( -30, -30, -5 ), Vector( 30, 30, 80 ) )
	self.Active = true
	self.ActiveOnce = true
	self:SetRenderMode( RENDERMODE_TRANSTEXTURE ) 
	self:SetColor(Color(0,0,0,0))

    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Sleep()
		phys:EnableMotion(false)
	end
end

function ENT:Touch(ent)
	if not fx.CanTrigger(self, ent) then return end
	if not self.Active then return end
	if timer.Exists(self:EntIndex().."_par_activated_"..ent:EntIndex()) then return end
	if self.ActiveOnce then 
		timer.Create(self:EntIndex().."_par_activated_sound", 0, 1, function()
			if not IsValid(self) then return end
			self:EmitSound("par_blast")
			ParticleEffectAttach("cotz_anom_steam_jet", PATTACH_ABSORIGIN_FOLLOW, self, 0)
		end)	
		self.ActiveOnce = false
	end
	
	timer.Create(self:EntIndex().."_par_activated_"..ent:EntIndex(), 0, 1, function()  -- Timer for multiple entity damage
		if not IsValid(self) or not IsValid(ent) then return end
		local damageInfo = DamageInfo()
		damageInfo:SetDamage(self.BalanceDamage)
		damageInfo:SetDamageType(DMG_BURN)
		damageInfo:SetAttacker(self)
		damageInfo:SetInflictor(self)
		ent:TakeDamageInfo(damageInfo)
		if IsValid(ent) and ent:IsRagdoll() and ent:GetNetVar("player") == nil then
			local bodyexplodesounds = {"anomaly/anomaly_body_tear_1.wav", "anomaly/anomaly_body_tear_2.wav"}
			ent:EmitSound(table.Random(bodyexplodesounds),100,98,1,CHAN_AUTO)
			ParticleEffect("wick_gore_bloodsplash_new" , ent:GetPos(), Angle( 0, 0, 0 ) )
			ent:Remove()
		elseif IsValid(ent) and ent.ixItemID and ix.item.instances[ent.ixItemID] and ix.item.instances[ent.ixItemID].isWeapon then
			ent:Remove()
		end
		self.Active = false
	end)	

	timer.Create(self:EntIndex().."_par_cooldown", self.BalanceCooldown, 1, function()
		if not IsValid(self) then return end
		self.Active = true
	end)

	fx.Flash(self, self.FlareTime)
	timer.Create(self:EntIndex().."_par_sound_cooldown", self.FlareTime, 1, function()
		if not IsValid(self) then return end
		self:StopSound("par_blast")
		self:StopParticles()
		-- The client owns the idle effect so it can stop it outside visual range.
		self.ActiveOnce = true
	end)
end

function ENT:SpawnFunction( ply, tr, ClassName, activator )
	if ( !tr.Hit ) then return end
	local SpawnPos = tr.HitPos + Vector(0, 0, 4)
	local SpawnAng = tr.HitNormal:Angle()
	SpawnAng.p = SpawnAng.p +90
	local ent = ents.Create( ClassName )
	ent:SetPos( SpawnPos )
	ent:SetAngles( SpawnAng )
	ent:Spawn()
	ent:Activate()
	ent:SetTrigger( 1 )
	ent:SetColor( Color( 0, 0, 0, 0 ) )
	ent:SetRenderMode( RENDERMODE_TRANSALPHA ) 
	return ent
end

function ENT:OnRemove()
	-- Release attached effects so clients never keep a system on a removed anomaly.
	self:StopParticles()
	self:StopSound("par_blast")
	timer.Stop(self:EntIndex().."_par_cooldown")
	timer.Stop(self:EntIndex().."_par_sound_cooldown")
	fx.Clear(self)
end
