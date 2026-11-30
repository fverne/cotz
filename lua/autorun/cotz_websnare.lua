-- Holds a player caught by a mutant's web until it expires or they struggle free with jump presses.
-- The movement block is shared so client prediction agrees with the server.
local STRUGGLE_SECONDS = 0.4
local WEBBED = "cotzWebbedUntil"

hook.Add("SetupMove", "cotz/websnare/hold", function(client, moveData)
	if client:GetNW2Float(WEBBED, 0) <= CurTime() or client:GetMoveType() ~= MOVETYPE_WALK then return end

	moveData:SetForwardSpeed(0)
	moveData:SetSideSpeed(0)
	moveData:SetButtons(bit.band(moveData:GetButtons(), bit.bnot(IN_JUMP)))
	local velocity = moveData:GetVelocity()
	moveData:SetVelocity(Vector(0, 0, math.min(velocity.z, 0)))
end)

if CLIENT then return end

hook.Add("KeyPress", "cotz/websnare/struggle", function(client, key)
	if key ~= IN_JUMP then return end
	local expires = client:GetNW2Float(WEBBED, 0)
	if expires > CurTime() then client:SetNW2Float(WEBBED, expires - STRUGGLE_SECONDS) end
end)

hook.Add("PlayerSpawn", "cotz/websnare/clear", function(client)
	client:SetNW2Float(WEBBED, 0)
end)
