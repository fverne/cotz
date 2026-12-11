local PLUGIN = PLUGIN
PLUGIN.name = "hidehud"
PLUGIN.author = "verne"
PLUGIN.desc = "hider of hud"

ix.option.Add("disablehud", ix.type.bool, false, {
	category = "_stalkersettings",
})

concommand.Add("ix_hud_toggle", function()
        local bEnabled = !ix.option.Get("disablehud", false)

        ix.option.Set("disablehud", bEnabled)
end)

concommand.Add("ix_hud_disable", function(client, _, arguments)
        local value = tonumber(arguments[1])
        if value ~= nil then
            ix.option.Set("disablehud", value > 0 )
        end
    end,
    function() return {"ix_hud_disable 1","ix_hud_disable 0"} end -- autocomplete for dummies
    )

function PLUGIN:HUDPaint()
	if ix.option.Get("disablehud", false) then
		return false
	end
end

/*
if (CLIENT) then
    function PLUGIN:PlayerButtonDown(client, key)
        if (key == KEY_F2 and client:GetCharacter() and IsFirstTimePredicted()) then
            if ix.option.Get("disablehud", false) then
                ix.option.Set("disablehud", false)
            elseif not ix.option.Get("disablehud", false) then
                ix.option.Set("disablehud", true)
            end
        end
    end
end
*/