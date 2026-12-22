local T, C, L = unpack(ShestakUI)
if C.actionbar.enable ~= true then return end

----------------------------------------------------------------------------------------
--	MultiBarBottomLeft(by Tukz)
----------------------------------------------------------------------------------------
local bar = CreateFrame("Frame", "Bar2Holder", ActionBarAnchor)
if C.actionbar.editor then
	T.SetBarSize(bar, C.actionbar.bar2_num, C.actionbar.bar2_row, C.actionbar.bar2_size)
	bar:SetPoint("BOTTOMLEFT", Bar1Holder, "TOPLEFT", 0, C.actionbar.button_space)
else
	bar:SetAllPoints(ActionBarAnchor)
end
MultiBarBottomLeft:SetParent(bar)

bar:RegisterEvent("PLAYER_ENTERING_WORLD")
bar:SetScript("OnEvent", function()
	if C.actionbar.editor then
		T.SetBarButtons(bar, "MultiBarBottomLeftButton", C.actionbar.bar2_num, C.actionbar.bar2_row)
		return
	end

	for i = 1, 12 do
		local b = _G["MultiBarBottomLeftButton"..i]
		local b2 = _G["MultiBarBottomLeftButton"..i-1]
		b:ClearAllPoints()
		if i == 1 then
			b:SetPoint("BOTTOM", ActionButton1, "TOP", 0, C.actionbar.button_space)
		else
			b:SetPoint("LEFT", b2, "RIGHT", T.Scale(C.actionbar.button_space), 0)
		end
	end
end)

-- Hide bar
if C.actionbar.bottombars == 1 then
	bar:Hide()
end

-- Mouseover bar
if C.actionbar.bottombars_mouseover then
	SetupMouseOver("MultiBarBottomLeftButton", BottomBarMouseOver)
end

if C.actionbar.editor and C.actionbar.bar2_mouseover then
	SetupMouseOver("MultiBarBottomLeftButton", Bar2MouseOver, bar)
end