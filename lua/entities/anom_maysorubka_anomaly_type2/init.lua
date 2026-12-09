AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_init.lua")
include("shared.lua")

local fx = include("cotz/anomalies/sv_fx.lua")

-- Explicit balancing parameters used by the spreadsheet export/import tool.
ENT.BalanceDamage = 75
ENT.BalanceCooldown = 1.2

hook.Add( "OnDamagedByExplosion", "DisableSound", function()
	return true
end )

sound.Add( {
	name = "myasorubka_blast",
	channel = CHAN_STATIC,
	volume = 1,
	level = 100,
	pitch = 100,
	sound = "anomaly/myasorubka_blast1.mp3"
} )

function ENT:Initialize()
	self:SetModel("models/props_junk/watermelon01.mdl")

	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)  
	self:SetSolid(SOLID_BBOX)	
	self:SetCollisionGroup(COLLISION_GROUP_WORLD)
	self:SetName("Tramplin Anomaly 2")
	self:SetTrigger(1)
	self:SetCollisionBounds( Vector( -80, -80, -5 ), Vector( 80, 80, 40 ) )
	self.Active = true
	self.ActiveOnce = true
	self:SetRenderMode( RENDERMODE_TRANSTEXTURE ) 
	self:SetColor(Color(0,0,0,0))
	self:SetNWBool("StopParticle", false)

    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Sleep()
		phys:EnableMotion(false)
	end
end

function ENT:Touch(ent)
	if not fx.CanTrigger(self, ent) then return end
	if not self.Active then return end
	if timer.Exists(self:EntIndex().."_myasorubka_activated_type2_"..ent:EntIndex()) then return end
	if self.ActiveOnce then 
		timer.Create(self:EntIndex().."_myasorubka_activated_sound_type2", 0, 1, function()
			if not IsValid(self) then return end
			self:EmitSound("anomaly/anomaly_gravy_hit1.mp3")
			self:EmitSound("myasorubka_blast");
			fx.Burst("cotz_anom_tramplin_blast", self:GetPos() + Vector(0, 0, 41))
			fx.Flash(self, 0.6)
			self:StopParticles()
			self:SetNWBool("StopParticle", true)
			self:StopSound("myasorubka_idle")
		end)	
		self.ActiveOnce = false
	end
	
	timer.Create(self:EntIndex().."_myasorubka_activated_type2_"..ent:EntIndex(), 0, 1, function()  -- Timer for multiple entity damage
		if not IsValid(self) or not IsValid(ent) then return end
		local damageInfo = DamageInfo()
		damageInfo:SetDamage(self.BalanceDamage)
		damageInfo:SetDamageType(DMG_CRUSH)
		damageInfo:SetAttacker(self)
		damageInfo:SetInflictor(self)
		ent:TakeDamageInfo(damageInfo)
		if fx.IsCreature(ent) then fx.Hit(ent, "cotz_anom_gravity_shield") end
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
	timer.Create(self:EntIndex().."_myasorubka_cooldown_type2", self.BalanceCooldown, 1, function()
		if not IsValid(self) then return end
		self:SetNWBool("StopParticle", false)
		self.Active = true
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
	timer.Stop(self:EntIndex().."_myasorubka_cooldown_type2")
	self:StopSound("myasorubka_idle")
	fx.Clear(self)
end
