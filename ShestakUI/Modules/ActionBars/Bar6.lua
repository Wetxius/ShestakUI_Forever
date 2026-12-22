local T, C, L, _ = unpack(ShestakUI)
if C.actionbar.enable ~= true then return end

----------------------------------------------------------------------------------------
--	MultiBar5
----------------------------------------------------------------------------------------
local bar = CreateFrame("Frame", "Bar6Holder", UIParent)
if C.actionbar.editor then
	T.SetBarSize(bar, C.actionbar.bar6_num, C.actionbar.bar6_row, C.actionbar.bar6_size)
	bar:SetPoint("TOPRIGHT", RightActionBarAnchor, "TOPRIGHT", -2 * (C.actionbar.bar6_size + C.actionbar.button_space) , 0)
else
	bar:SetAllPoints(RightActionBarAnchor)
end
MultiBar5:SetParent(bar)

bar:RegisterEvent("PLAYER_ENTERING_WORLD")
bar:SetScript("OnEvent", function()
	if C.actionbar.editor then
		T.SetBarButtons(bar, "MultiBar5Button", C.actionbar.bar6_num, C.actionbar.bar6_row)
		return
	end

	for i = 1, 12 do
		local b = _G["MultiBar5Button"..i]
		local b2 = _G["MultiBar5Button"..i-1]
		b:ClearAllPoints()
		if i == 1 then
			b:SetPoint("TOPLEFT", RightActionBarAnchor, "TOPLEFT", 0, 0)
		else
			b:SetPoint("TOP", b2, "BOTTOM", 0, -C.actionbar.button_space)
		end
	end
end)

-- Hide bar
if C.actionbar.rightbars < 3 then
	bar:Hide()
end

-- Mouseover bar
if C.actionbar.rightbars_mouseover then
	SetupMouseOver("MultiBar5Button", RightBarMouseOver)
end

if C.actionbar.editor and C.actionbar.bar6_mouseover then
	SetupMouseOver("MultiBar5Button", Bar6MouseOver, bar)
end