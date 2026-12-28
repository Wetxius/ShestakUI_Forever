local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true then return end

----------------------------------------------------------------------------------------
--	Character skin
----------------------------------------------------------------------------------------
local function LoadSkin()
	local frame = CharacterFrame
	T.SkinFrame(frame)

	for _, tab in next, _G.CharacterFrame.ModeTabs.Tabs do
		T.SkinSideTabs(tab)
	end

	for i = 1, 4 do
		local tab = _G["PaperDollSidebarTab"..i]
		for _, region in next, { tab:GetRegions() } do
			if region ~= tab.Icon and region:IsObjectType("Texture") then
				region:SetTexture()
			end
		end

		tab.Icon:SetSize(32, 32)
		tab:CreateBackdrop("Overlay")
		tab.backdrop:SetOutside(tab.Icon)
		tab:StyleButton(5, 5)
		tab.checked:SetColorTexture(1, 0.82, 0, 0.3)
	end

	CharacterFrameLeftPaneHost:SetAlpha(0)
	CharacterFrameRightPaneHost:SetAlpha(0)

	local charframe = {
		CharacterFrameInsetRight,
		PaperDollSidebarTabs,
		PaperDollFrame.EquipmentManagerPane,
		PaperDollFrame.TitleManagerPane,
		PaperDollFrame.TopBackgroundStripHost,
		CharacterStatsPaneScrollBox,
		CharacterStatsPanePetScrollBox
	}

	for i = 1, #charframe do
		local button = charframe[i]
		if button then
			button:StripTextures()
		end
	end

	local scrollbars = {
		CharacterStatsPaneScrollBox.ScrollBar,
		CharacterStatsPanePetScrollBox.ScrollBar,
		PaperDollFrame.EquipmentManagerPane.ScrollBar,
		PaperDollFrame.TitleManagerPane.ScrollBar,
		ReputationFrame.ScrollBar,
		ReputationFrame.ReputationDetailFrame.DescriptionScrollBar,
		SkillsFrame.ScrollBar,
		SkillsFrame.SkillDetailFrame.DescriptionScrollBar,
		TokenFrame.ScrollBar,
		TokenDetailFrame.DescriptionScrollBar,
		StatisticsFrame.ScrollBar,
		PVPRankFrame.DetailFrame.DescriptionScrollBar
	}

	for i = 1, #scrollbars do
		local scrollbar = scrollbars[i]
		if scrollbar then
			T.SkinScrollBar(scrollbar, true)
		end
	end

	local checkboxes = {
		ReputationFrame.ReputationDetailFrame.AtWarCheckbox,
		ReputationFrame.ReputationDetailFrame.MakeInactiveCheckbox,
		ReputationFrame.ReputationDetailFrame.WatchFactionCheckbox,
		TokenDetailFrame.InactiveCheckbox,
		TokenDetailFrame.BackpackCheckbox
	}

	for i = 1, #checkboxes do
		local checkbox = checkboxes[i]
		if checkbox then
			T.SkinCheckBox(checkbox)
		end
	end

	PaperDollFrameEquipSet:SkinButton()
	PaperDollFrameSaveSet:SkinButton()
	PaperDollFrameNewSet:SkinButton()
	PaperDollFrameNewSet.StateTexture:SetAlpha(0)

	T.SkinIconSelectionFrame(GearManagerPopupFrame)

	local function updateToggleCollapse(button)
		if button:GetHeader():IsCollapsed() then
			button.bg.plus:Show()
		else
			button.bg.plus:Hide()
		end
	end

	for _, pane in next, {CharacterStatsPaneScrollBox, CharacterStatsPanePetScrollBox} do
		hooksecurefunc(pane.ScrollBox, "Update", function(frame)
			for _, child in next, {frame.ScrollTarget:GetChildren()} do
				if child and not child.isSkinned then
					if child.Title then
						child:CreateBackdrop("Overlay")
						child.backdrop:SetPoint("TOPLEFT", child, 3, -6)
						child.backdrop:SetPoint("BOTTOMRIGHT", child, -2, 6)
						child.Background:SetAlpha(0)
					end

					child.isSkinned = true
				end
			end
		end)
	end

	-- Titles
	hooksecurefunc(PaperDollFrame.TitleManagerPane.ScrollBox, "Update", function(frame)
		for _, child in next, {frame.ScrollTarget:GetChildren()} do
			if child.Stripe and not child.isSkinned then
				child.Stripe:SetAlpha(0)
				child.SelectedBar:SetColorTexture(1, 0.82, 0, 0.3)
				child.SelectedBar:SetDrawLayer("BACKGROUND")
				child.SelectedBar:SetAlpha(1)
				child:GetHighlightTexture():SetColorTexture(1, 1, 1, 0.3)

				child.isSkinned = true
			end
		end
	end)

	local frames = {
		ReputationFrame,
		TokenFrame,
		SkillsFrame,
		StatisticsFrame
	}

	for i = 1, #frames do
		local scrollBox = frames[i].ScrollBox
		for _, child in next, { scrollBox:GetChildren() } do
			child:StripTextures()
		end
		hooksecurefunc(scrollBox, "Update", function(frame)
			for _, child in next, {frame.ScrollTarget:GetChildren()} do
				if child and not child.isSkinned then
					if child.StateIcon then
						child:DisableDrawLayer("BACKGROUND")
						child:CreateBackdrop("Overlay")
						child.backdrop:SetPoint("TOPLEFT", child, 3, -2)
						child.backdrop:SetPoint("BOTTOMRIGHT", child, -1, 2)
					end

					local bar = child.Content and (child.Content.ReputationBar or child.Content.SkillsBar)
					if bar then
						bar:DisableDrawLayer("BACKGROUND")
						-- if not bar.backdrop then
							-- bar:CreateBackdrop("Overlay")
							-- bar.backdrop:SetInside(nil, 4, 6) -- weird scale
						-- end
					end

					if child.ToggleCollapseButton then
						child.ToggleCollapseButton:GetNormalTexture():SetAlpha(0)
						child.ToggleCollapseButton:GetPushedTexture():SetAlpha(0)
						T.SkinExpandOrCollapse(child.ToggleCollapseButton)
						updateToggleCollapse(child.ToggleCollapseButton)
						hooksecurefunc(child.ToggleCollapseButton, "RefreshIcon", updateToggleCollapse)
					end

					child.isSkinned = true
				end
			end
		end)
	end

	for _, bar in next, {ReputationFrame.ReputationDetailFrame.StandingBar, SkillsFrame.SkillDetailFrame.RankBar, PetPaperDollFrameExpBar} do
		bar:DisableDrawLayer("BACKGROUND")
		bar:CreateBackdrop("Overlay")
		bar.backdrop:SetInside(nil, 4, 6)
	end

	-- EquipmentFlyout
	EquipmentFlyoutFrameHighlight:Kill()
	EquipmentFlyoutFrame.NavigationFrame:StripTextures()
	EquipmentFlyoutFrame.NavigationFrame.BottomBackground:Hide()
	EquipmentFlyoutFrame.NavigationFrame:SetTemplate("Transparent")
	EquipmentFlyoutFrame.NavigationFrame:SetPoint("TOPLEFT", EquipmentFlyoutFrameButtons, "BOTTOMLEFT", 3, -1)
	EquipmentFlyoutFrame.NavigationFrame:SetPoint("TOPRIGHT", EquipmentFlyoutFrameButtons, "BOTTOMRIGHT", 0, -1)
	T.SkinNextPrevButton(EquipmentFlyoutFrame.NavigationFrame.PrevButton)
	T.SkinNextPrevButton(EquipmentFlyoutFrame.NavigationFrame.NextButton)

	local function SkinItemFlyouts()
		EquipmentFlyoutFrameButtons:StripTextures()

		for i = 1, 23 do
			local button = _G["EquipmentFlyoutFrameButton"..i]
			if button and not button.styled then
				button:StyleButton()
				button.IconBorder:SetAlpha(0)
				button:SetNormalTexture(0)
				button:SetTemplate("Default")

				local icon = _G["EquipmentFlyoutFrameButton"..i.."IconTexture"]
				icon:CropIcon()

				button.styled = true
			end
		end
	end

	-- Swap item flyout frame (shown when holding alt over a slot)
	EquipmentFlyoutFrame:HookScript("OnShow", SkinItemFlyouts)
	hooksecurefunc("EquipmentFlyout_Show", SkinItemFlyouts)

	-- CharacterModelScene
	CharacterModelScene.BackgroundOverlay:SetColorTexture(0.01, 0.01, 0.01, 0.5)
	CharacterModelScene:CreateBackdrop("Default")
	CharacterModelScene:ClearAllPoints()
	CharacterModelScene:SetPoint("TOPLEFT", CharacterFrame.LeftPaneHost, 70, -42)
	CharacterModelScene:SetPoint("BOTTOMRIGHT", CharacterFrame.LeftPaneHost, -66, 62)

	CharacterModelScene.BackgroundOverlay:SetInside(CharacterModelScene.backdrop)

	T.SkinNextPrevButton(CharacterFrameRightPaneToggleButton)
	T.SkinModelControl(CharacterModelScene)

	-- Unit Background Texture
	local BackgroundTopLeft, BackgroundTopRight, BackgroundBotLeft, BackgroundBotRight = CharacterModelScene.BackgroundTopLeft, CharacterModelScene.BackgroundTopRight, CharacterModelScene.BackgroundBotLeft, CharacterModelScene.BackgroundBotRight
	BackgroundTopLeft:SetPoint("BOTTOMRIGHT", CharacterModelScene, "BOTTOMRIGHT", -25, 54)
	BackgroundTopRight:SetWidth(25)
	BackgroundTopRight:SetPoint("BOTTOMRIGHT", CharacterModelScene, "BOTTOMRIGHT", 0, 54)
	BackgroundBotLeft:SetHeight(54)
	BackgroundBotLeft:SetPoint("BOTTOMRIGHT", CharacterModelScene, "BOTTOMRIGHT", -25, 0)
	BackgroundBotRight:SetSize(25, 54)

	for _, slot in next, { _G.PaperDollItemsFrame:GetChildren() } do
		if slot:IsObjectType("Button") or slot:IsObjectType("ItemButton") then
			-- slot:StripTextures()
			slot:SetTemplate("Default")
			slot:StyleButton()
			slot:SetNormalTexture(0)
			if slot.BorderFrame then slot.BorderFrame:SetAlpha(0) end

			slot.icon:CropIcon()

			slot.SetHighlightTexture = T.dummy
			slot:GetHighlightTexture().SetAllPoints = T.dummy

			T.SkinIconBorder(slot.IconBorder, slot)

			if slot.ignoreTexture then
				slot.ignoreTexture:SetTexture([[Interface\PaperDollInfoFrame\UI-GearManager-LeaveItem-Transparent]])
			end

			if slot == CharacterAmmoSlot then
				select(13, CharacterAmmoSlot:GetRegions()):Hide()
			end
		end
	end

	-- Arrows next to the slots
	local arrows = {
		LEFT = "Interface\\Buttons\\UI-SpellbookIcon-PrevPage-Up",
		RIGHT = "Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up",
		UP = "Interface\\ChatFrame\\UI-ChatIcon-ScrollUp-Up",
		DOWN = "Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up"
	}
	local opposite = {LEFT = "RIGHT", RIGHT = "LEFT", UP = "DOWN", DOWN = "UP"}

	local function SkinPopoutButton(button)
		local direction = button:GetParent().flyoutDirection or "RIGHT"

		if not button.arrow then
			button:GetNormalTexture():SetAlpha(0)
			button:GetPushedTexture():SetAlpha(0)
			button:GetHighlightTexture():SetAlpha(0)

			button:CreateBackdrop("Overlay")
			button.backdrop:SetAllPoints()

			button.arrow = button:CreateTexture(nil, "ARTWORK")
			button.arrow:SetPoint("CENTER")
			button.arrow:SetSize(10, 10)
			button.arrow:SetTexCoord(0.3, 0.29, 0.3, 0.81, 0.65, 0.29, 0.65, 0.81)

			local highlight = button:CreateTexture(nil, "HIGHLIGHT")
			highlight:SetInside()
			highlight:SetColorTexture(1, 1, 1, 0.3)
		end

		if direction == "UP" or direction == "DOWN" then
			button:SetSize(37, 14)
		else
			button:SetSize(14, 37)
		end

		button.arrow:SetTexture(arrows[button.flyoutLocked and opposite[direction] or direction])
	end

	for _, slot in next, {_G.PaperDollItemsFrame:GetChildren()} do
		if slot.popoutButton then
			SkinPopoutButton(slot.popoutButton)
		end
	end
	hooksecurefunc("EquipmentFlyoutPopoutButton_RefreshVisualState", SkinPopoutButton)

	-- Equipement Manager
	hooksecurefunc(_G.PaperDollFrame.EquipmentManagerPane.ScrollBox, "Update", function(frame)
		for _, child in next, {frame.ScrollTarget:GetChildren()} do
			if child.icon and not child.isSkinned then
				for _, region in next, { child:GetRegions() } do -- the card background and the icon frame are unnamed
					local atlas = region:IsObjectType("Texture") and region:GetAtlas()
					if atlas == "UI-Character-Info-OutfitCard" or atlas == "UI-Character-Info-OutfitIcon-Frame" then
						region:SetTexture()
					end
				end

				child.FrameBackdrop = CreateFrame("Frame", nil, frame)
				child.FrameBackdrop:SetFrameLevel(frame:GetFrameLevel() - 1)
				child.FrameBackdrop:SetPoint("TOPLEFT", child.icon, "TOPRIGHT", 5, 2)
				child.FrameBackdrop:SetPoint("BOTTOMRIGHT", child, -7, 2)
				child.FrameBackdrop:SetTemplate("Overlay")

				child.icon:SkinIcon()

				for _, bar in next, {child.HighlightBar, child.SelectedBar} do
					bar:SetInside(child.FrameBackdrop)
				end

				child.HighlightBar:SetColorTexture(1, 1, 1, 0.3)
				child.HighlightBar:SetDrawLayer("BACKGROUND")
				child.SelectedBar:SetColorTexture(1, 0.82, 0, 0.3)
				child.SelectedBar:SetDrawLayer("BACKGROUND")

				-- Making all icons the same size and position because otherwise BlizzardUI tries to attach itself to itself when it refreshes
				child.icon:SetPoint("LEFT", child, "LEFT", 4, 0)
				child.icon.SetPoint = T.dummy
				child.icon:SetSize(36, 36)
				child.icon.SetSize = T.dummy

				child.isSkinned = true
			end
		end
	end)

	for _, frames in next, {SkillsFrame.SkillDetailFrame, PVPRankFrame.DetailFrame} do
		hooksecurefunc(frames, "AcquireRow", function(frame)
			for row in frame.rowPools:EnumerateActive() do
				if not row.IsSkinned then
					if row.Background then
						row:CreateBackdrop("Overlay")
						row.backdrop:SetPoint("TOPLEFT", row, -3, -7)
						row.backdrop:SetPoint("BOTTOMRIGHT", row, 3, 7)
						row.Background:SetAlpha(0)
					elseif row.IconSlot then
						row.IconSlot:SetAlpha(0)
						row.Icon:SkinIcon()
					end

					row.IsSkinned = true
				end
			end
		end)
	end
end

tinsert(T.SkinFuncs["ShestakUI"], LoadSkin)