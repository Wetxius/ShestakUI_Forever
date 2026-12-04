local T, C, L = unpack(ShestakUI)
if C.tooltip.enable ~= true then return end

----------------------------------------------------------------------------------------
--	Multi ItemRefTooltip
----------------------------------------------------------------------------------------
-- ItemRefTooltip itself is left to Blizzard. Replacing or calling its SetHyperlink from an addon
-- taints link clicks, then Blizzard's ItemRefSetHyperlink fails on secret values in instances.
-- When a click replaces the link ItemRefTooltip shows, the previous link moves to an extra tooltip.
local tips = {}
local types = {item = true, enchant = true, spell = true, quest = true, unit = true, talent = true, achievement = true, glyph = true, instancelock = true, currency = true}
local mainLink, mainInfo

local CreateTip = function()
	local num = #tips + 2
	local tip = CreateFrame("GameTooltip", "ItemRefTooltip"..num, UIParent, "GameTooltipTemplate")
	if num == 2 then
		tip:SetPoint("LEFT", ItemRefTooltip, "RIGHT", 3, 0)
	else
		tip:SetPoint("LEFT", "ItemRefTooltip"..num - 1, "RIGHT", 3, 0)
	end
	tip:SetSize(128, 64)
	tip:EnableMouse(true)
	tip:SetMovable(true)
	tip:SetClampedToScreen(true)
	tip:RegisterForDrag("LeftButton")
	tip:SetScript("OnDragStart", function(self) self:StartMoving() end)
	tip:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
	tip.NineSlice:SetAlpha(0)

	local bg = CreateFrame("Frame", nil, tip)
	bg:SetPoint("TOPLEFT")
	bg:SetPoint("BOTTOMRIGHT")
	bg:SetFrameLevel(tip:GetFrameLevel() - 1)
	bg:SetTemplate("Transparent")

	local close = CreateFrame("Button", "ItemRefTooltip"..num.."CloseButton", tip)
	close:SetScript("OnClick", function() HideUIPanel(tip) end)
	T.SkinCloseButton(close)

	table.insert(UISpecialFrames, tip:GetName())

	tips[#tips + 1] = tip

	return tip
end

local FindTip = function(link)
	for _, tip in ipairs(tips) do
		if tip:IsShown() and tip.link == link then
			return tip
		end
	end
end

local GetFreeTip = function()
	for _, tip in ipairs(tips) do
		if not tip:IsShown() then
			return tip
		end
	end

	return CreateTip()
end

local ShowTip = function(tip, link)
	ShowUIPanel(tip)
	if not tip:IsShown() then
		tip:SetOwner(UIParent, "ANCHOR_PRESERVE")
	end
	tip:SetHyperlink(link)
	tip.link = link
end

hooksecurefunc(ItemRefTooltip, "SetHyperlink", function(self, link)
	local oldLink = mainLink
	mainLink, mainInfo = nil, nil
	if not self:IsShown() or T.IsSecretValue(link) then return end
	mainLink, mainInfo = link, self:GetPrimaryTooltipInfo()

	local linkType = strsplit(":", link)
	if not oldLink or oldLink == link or not types[linkType] or InCombatLockdown() or IsModifiedClick() then return end

	-- ItemRefTooltip shows the link now, close its copy in an extra tooltip
	local tip = FindTip(link)
	if tip then
		HideUIPanel(tip)
	end

	-- Keep the link ItemRefTooltip showed before
	if not FindTip(oldLink) then
		ShowTip(GetFreeTip(), oldLink)
	end
end)

-- Forget the link once ItemRefTooltip hides or shows other content
ItemRefTooltip:HookScript("OnHide", function()
	mainLink, mainInfo = nil, nil
end)

-- SetHyperlink replaces the info list before it clears the lines, other content leaves the list in place
ItemRefTooltip:HookScript("OnTooltipCleared", function(self)
	if mainInfo and self:GetPrimaryTooltipInfo() == mainInfo then
		mainLink, mainInfo = nil, nil
	end
end)