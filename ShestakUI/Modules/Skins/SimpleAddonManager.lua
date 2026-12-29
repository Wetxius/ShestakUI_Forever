local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.simple_addon_manager ~= true then return end

----------------------------------------------------------------------------------------
--	Simple Addon Manager skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("SimpleAddonManager") then return end

	local SAM = SimpleAddonManager
	T.SkinFrame(SAM)

	SAM_ADDON_LIST_TOOLTIP.NineSlice:SetAlpha(0)
	SAM_ADDON_LIST_TOOLTIP:CreateBackdrop("Transparent")
	SAM_ADDON_LIST_TOOLTIP.backdrop:SetAllPoints()

	-- Menus
	for i = 1, 3 do
		for _, name in next, {"Backdrop", "MenuBackdrop"} do
			local menu = _G["ElioteDDM_DropDownList"..i..name]
			if menu then
				menu:SetTemplate("Transparent")
			end
		end
	end

	local function SkinSquareButton(button)
		button:SetNormalTexture(0)
		button:SetPushedTexture(0)
		button:SetDisabledTexture(0)
		button:CreateBackdrop("Overlay")
		button.backdrop:SetPoint("TOPLEFT", 4, -4)
		button.backdrop:SetPoint("BOTTOMRIGHT", -4, 4)
		button:StyleButton(nil, 5)
	end

	-- Rows are added when the window grows
	local function SkinRows(scrollFrame)
		local added
		for _, row in next, scrollFrame.buttons do
			if not row.isSkinned then
				local checkBox = row.EnabledButton
				T.SkinCheckBox(checkBox)
				checkBox.CheckedTexture = checkBox:GetCheckedTexture() -- colored for addons that are not enabled on all characters

				if row.ExpandOrCollapseButton then
					T.SkinExpandOrCollapse(row.ExpandOrCollapseButton)
				end

				row.isSkinned = true
				added = true
			end
		end

		if added then
			scrollFrame.update()
		end
	end

	-- The rest of the window is created when it is opened for the first time
	hooksecurefunc(SAM, "Initialize", function()
		if SAM.isSkinned then return end
		SAM.isSkinned = true

		T.SkinDropDownBox(SAM.CharacterDropDown)
		T.SkinEditBox(SAM.SearchBox, nil, 18)
		SAM.SetsButton:SkinButton()

		SkinSquareButton(SAM.ConfigButton)
		SkinSquareButton(SAM.CategoryButton)
		SkinSquareButton(SAM.ResultOptionsButton)

		SAM.OkButton:SkinButton()
		SAM.OkButton:SetSize(98, 22)
		SAM.OkButton:SetPoint("TOPRIGHT", SAM.CancelButton, "TOPLEFT", -3, 0)
		SAM.CancelButton:SkinButton()
		SAM.CancelButton:SetSize(98, 22)
		SAM.EnableAllButton:SkinButton()
		SAM.EnableAllButton:SetSize(118, 22)
		SAM.DisableAllButton:SkinButton()
		SAM.DisableAllButton:SetSize(118, 22)
		SAM.DisableAllButton:SetPoint("TOPLEFT", SAM.EnableAllButton, "TOPRIGHT", 3, 0)

		local categories = SAM.CategoryFrame
		categories.NewButton:SkinButton()
		categories.SelectAllButton:SkinButton()
		categories.ClearSelectionButton:SkinButton()

		for _, scrollFrame in next, {SAM.AddonListFrame.ScrollFrame, categories.ScrollFrame} do
			T.SkinScrollBar(scrollFrame.ScrollBar)
			hooksecurefunc(scrollFrame, "update", function()
				SkinRows(scrollFrame)
			end)
		end

		-- The category list can be measured before it has its width, then it starts in the middle of the window
		hooksecurefunc(SAM, "SetCategoryVisibility", function(_, show)
			if show then
				categories.ScrollFrame.scrollChild:SetWidth(categories.ScrollFrame:GetWidth())
			end
		end)
	end)
end)
