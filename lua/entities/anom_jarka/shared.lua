ENT.Base = "base_anim"
ENT.Type = "anim"  
ENT.PrintName		= "Jarka Anomaly" 
ENT.SetName		= "Jarka Anomaly" 
ENT.Spawnable		= true
ENT.AdminSpawnable	= true
ENT.Category		= "S.T.A.L.K.E.R. Anomalies"
ENT.Author			= "ThatYellowPicturePony"
ENT.AutomaticFrameAdvance = true

if CLIENT then
	language.Add("jarka", "Jarka Anomaly")

	sound.Add({
		name = "par_idle",
		channel = CHAN_STATIC,
		volume = 0.1,
		level = 70,
		pitch = 100,
		sound = "anomaly/par_idle.wav",
	})

	ENT.IdleParticle = "cotz_anom_burner_idle"
	ENT.IdleCycle = {"cotz_anom_burner_idle", "jarka_inactive"}
	ENT.IdleCycleInterval = 5
	-- The new idle already contains these fire sparks; the original system has none.
	ENT.IdleCycleLayers = {jarka_inactive = {"cotz_anom_burner_idle_ember"}}
	ENT.IdleSound = "par_idle"
	ENT.IdleLight = "thermal"
	ENT.IdleLightOffset = Vector(0, 0, 40)

	include("cotz/anomalies/cl_idle.lua")
end
