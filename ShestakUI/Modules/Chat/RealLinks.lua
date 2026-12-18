local T, C, L = unpack(ShestakUI)
if C.chat.enable ~= true then return end

----------------------------------------------------------------------------------------
--	Colors links in Battle.net whispers(RealLinks by p3lim)
----------------------------------------------------------------------------------------
local function GetLinkColor(data)
	local type, arg1, arg2, arg3 = string.split(":", data)
	if type == "item" then
		local _, _, quality = C_Item.GetItemInfo(arg1)
		if quality then
			local _, _, _, color = C_Item.GetItemQualityColor(quality)
			return "|c"..color
		else
			-- Not cached yet: leave this link uncolored and ask for the data so the next link is colored.
			-- (Replaying the event later ran Blizzard's chat handler from addon code and dropped arguments.)
			local itemID = tonumber(arg1)
			if itemID then
				C_Item.RequestLoadItemDataByID(itemID)
			end
			return nil
		end
	elseif type == "quest" then
		if arg2 then
			local color = GetQuestDifficultyColor(arg2)
			return format("|cff%2x%2x%2x", color.r * 255, color.g * 255, color.b * 255)
		else
			return "|cffffd100"
		end
	elseif type == "currency" then
		local link = C_CurrencyInfo.GetCurrencyLink(arg1)
		if link then
			return strsub(link, 1, 10) -- "|cffRRGGBB"
		else
			return "|cffffffff"
		end
	elseif type == "battlepet" then
		if arg3 ~= -1 then
			local _, _, _, color = C_Item.GetItemQualityColor(arg3)
			return "|c"..color
		else
			return "|cffffd200"
		end
	elseif type == "garrfollower" then
		local _, _, _, color = C_Item.GetItemQualityColor(arg2)
		return "|c"..color
	elseif type == "spell" then
		return "|cff71d5ff"
	elseif type == "achievement" or type == "garrmission" then
		return "|cffffff00"
	elseif type == "trade" or type == "enchant" then
		return "|cffffd000"
	elseif type == "instancelock" then
		return "|cffff8000"
	elseif type == "glyph" or type == "journal" then
		return "|cff66bbff"
	elseif type == "talent" or type == "battlePetAbil" or type == "garrfollowerability" then
		return "|cff4e96f7"
	elseif type == "levelup" then
		return "|cffff4e00"
	else
		return "|cffffff00"
	end
end

local function MessageFilter(_, _, message, ...)
	for link, data in gmatch(message, "(|H(.-)|h.-|h)") do
		local color = GetLinkColor(data)
		if color then
			-- Escape the link data, it is used as a pattern (item links can hold "-" and other magic characters)
			local matchLink = "|H"..data:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0").."|h.-|h"
			message = gsub(message, matchLink, (color..link.."|r"):gsub("%%", "%%%%"), 1)
		end
	end

	return false, message, ...
end

ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_BN_WHISPER", MessageFilter)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_BN_WHISPER_INFORM", MessageFilter)