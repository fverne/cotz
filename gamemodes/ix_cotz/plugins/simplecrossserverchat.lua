
local PLUGIN = PLUGIN

PLUGIN.name = "Simple Cross Server Chat"
PLUGIN.author = "gumlefar"
PLUGIN.description = "A simple system for sharing chat messages over multiple servers."

PLUGIN.lastSeenId = PLUGIN.lastSeenId or 0
PLUGIN.checktime = PLUGIN.checktime or 0
PLUGIN.postTime = PLUGIN.postTime or 0

PLUGIN.firstTimeLoaded = false

ix = ix or {}
ix.crossserverchat = ix.crossserverchat or {}
ix.crossserverchat.queue = ix.crossserverchat.queue or {}
ix.crossserverchat.lastCallback = ix.crossserverchat.lastCallback or nil

local icon =  Material("vgui/icons/news.png")
ix.chat.Register("gpdainternal", {
	CanSay = function(self, speaker, text)
		return true
	end,
	OnChatAdd = function(self, speaker, text, bAnonymous, data)
		if data.name == "SYSTEM" then
			chat.AddText(Color(180,61,61), "[GPDA-"..(data.name or speaker:GetName() or "SYSTEM").."] ", Color(0,241,255), Material(data.icon) or icon, ": "..(data.message) or text)
		else
			chat.AddText(Color(180,61,61), "[GPDA-"..(data.name or speaker:GetName() or "SYSTEM").."] ", color_white, Material(data.icon) or icon, ": "..(data.message) or text)
		end
		
	end,
	prefix = {},
	CanHear = function(self, speaker, listener, data)
		if data.name == "SYSTEM" then
			listener:EmitSound( "stalkersound/pda/pda_news.wav", 55, 100, 0.2, CHAN_AUTO )
		else
			listener:EmitSound( "stalkersound/da-2_beep1.ogg", 90, 100, 1, CHAN_AUTO )
		end
		

		return true
	end,
})

if (SERVER) then
	function PLUGIN:Think()
		if self.firstTimeLoaded then
			if self.checktime < CurTime() then 
				self.checktime = CurTime() + 5

				self:CheckForNewData()
			end

			if self.postTime < CurTime() then 
				self.postTime = CurTime() + 1

				self:ProcessTopOfQueue()
			end
		end
	end

	-- Ensures tables exist
	function PLUGIN:LoadTables()
		local query = mysql:Create("ix_xserverchat")
		query:Create("id", "INT(11) UNSIGNED NOT NULL AUTO_INCREMENT")
		query:Create("name", "VARCHAR(60)")
		query:Create("icon", "VARCHAR(60)")
		query:Create("text", "TEXT")
		query:Create("sourcemap", "VARCHAR(60)")
		query:Create("time", "INTEGER UNSIGNED")

		query:PrimaryKey("id")
		query:Execute()

		-- Alter ix_xserverchat table to contain timestamps.
		-- This process requires server to leave hibernation (has players)
		timer.Simple(0.1, function ()
			local query = mysql:Select("ix_xserverchat")
			ix.crossserverchat.lastCallback = nil
			query:Select("time")
			query:Callback(function(result)
				ix.crossserverchat.lastCallback = result
			end)
			query:Execute()
			timer.Simple(1,function() 
				if not ix.crossserverchat.lastCallback then
					print("| Previous MySQL query error:\n| SELECT `time` FROM `ix_xserverchat`\n| was a part of a check for table column existance.\n| Altered ix_xserverchat table to contain message timestamps.")
					local query = mysql:Alter("ix_xserverchat")
					query:Add("time", "INTEGER UNSIGNED")
					query:Execute()
					query = mysql:Update("ix_xserverchat")
					query:Update("time", 0)
					query:WhereIsNull("time")
					query:Execute()
				end
			end)
		end)
	end

	function PLUGIN:CheckForNewData()
		local query = mysql:Select("ix_xserverchat")
		query:Select("id")
		query:Select("name")
		query:Select("icon")
		query:Select("text")
		query:Select("time")
		query:WhereGT("id", self.lastSeenId)
		query:WhereNotEqual("sourcemap", game.GetMap())
		query:WhereGT("time", os.time() - 30) -- only check messages within 30 seconds

		query:Callback(function(result)
			if (istable(result) and #result > 0) then
				for _, v in pairs(result) do
					if (istable(v)) then
						local id = tonumber(v.id)
						local name = v.name or "SYSTEM"
						local text = v.text or "<corrupted message>"
						local icon = v.icon or "vgui/icons/news.png"
						local sound = v.sound or "stalkersound/pda/pda_news.wav"
						local time = v.time or 0

						if (id > tonumber(ix.plugin.list["simplecrossserverchat"].lastSeenId)) then
							ix.plugin.list["simplecrossserverchat"].lastSeenId = tonumber(id)
						end

						table.insert(ix.crossserverchat.queue, {name, text, icon, sound})
					end
				end
			end
		end)
		query:Execute()
	end


	function PLUGIN:ProcessTopOfQueue()
		if(#ix.crossserverchat.queue > 0)then
			local msg = ix.crossserverchat.queue[1]
			table.remove(ix.crossserverchat.queue, 1)

			print("[IX GPDA] "..msg[1]..": "..msg[2])

			ix.chat.Send(nil, "gpdainternal", "", nil, nil, {
				name = msg[1],
				message = msg[2],
				icon = msg[3],
				sound = msg[4]
			})
		end
	end

	function ix.crossserverchat.PostMessage(name, text, icon)

		local datatoinsert = {}
		if(not istable(data))then
			data = {data}
		end
		datatoinsert = data

		-- Insert query
		local query = mysql:InsertIgnore("ix_xserverchat")
			query:Insert("name", name)
			query:Insert("text", text)
			query:Insert("icon", icon)
			query:Insert("sourcemap", game.GetMap())
			query:Insert("time", os.time())
		query:Execute()
		
	end

	function PLUGIN:OnWipeTables()
		local query

		query = mysql:Drop("ix_xserverchat")
		query:Execute()
	end

	-- ix.crossserverchat.PostMessage = PLUGIN.PostMessage

	function PLUGIN:SaveData()
		self:SetData(tonumber(self.lastSeenId))
	end

	function PLUGIN:LoadData()
		self.lastSeenId = tonumber(self:GetData()) or 0
		if(SERVER)then
			self:LoadTables()
		end

		self.firstTimeLoaded = true
	end
end