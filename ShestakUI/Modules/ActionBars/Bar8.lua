local T, C, L = unpack(ShestakUI)
if C.actionbar.enable ~= true then return end

----------------------------------------------------------------------------------------
--	MultiBar7
----------------------------------------------------------------------------------------
local bar = CreateFrame("Frame", "Bar8Holder", UIParent)
T.SetBarSize(bar, C.actionbar.bar8_num, C.actionbar.bar8_row, C.actionbar.bar8_size)
bar:SetPoint("BOTTOM", Bar7Holder or ActionBarAnchor, "TOP", 0, 3)
MultiBar7:SetParent(bar)

bar:RegisterEvent("PLAYER_ENTERING_WORLD")
bar:SetScript("OnEvent", function()
	T.SetBarButtons(bar, "MultiBar7Button", C.actionbar.bar8_num, C.actionbar.bar8_row)
end)

-- Hide bar
if not C.actionbar.bar8_enable then
	bar:Hide()
end

-- Mouseover bar
if C.actionbar.bar8_mouseover then
	SetupMouseOver("MultiBar7Button", Bar8MouseOver, bar)
end