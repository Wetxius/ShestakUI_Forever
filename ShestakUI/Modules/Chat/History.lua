local T, C, L = unpack(ShestakUI)
if C.chat.enable ~= true or C.chat.history ~= true then return end

----------------------------------------------------------------------------------------
--	Chat history (TrueChatFrameHistory by Kanegasi)
----------------------------------------------------------------------------------------
local a, t = ...
local f = CreateFrame("frame", a)
local DB, CF, cfid, hook = {}, {}, {}, {}
ShestakUIChatHistory = ShestakUIChatHistory or {}

local function prnt(frame, message)
	if frame.historyBuffer:PushFront({message = message, r = 1, g = 1, b = 1, extraData = {[1] = "temp", n = 1}, timestamp = GetTime()}) then
		if frame:GetScrollOffset() ~= 0 then
			frame:ScrollUp()
		end
		frame:MarkDisplayDirty()
	end
end

-- Restore saved lines through Blizzard's own Clear and BackFillMessage. Handing the saved table to
-- ReplaceElements made the line list addon-owned, which taints every later AddMessage on that window,
-- e.g. the battleground join/leave summary (issue #8). Keeps the same 5-line margin as t.pushfront.
local function restore(frame, elements)
	frame:Clear()
	local free = frame.historyBuffer:GetMaxNumElements() - 5
	for element = #elements, 1, -1 do
		if free <= 0 then break end
		local e = elements[element]
		if type(e) == "table" and type(e.message) == "string" then
			if e.extraData then
				frame:BackFillMessage(e.message, e.r, e.g, e.b, unpack(e.extraData, 1, e.extraData.n or #e.extraData))
			else
				frame:BackFillMessage(e.message, e.r, e.g, e.b)
			end
			free = free - 1
		end
	end
end

-- Battle.net names in chat lines are Kstrings (|K...|k), and their name links carry a bnetAccountID. Both are only
-- valid for the game session that made them: after a restart the same values belong to other friends, so restored
-- lines showed another friend's name and clicking that name whispered the other friend. So saved lines get the
-- friend's BattleTag as plain text instead, while the values are still valid.
local nameLinks = {BNplayer = true, BNplayerCommunity = true, discorduser = true, discorduserCommunity = true}

local function hasBattleNet(message)
	return message:find("|K", 1, true) or message:find("|HBNplayer", 1, true) or message:find("|Hdiscorduser", 1, true)
end

-- Full BattleTag (Name#1234) for a Kstring or bnetAccountID of the current session, nil if not found
local function battleTag(kstring, id)
	id = tonumber(id)
	if (not id or id == 0) and type(kstring) == "string" and not issecretvalue(kstring) and kstring ~= "" then
		id = BNet_GetBNetIDAccount(kstring)
	end
	local info = id and id ~= 0 and C_BattleNet.GetAccountInfoByID(id)
	local tag = info and info.battleTag
	if type(tag) == "string" and tag ~= "" then return tag end
end

-- Name links lose the link and keep their text, Kstrings become the BattleTag name. names caches lookups while saving;
-- without it (lines saved by an older version, whose values may belong to someone else now) every name becomes UNKNOWN.
local function scrub(message, names)
	message = message:gsub("|H(.-)|h(.-)|h", function(data, text)
		local linkType, name, id = data:match("^([^:]*):?([^:]*):?([^:]*)")
		if nameLinks[linkType] then
			if names and (linkType == "BNplayer" or linkType == "BNplayerCommunity") and name ~= "" and names[name] == nil then
				names[name] = battleTag(name, id) or false
			end
			return text
		end
	end)
	return (message:gsub("|K[^|]*|k", function(kstring)
		local tag
		if names then
			if names[kstring] == nil then
				names[kstring] = battleTag(kstring) or false
			end
			tag = names[kstring]
		end
		return tag and tag:match("^[^#]+") or UNKNOWN
	end))
end

-- Copy of a line with a cleaned message. Keeps the chat type ID (used when chat colors change) and drops the rest of
-- the extra data (access IDs and event arguments, which hold the same session-only values).
local function cleanLine(e, message)
	local typeID = type(e.extraData) == "table" and e.extraData[1]
	return {message = message, r = e.r, g = e.g, b = e.b, timestamp = e.timestamp, extraData = type(typeID) == "number" and {typeID, n = 1} or nil}
end

-- The lines to save for a window. Lines with Battle.net names are saved as cleaned copies; the window keeps its own.
local function linesToSave(frame)
	local saved, names = {}, {}
	for _, e in ipairs(frame.historyBuffer.elements) do
		local message = e.message
		if issecretvalue(message) then
			-- hidden from addons (chat lockdown), so it can't be checked for Battle.net names: not saved
		elseif type(message) == "string" and hasBattleNet(message) then
			saved[#saved + 1] = cleanLine(e, scrub(message, names))
		else
			saved[#saved + 1] = e
		end
	end
	return saved
end

-- Where a window's lines are saved: ChatFrame1-10 by ID, temporary windows (whispers, Pet Battle Log) by name.
-- A Battle.net whisper tab is named by its Kstring, so it's saved by the friend's BattleTag instead (nil if not found).
local function saveKey(frame, chatType, chatTarget)
	if CF[frame] <= Constants.ChatFrameConstants.MaxChatWindows then return CF[frame] end
	if (chatType or frame.chatType) == "BN_WHISPER" then
		local tag = battleTag(chatTarget or frame.chatTarget)
		return tag and "BN:"..tag
	end
	if issecretvalue(frame.name) then return end -- whisper tab opened during chat lockdown: a secret name can't be a key
	return frame.name
end

 -- CircularBuffer bug (feature?) due to modulus usage (CircularBuffer.lua:38,46,123), causing elements to be added at the back when buffer is full, screwing up saved data
function t.pushfront(frame)
	if frame == COMBATLOG then return end -- ensure Combat Log is ignored
	if not hook[frame] then
		hook[frame] = true -- hook only once, hook doesn't go away when temporary frames are closed (11+)
		hooksecurefunc(frame.historyBuffer, "PushFront", function(frame)
			while #frame.elements > frame.maxElements:GetValue() - 5 do -- minimum of 2 less than max is needed, 5 to provide some buffer
				table.remove(frame.elements, 1)
			end
			frame.headIndex:SetValue(#frame.elements)
		end)
	end
end

 -- element fading timestamp comes from GetTime() (ScrollingMessageFrame.lua:583), causing restored elements to effectively not fade if you restart your computer
function t.timestamps(saved)
	local timestamp = GetTime()
	for element = #saved, 1, -1 do
		saved[element].timestamp = timestamp
	end
end

function t.ADDON_LOADED(addon)
	if addon == a then
		DB = ShestakUIChatHistory
		for frame, elements in next, DB do
			if type(elements) ~= "table" then
				DB[frame] = nil -- not a list of chat lines (e.g. saved by another build of this module), drop it instead of stopping here
			elseif type(frame) == "string" and frame:find("|K", 1, true) then
				DB[frame] = nil -- Battle.net whisper tab saved by an older version under its Kstring, which may be another friend now
			else
				for element = #elements, 1, -1 do
					local e = elements[element]
					if type(e) ~= "table" then
						table.remove(elements, element)
					elseif type(e.extraData) == "table" then
						for _, v in next, e.extraData do
							if v == "temp" then table.remove(DB[frame], element) break end -- remove TCFH's entries
							 -- note to authors: passing "temp" in _any_ arg beyond the r,g,b args of AddMessage
							 -- will allow your message to also be removed upon chat restoration, if you so desire
							 -- examples: frame:AddMessage("message",r,g,b,"temp")
							 -- frame:AddMessage("message",r,g,b,chatTypeID,accessID,lineID,"temp")
						end
					end
				end
				for element = 1, #elements do
					local e = elements[element]
					if type(e.message) == "string" and hasBattleNet(e.message) then
						elements[element] = cleanLine(e, scrub(e.message)) -- saved by an older version: its Battle.net names can't be trusted
					end
				end
			end
		end
		hooksecurefunc("FCF_SetWindowName", function(frame)
			local id = frame:GetID()
			CF[frame] = id -- main ChatFrame pointers
			cfid[id] = frame -- access by id, used for /tcfh and ordered iteration of t.missed
		end)
		hooksecurefunc("FCFManager_RegisterDedicatedFrame", function(frame, chatType, chatTarget)
			if CF[frame] > Constants.ChatFrameConstants.MaxChatWindows then
				t.pushfront(frame)
				local saved = DB[saveKey(frame, chatType, chatTarget)]
				if saved then
					t.timestamps(saved)
					restore(frame, saved)
				end
			end
		end) -- restore any history for Pet Combat Log and whispers
		hooksecurefunc("FCFManager_UnregisterDedicatedFrame", function(frame, chatType, chatTarget)
			if CF[frame] > Constants.ChatFrameConstants.MaxChatWindows then
				local key = saveKey(frame, chatType, chatTarget)
				if key then
					DB[key] = linesToSave(frame)
				end
			end
		end) -- save any history for Pet Combat Log and whispers
	end
	f:UnregisterEvent("PLAYER_ENTERING_WORLD")
	f:RegisterEvent("PLAYER_ENTERING_WORLD") -- attempt to ensure TCFH is last to load
	local frames = {GetFramesRegisteredForEvent("PLAYER_LEAVING_WORLD")}
	while frames[1] ~= f do
		frames[1]:UnregisterEvent("PLAYER_LEAVING_WORLD")
		frames[1]:RegisterEvent("PLAYER_LEAVING_WORLD")
		table.remove(frames, 1)
	end -- attempt to ensure TCFH is first to trigger upon UI unload
end

function t.PLAYER_ENTERING_WORLD()
	if t.pew then return end

	for id = #cfid, 1, -1 do
		if cfid[id] ~= COMBATLOG then
			local saved = DB[saveKey(cfid[id])]
			t.pushfront(cfid[id])
			if saved then
				t.timestamps(saved)
			end
			if id <= Constants.ChatFrameConstants.MaxChatWindows and saved and #saved > 0 then
				restore(cfid[id], saved)
			end -- restore any history for ChatFrame1-10 (excluding Combat Log)
			if saved and #saved > 0 then
				prnt(cfid[id], "|cffBCEE68--- "..HISTORY.." ---|r")
			end -- only mark windows that got saved lines back, so empty windows (e.g. a docked damage meter) stay blank
		end
	end
	t.pew = true
end

function t.PLAYER_LEAVING_WORLD()
	for frame in next, CF do
		if frame ~= COMBATLOG then
			local key = saveKey(frame)
			if key then
				DB[key] = linesToSave(frame)
			end
		end
	end -- save any history for all ChatFrames (excluding Combat Log)
end

f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_LEAVING_WORLD")
f:SetScript("OnEvent", function(_, event,...)t[event](...)end)