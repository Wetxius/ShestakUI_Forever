local T, C, L = unpack(ShestakUI)
if C.actionbar.enable ~= true then return end

----------------------------------------------------------------------------------------
--	MultiBar6
----------------------------------------------------------------------------------------
local bar = CreateFrame("Frame", "Bar7Holder", UIParent)
T.SetBarSize(bar, C.actionbar.bar7_num, C.actionbar.bar7_row, C.actionbar.bar7_size)
bar:SetPoint("BOTTOM", ActionBarAnchor, "TOP", 0, 3)
MultiBar6:SetParent(bar)

bar:RegisterEvent("PLAYER_ENTERING_WORLD")
bar:SetScript("OnEvent", function()
	T.SetBarButtons(bar, "MultiBar6Button", C.actionbar.bar7_num, C.actionbar.bar7_row)
end)

-- Hide bar
if not C.actionbar.bar7_enable then
	bar:Hide()
end

-- Mouseover bar
if C.actionbar.bar7_mouseover then
	SetupMouseOver("MultiBar6Button", Bar7MouseOver, bar)
end