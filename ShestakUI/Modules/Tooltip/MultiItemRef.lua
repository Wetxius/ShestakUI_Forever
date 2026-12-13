local T, C, L = unpack(ShestakUI)
if C.tooltip.enable ~= true then return end

----------------------------------------------------------------------------------------
--	Multi ItemRefTooltip
----------------------------------------------------------------------------------------
-- ItemRefTooltip itself is left to Blizzard. Replacing or calling its SetHyperlink from an addon
-- taints link clicks, then Blizzard's ItemRefSetHyperlink fails on secret values in instances.
-- Blizzard always shows the clicked link in ItemRefTooltip. The link it showed before moves to an
-- extra tooltip in the same place and ItemRefTooltip moves to the first free place, so tooltips
-- stay in click order (1-2-3) from where ItemRefTooltip was. Only ItemRefTooltip's position changes.
local tips = {}
local types = {item = true, enchant = true, spell = true, quest = true, unit = true, talent = true, achievement = true, glyph = true, instancelock = true, currency = true}
local places = {}	-- Shown tooltips from left to right, false where one was closed since the last click
local home = {point = "BOTTOM", relativePoint = "BOTTOM", x = 0, y = 80}	-- Where the first tooltip goes
local moved		-- ItemRefTooltip is placed next to another tooltip instead of at home
local mainLink, mainInfo

local IsOwnTip = function(frame)
	if frame == ItemRefTooltip then return true end
	for _, tip in ipairs(tips) do
		if frame == tip then return true end
	end
end

-- Remember where a tooltip sits as the place for the first tooltip
local SaveHome = function(frame)
	local num = frame:GetNumPoints()
	if T.IsSecretValue(num) or num ~= 1 then return end
	local point, relativeTo, relativePoint, x, y = frame:GetPoint(1)
	if T.IsSecretValue(point) or T.IsSecretValue(relativeTo) or T.IsSecretValue(relativePoint) or T.IsSecretValue(x) or T.IsSecretValue(y) then return end
	if relativeTo and IsOwnTip(relativeTo) then return end
	home.point, home.relativeTo, home.relativePoint, home.x, home.y = point, relativeTo, relativePoint, x, y
end

local PlaceHome = function(frame)
	frame:ClearAllPoints()
	frame:SetPoint(home.point, home.relativeTo or UIParent, home.relativePoint, home.x, home.y)
end

local IndexOf = function(frame)
	for i, place in ipairs(places) do
		if place == frame then
			return i
		end
	end
end

-- First free place, or a new one on the right
local AddPlace = function(frame)
	for i, place in ipairs(places) do
		if not place then
			places[i] = frame
			return
		end
	end
	places[#places + 1] = frame
end

-- Shown tooltips in place order
local Shown = function()
	local shown = {}
	for _, place in ipairs(places) do
		if place and place:IsShown() then
			shown[#shown + 1] = place
		end
	end
	return shown
end

-- A closed tooltip leaves its place free for the next link, the others stay where they are
local FreePlace = function(frame)
	for i, place in ipairs(places) do
		if place == frame then
			places[i] = false
		end
	end
	if #Shown() == 0 then
		places = {}
		if moved and not ItemRefTooltip:IsShown() then
			PlaceHome(ItemRefTooltip)
			moved = nil
		end
	end
end

local Layout = function()
	while #places > 0 and not places[#places] do
		places[#places] = nil
	end
	local shown = Shown()
	if #shown == 0 then return end

	-- Clear first, so no tooltip stays anchored to one placed after it
	for i = 2, #shown do
		shown[i]:ClearAllPoints()
	end
	if shown[1] ~= ItemRefTooltip or moved then
		PlaceHome(shown[1])
	end
	if shown[1] == ItemRefTooltip then
		moved = nil
	end
	for i = 2, #shown do
		shown[i]:SetPoint("LEFT", shown[i - 1], "RIGHT", 3, 0)
		if shown[i] == ItemRefTooltip then
			moved = true
		end
	end
end

local CreateTip = function()
	local num = #tips + 2
	local tip = CreateFrame("GameTooltip", "ItemRefTooltip"..num, UIParent, "GameTooltipTemplate")
	tip:SetSize(128, 64)
	tip:EnableMouse(true)
	tip:SetMovable(true)
	tip:SetClampedToScreen(true)
	tip:RegisterForDrag("LeftButton")
	tip:SetScript("OnDragStart", function(self) self:StartMoving() end)
	tip:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if Shown()[1] == self then
			SaveHome(self)
		end
	end)
	tip:HookScript("OnHide", function(self)
		self.link = nil
		FreePlace(self)
	end)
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
	if oldLink == link then return end

	-- ItemRefTooltip's own place, also after it was dragged
	if not moved then
		SaveHome(self)
	end

	local index = IndexOf(self)
	local multi = types[strsplit(":", link)] and not InCombatLockdown() and not IsModifiedClick()

	-- Keep the link ItemRefTooltip showed before in its place
	if multi and index and oldLink and types[strsplit(":", oldLink)] then
		local tip = GetFreeTip()
		ShowTip(tip, oldLink)
		places[index] = tip
		index = nil
	end

	-- The clicked link is already open in an extra tooltip, ItemRefTooltip takes its place
	local tip = multi and FindTip(link)
	if tip then
		local tipIndex = IndexOf(tip)
		HideUIPanel(tip)
		if not index and tipIndex then
			places[tipIndex] = self
			index = tipIndex
		end
	end

	if not index then
		AddPlace(self)
	end
	Layout()
end)

-- Forget the link once ItemRefTooltip hides or shows other content
ItemRefTooltip:HookScript("OnHide", function(self)
	mainLink, mainInfo = nil, nil
	FreePlace(self)
end)

-- SetHyperlink replaces the info list before it clears the lines, other content leaves the list in place
ItemRefTooltip:HookScript("OnTooltipCleared", function(self)
	if mainInfo and self:GetPrimaryTooltipInfo() == mainInfo then
		mainLink, mainInfo = nil, nil
		FreePlace(self)
	end
end)

-- Dragging ItemRefTooltip while it is the first tooltip moves the place of the first tooltip
ItemRefTooltip:HookScript("OnDragStop", function(self)
	if not moved then
		SaveHome(self)
	end
end)

-- Leave ItemRefTooltip at its own place when the game saves its position
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGOUT")
frame:SetScript("OnEvent", function()
	if moved then
		PlaceHome(ItemRefTooltip)
		moved = nil
	end
end)