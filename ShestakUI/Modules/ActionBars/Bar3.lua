local T, C, L = unpack(ShestakUI)
if C.actionbar.enable ~= true then return end

----------------------------------------------------------------------------------------
--	MultiBarLeft(by Tukz)
----------------------------------------------------------------------------------------
local bar = CreateFrame("Frame", "Bar3Holder", RightActionBarAnchor)
if C.actionbar.editor then
	T.SetBarSize(bar, C.actionbar.bar3_num, C.actionbar.bar3_row, C.actionbar.bar3_size)
	bar:SetPoint("TOPRIGHT", RightActionBarAnchor, "TOPRIGHT", -(C.actionbar.bar3_size + C.actionbar.button_space) , 0)
else
	bar:SetAllPoints(RightActionBarAnchor)
end
MultiBarLeft:SetParent(bar)

bar:RegisterEvent("PLAYER_ENTERING_WORLD")
bar:SetScript("OnEvent", function()
	if C.actionbar.editor then
		T.SetBarButtons(bar, "MultiBarLeftButton", C.actionbar.bar3_num, C.actionbar.bar3_row)
		return
	end

	for i = 1, 12 do
		local b = _G["MultiBarLeftButton"..i]
		local b2 = _G["MultiBarLeftButton"..i-1]
		b:ClearAllPoints()
		if i == 1 then
			if C.actionbar.rightbars == 3 then
				b:SetPoint("TOP", RightActionBarAnchor, "TOP", 0, 0)
			else
				b:SetPoint("TOPLEFT", RightActionBarAnchor, "TOPLEFT", 0, 0)
			end
		else
			b:SetPoint("TOP", b2, "BOTTOM", 0, -C.actionbar.button_space)
		end
	end
end)

-- Hide bar
if C.actionbar.rightbars < 2 then
	bar:Hide()
end

-- Mouseover bar
if C.actionbar.rightbars_mouseover == true then
	SetupMouseOver("MultiBarLeftButton", RightBarMouseOver)
end

if C.actionbar.editor and C.actionbar.bar3_mouseover then
	SetupMouseOver("MultiBarLeftButton", Bar3MouseOver, bar)
end