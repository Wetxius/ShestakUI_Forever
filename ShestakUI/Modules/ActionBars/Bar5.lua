local T, C, L = unpack(ShestakUI)
if C.actionbar.enable ~= true then return end

----------------------------------------------------------------------------------------
--	MultiBarBottomRight(by Tukz)
----------------------------------------------------------------------------------------
local bar = CreateFrame("Frame", "Bar5Holder", T_PetBattleFrameHider)
if C.actionbar.split_bars == true then
	bar:SetAllPoints(SplitBarLeft)
else
	if C.actionbar.editor then
		T.SetBarSize(bar, C.actionbar.bar5_num, C.actionbar.bar5_row, C.actionbar.bar5_size)
		bar:SetPoint("BOTTOMLEFT", Bar2Holder, "TOPLEFT", 0, C.actionbar.button_space)
	else
		bar:SetAllPoints(ActionBarAnchor)
	end
end
MultiBarBottomRight:SetParent(bar)
bar:SetFrameStrata("LOW")

bar:RegisterEvent("PLAYER_ENTERING_WORLD")
bar:SetScript("OnEvent", function()
	if C.actionbar.editor and C.actionbar.split_bars ~= true then
		T.SetBarButtons(bar, "MultiBarBottomRightButton", C.actionbar.bar5_num, C.actionbar.bar5_row)
		return
	end

	for i = 1, 12 do
		local b = _G["MultiBarBottomRightButton"..i]
		local b2 = _G["MultiBarBottomRightButton"..i-1]
		b:ClearAllPoints()
		if C.actionbar.split_bars == true then
			if i == 1 then
				b:SetPoint("TOPLEFT", SplitBarLeft, "TOPLEFT", 0, 0)
			elseif i == 4 then
				b:SetPoint("BOTTOMLEFT", SplitBarLeft, "BOTTOMLEFT", 0, 0)
			elseif i == 7 then
				b:SetPoint("TOPLEFT", SplitBarRight, "TOPLEFT", C.actionbar.button_space, 0)
			elseif i == 10 then
				b:SetPoint("BOTTOMLEFT", SplitBarRight, "BOTTOMLEFT", C.actionbar.button_space, 0)
			else
				b:SetPoint("LEFT", b2, "RIGHT", C.actionbar.button_space, 0)
			end
		else
			if i == 1 then
				b:SetPoint("TOPLEFT", Bar1Holder, 0, 0)
			else
				b:SetPoint("LEFT", b2, "RIGHT", T.Scale(C.actionbar.button_space), 0)
			end
		end
	end
end)

-- Hide bar
if C.actionbar.bottombars < 3 then
	bar:Hide()
end

-- Mouseover bar
if C.actionbar.bottombars_mouseover then
	SetupMouseOver("MultiBarBottomRightButton", BottomBarMouseOver)
end

if C.actionbar.editor and C.actionbar.bar5_mouseover then
	SetupMouseOver("MultiBarBottomRightButton", Bar5MouseOver, bar)
end