local T, C, L = unpack(ShestakUI)
if C.actionbar.enable ~= true then return end

----------------------------------------------------------------------------------------
--	MultiBarRight(by Tukz)
----------------------------------------------------------------------------------------
local bar = CreateFrame("Frame", "Bar4Holder", RightActionBarAnchor)
if C.actionbar.editor then
	T.SetBarSize(bar, C.actionbar.bar4_num, C.actionbar.bar4_row, C.actionbar.bar4_size)
	bar:SetPoint("TOPRIGHT", RightActionBarAnchor, "TOPRIGHT", 0, 0)
else
	bar:SetAllPoints(RightActionBarAnchor)
end
MultiBarRight:SetParent(bar)

bar:RegisterEvent("PLAYER_ENTERING_WORLD")
bar:SetScript("OnEvent", function()
	if C.actionbar.editor then
		T.SetBarButtons(bar, "MultiBarRightButton", C.actionbar.bar4_num, C.actionbar.bar4_row)
		return
	end

	for i = 1, 12 do
		local b = _G["MultiBarRightButton"..i]
		local b2 = _G["MultiBarRightButton"..i-1]
		b:ClearAllPoints()
		if i == 1 then
			b:SetPoint("TOPRIGHT", RightActionBarAnchor, "TOPRIGHT", 0, 0)
		else
			b:SetPoint("TOP", b2, "BOTTOM", 0, -C.actionbar.button_space)
		end
	end
end)

-- Hide bar
if C.actionbar.rightbars < 1 then
	bar:Hide()
end

-- Mouseover bar
if C.actionbar.rightbars_mouseover == true then
	SetupMouseOver("MultiBarRightButton", RightBarMouseOver)
end

if C.actionbar.editor and C.actionbar.bar4_mouseover then
	SetupMouseOver("MultiBarRightButton", Bar4MouseOver, bar)
end