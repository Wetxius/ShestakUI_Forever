local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true then return end

----------------------------------------------------------------------------------------
--	Collections skin
----------------------------------------------------------------------------------------
local function LoadSkin()
	T.SkinFrame(CollectionsJournal, true)
	CollectionsJournal.backdrop:SetPoint("BOTTOMRIGHT", 1, 0)

	for _, tab in next, _G.CollectionsJournal.TabContainer.Tabs do
		T.SkinSideTabs(tab)
	end

	local filterButtons = {
		MountJournal.FilterDropdown,
		PetJournal.FilterDropdown,
		ToyBox.FilterDropdown,
		WardrobeCollectionFrame.FilterButton
	}

	for i = 1, #filterButtons do
		T.SkinFilter(filterButtons[i], true)
	end

	-- Mounts and Pets
	local function SkinListButton(button, dragButton)
		button.background:SetTexture(nil) -- SetVertexColor on every update would bring its alpha back
		button.iconBorder:SetAlpha(0)
		button.selectedTexture:SetAlpha(0)
		button:CreateBackdrop("Overlay")
		button.backdrop:SetPoint("TOPLEFT", 2, -2)
		button.backdrop:SetPoint("BOTTOMRIGHT", -2, 2)
		button:StyleButton(nil, 4)

		dragButton:CreateBackdrop("Default")
		dragButton.backdrop:SetPoint("TOPLEFT", -1, 1)
		dragButton.backdrop:SetPoint("BOTTOMRIGHT", 1, -1)
		dragButton:StyleButton(nil, 1)
		dragButton.ActiveTexture:SetColorTexture(0, 1, 0, 0.3)
		dragButton.ActiveTexture:SetInside(dragButton, 1, 1)

		button.icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)

		button.isSkinned = true
	end

	local function UpdateListButton(button)
		local dragButton = button.DragButton or button.dragButton
		if not button.isSkinned then
			SkinListButton(button, dragButton)
		end

		local size = button:GetHeight() - 8 -- some addons make the rows smaller
		button.icon:SetSize(size, size)
		button.icon:ClearAllPoints()
		button.icon:SetPoint("RIGHT", button, "LEFT", -3, 0)
		dragButton:SetSize(size + 2, size + 2)

		local color = button.selectedTexture:IsShown() and {1, 1, 0} or C.media.border_color
		button.backdrop:SetBackdropBorderColor(unpack(color))
		dragButton.backdrop:SetBackdropBorderColor(unpack(color))
	end

	local function InitListButton(button)
		UpdateListButton(button)
		if button.selectedTexture:IsShown() then
			button.name:SetTextColor(1, 1, 0)
		elseif (button.DragButton or button.dragButton):IsEnabled() then
			button.name:SetTextColor(1, 1, 1)
		else -- not collected
			button.name:SetTextColor(0.5, 0.5, 0.5)
		end
	end

	-- Mounts
	MountJournal.LeftInset:StripTextures()
	MountJournal.RightInset:StripTextures()
	MountJournal.MountCount:StripTextures()
	MountJournal.MountDisplay:StripTextures()
	MountJournal.MountDisplay.ShadowOverlay:StripTextures()

	MountJournal.MountDisplay:SetPoint("BOTTOMRIGHT", MountJournal.RightInset, "BOTTOMRIGHT", -3, 6)
	MountJournal.MountDisplay:CreateBackdrop("Overlay")
	MountJournal.MountDisplay.backdrop:SetPoint("TOPLEFT", 2, -2)
	MountJournal.MountDisplay.backdrop:SetPoint("BOTTOMRIGHT", 1, -2)
	T.SkinModelControl(MountJournal.MountDisplay.ModelScene)
	T.SkinCheckBox(MountJournal.MountDisplay.ModelScene.TogglePlayer, 26)

	T.SkinEditBox(MountJournalSearchBox, nil, 18)
	T.SkinScrollBar(MountJournal.ScrollBar)
	MountJournalMountButton:SkinButton()

	MountJournal.FilterDropdown:SetPoint("TOPLEFT", MountJournalSearchBox, "TOPRIGHT", 5, 2)

	hooksecurefunc("MountJournal_InitMountButton", InitListButton)

	-- Some addons replace the function above
	local function UpdateMountList()
		MountJournal.ScrollBox:ForEachFrame(UpdateListButton)
	end
	hooksecurefunc(MountJournal.ScrollBox, "Update", UpdateMountList)
	hooksecurefunc("MountJournal_SetSelected", UpdateMountList)

	do
		local button = MountJournal.MountDisplay.InfoButton
		button:CreateBackdrop("Default")
		button.backdrop:SetOutside(button.Icon)
		button.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
	end

	-- Pets
	PetJournal.LeftInset:StripTextures()
	PetJournal.RightInset:StripTextures()
	PetJournal.PetCount:StripTextures()
	PetJournalPetCard:StripTextures()
	PetJournalPetCard.ShadowOverlay:StripTextures()

	PetJournalPetCard:SetPoint("BOTTOMRIGHT", PetJournal.RightInset, "BOTTOMRIGHT", -3, 6)
	PetJournalPetCard:CreateBackdrop("Overlay")
	PetJournalPetCard.backdrop:SetPoint("TOPLEFT", 2, -2)
	PetJournalPetCard.backdrop:SetPoint("BOTTOMRIGHT", 1, -2)
	T.SkinRotateButton(PetJournalPetCard.modelScene.RotateLeftButton)
	T.SkinRotateButton(PetJournalPetCard.modelScene.RotateRightButton)

	T.SkinEditBox(PetJournalSearchBox, nil, 18)
	T.SkinScrollBar(PetJournal.ScrollBar)
	PetJournalSummonButton:SkinButton()

	PetJournal.FilterDropdown:SetPoint("TOPLEFT", PetJournalSearchBox, "TOPRIGHT", 5, 2)

	hooksecurefunc("PetJournal_InitPetButton", InitListButton)

	do
		local button = PetJournalPetCardPetInfo
		button:CreateBackdrop("Default")
		button.backdrop:SetOutside(button.icon)
		button.icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
	end

	-- Toys
	ToyBox.iconsFrame:StripTextures()
	ToyBox.ProgressTracker:StripTextures()
	T.SkinEditBox(ToyBox.searchBox, nil, 18)
	T.SkinNextPrevButton(ToyBox.PagingFrame.PrevPageButton, true)
	T.SkinNextPrevButton(ToyBox.PagingFrame.NextPageButton)

	ToyBox.FilterDropdown:SetPoint("TOPLEFT", ToyBox.searchBox, "TOPRIGHT", 5, 2)

	local function SkinSpellButton(button)
		button:StyleButton(nil, 0)
		button:CreateBackdrop("Default")
		button.cooldown:SetAllPoints(button)

		button.slotFrameCollected:SetTexture("")
		button.slotFrameUncollected:SetTexture("")
		button.slotFrameUncollectedInnerGlow:SetTexture("")

		for _, icon in next, {button.iconTexture, button.iconTextureUncollected} do
			icon:ClearAllPoints()
			icon:SetAllPoints(button)
			icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		end
	end

	local function ColorToy(button)
		if button.iconTextureUncollected:IsShown() then
			button.name:SetTextColor(0.6, 0.6, 0.6)
		end
	end
	hooksecurefunc("ToySpellButton_UpdateButton", ColorToy)

	for i = 1, 18 do
		local button = ToyBox.iconsFrame["spellButton"..i]
		SkinSpellButton(button)
		hooksecurefunc(button, "updateFunction", ColorToy)
	end

	-- Wardrobe
	WardrobeCollectionFrame.ItemsCollectionFrame:StripTextures()
	T.SkinDropDownBox(WardrobeCollectionFrame.ClassDropdown)

	WardrobeCollectionFrame.progressBar:StripTextures()
	WardrobeCollectionFrame.progressBar:CreateBackdrop("Overlay")
	WardrobeCollectionFrame.progressBar:SetStatusBarTexture(C.media.texture)
	WardrobeCollectionFrame.progressBar:SetFrameLevel(WardrobeCollectionFrame.progressBar:GetFrameLevel() + 2)
	T.SkinEditBox(WardrobeCollectionFrameSearchBox, nil, 18)
	WardrobeCollectionFrameSearchBox:SetFrameLevel(WardrobeCollectionFrameSearchBox:GetFrameLevel() + 2)
	T.SkinDropDownBox(WardrobeCollectionFrame.SetsCollectionFrame.DetailsFrame.VariantSetsDropdown)
	T.SkinDropDownBox(WardrobeCollectionFrame.ItemsCollectionFrame.WeaponDropdown)
	T.SkinNextPrevButton(WardrobeCollectionFrame.ItemsCollectionFrame.PagingFrame.PrevPageButton)
	T.SkinNextPrevButton(WardrobeCollectionFrame.ItemsCollectionFrame.PagingFrame.NextPageButton)

	WardrobeCollectionFrame.SetsCollectionFrame.LeftInset:StripTextures()
	WardrobeCollectionFrame.SetsCollectionFrame.RightInset:StripTextures()
	WardrobeCollectionFrame.SetsCollectionFrame.DetailsFrame:StripTextures()
	WardrobeCollectionFrame.SetsCollectionFrame.DetailsFrame:CreateBackdrop("Overlay")
	WardrobeCollectionFrame.SetsCollectionFrame.DetailsFrame.backdrop:SetPoint("TOPLEFT", 4, -4)
	WardrobeCollectionFrame.SetsCollectionFrame.DetailsFrame.backdrop:SetPoint("BOTTOMRIGHT", 1, 4)
	T.SkinScrollBar(WardrobeCollectionFrame.SetsCollectionFrame.ListContainer.ScrollBar)

	local function SetItemQuality(_, itemFrame)
		if (itemFrame.backdrop) then
			local _, _, quality = C_Item.GetItemInfo(itemFrame.itemID);
			local alpha = 1
			if (not itemFrame.collected) then
				alpha = 0.4
			end

			if (not quality or quality < 2) then -- Not collected or item is white or grey
				itemFrame.backdrop:SetBackdropBorderColor(0, 0, 0)
			else
				itemFrame.backdrop:SetBackdropBorderColor(ITEM_QUALITY_COLORS[quality].r, ITEM_QUALITY_COLORS[quality].g, ITEM_QUALITY_COLORS[quality].b, alpha)
			end
		end
	end
	hooksecurefunc(WardrobeCollectionFrame.SetsCollectionFrame, "SetItemFrameQuality", SetItemQuality)


	for i = 1, 2 do
		T.SkinTab(_G["WardrobeCollectionFrameTab"..i], true)
	end

	hooksecurefunc(WardrobeCollectionFrame.SetsCollectionFrame.ListContainer.ScrollBox, "Update", function(frame)
		for _, button in next, {frame.ScrollTarget:GetChildren()} do
			if not button.isSkinned then
				button:GetRegions():Hide()
				button:CreateBackdrop("Overlay")
				button.backdrop:SetPoint("TOPLEFT", 2, -2)
				button.backdrop:SetPoint("BOTTOMRIGHT", -2, 2)
				button:StyleButton(nil, 4)

				button.HighlightTexture:SetTexture(nil)
				button.SelectedTexture:SetTexture(nil)

				button.IconFrame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)

				button.border = CreateFrame("Frame", nil, button)
				button.border:CreateBackdrop("Default")
				button.border.backdrop:SetPoint("TOPLEFT", button.IconFrame.Icon, -2, 2)
				button.border.backdrop:SetPoint("BOTTOMRIGHT", button.IconFrame.Icon, 2, -2)

				button.ProgressBar:SetPoint("TOPLEFT", button.backdrop, "BOTTOMLEFT", 2, 4)

				button.isSkinned = true
			end
		end
	end)

	local function ColorSelectedSet(button)
		if not button or not button.backdrop then return end
		if button.SelectedTexture:IsShown() then
			button.backdrop:SetBackdropBorderColor(1, 1, 0)
			button.border.backdrop:SetBackdropBorderColor(1, 1, 0)
		else
			button.backdrop:SetBackdropBorderColor(unpack(C.media.border_color))
			button.border.backdrop:SetBackdropBorderColor(unpack(C.media.border_color))
		end
	end
	hooksecurefunc(WardrobeSetsScrollFrameButtonMixin, "SetSelected", ColorSelectedSet)

	hooksecurefunc(WardrobeCollectionFrame.SetsCollectionFrame, "DisplaySet", function()
		for _, child in ipairs({WardrobeCollectionFrame.SetsCollectionFrame.DetailsFrame:GetChildren()}) do
			if child.Icon and not child.isSkinned then
				child.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)

				child:CreateBackdrop("Default")
				child.backdrop:SetPoint("TOPLEFT", child.Icon, -2, 2)
				child.backdrop:SetPoint("BOTTOMRIGHT", child.Icon, 2, -2)

				child.isSkinned = true
			end
		end
	end)

	local function SkinModels(model)
		model.Border:SetAlpha(0)
		model.TransmogStateTexture:SetAlpha(0)
		local bg = CreateFrame("Frame", nil, model)
		bg:CreateBackdrop("Overlay")
		bg.backdrop:SetPoint("TOPLEFT", model, "TOPLEFT", -2, 2)
		bg.backdrop:SetPoint("BOTTOMRIGHT", model, "BOTTOMRIGHT", 3, -2)
		for _, region in next, {model:GetRegions()} do
			if region:IsObjectType("Texture") then -- check for hover glow
				local texture, regionName = region:GetTexture(), region:GetDebugName()
				if texture == 1569530 or (texture == 1116940 and not strfind(regionName, "SlotInvalidTexture") and not strfind(regionName, "DisabledOverlay")) then
					region:SetColorTexture(1, 1, 1, 0.2)
					region:SetBlendMode("ADD")
					region:SetInside(bg.backdrop)
				end
			end
		end
		hooksecurefunc(model.Border, "SetAtlas", function(_, texture)
			local color
			if texture == "transmog-wardrobe-border-uncollected" then
				color = {0.3, 0.3, 1}
			elseif texture == "transmog-wardrobe-border-unusable" then
				color = {0.8, 0, 0}
			elseif model.TransmogStateTexture:IsShown() then
				color = {1, 0.7, 1}
			else
				color = C.media.border_color
			end
			bg.backdrop:SetBackdropBorderColor(unpack(color))
		end)
	end

	for i = 1, #WardrobeCollectionFrame.ItemsCollectionFrame.Models do
		local model = WardrobeCollectionFrame.ItemsCollectionFrame.Models[i]
		SkinModels(model)
	end

	local function SkinSetItemButtons(self)
		for itemFrame in self.DetailsFrame.itemFramesPool:EnumerateActive() do
			itemFrame.IconBorder:SetAlpha(0)
			SetItemQuality(self, itemFrame)
		end
	end
	hooksecurefunc(WardrobeCollectionFrame.SetsCollectionFrame, "DisplaySet", SkinSetItemButtons)

	WardrobeCollectionFrame.InfoButton.Ring:Hide()
	WardrobeCollectionFrame.InfoButton:SetPoint("TOPLEFT", WardrobeCollectionFrame, "TOPLEFT", -10, 12)

	-- Scene
	local Frame = _G.WarbandSceneJournal

	local IconsFrame = Frame.IconsFrame
	if IconsFrame then
		IconsFrame:StripTextures()

		local controls = IconsFrame.Icons and IconsFrame.Icons.Controls
		if controls then
			local checkBox = controls and controls.ShowOwned and controls.ShowOwned.Checkbox
			if checkBox then
				T.SkinCheckBox(checkBox, 28)
			end

			if controls.PagingControls then
				T.SkinNextPrevButton(controls.PagingControls.PrevPageButton)
				T.SkinNextPrevButton(controls.PagingControls.NextPageButton)
			end
		end
	end

	hooksecurefunc(WarbandSceneEntryMixin, "UpdateWarbandSceneData", function(self)
		if self.warbandSceneInfo and not self.ArtBackdrop then
			self.ArtBackdrop = CreateFrame("Frame", nil, self)
			self.ArtBackdrop:SetFrameLevel(self:GetFrameLevel() - 1)
			self.ArtBackdrop:SetOutside(self.Icon)
			self.ArtBackdrop:SetTemplate("Default")
			self.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
			self.Border:SetAlpha(0)
			self.NameBackground:SetAlpha(0)
			if self.SetHighlightTexture then
				local highlight = self:CreateTexture()
				highlight:SetColorTexture(1, 1, 1, 0.3)
				highlight:SetAllPoints(self.Icon)
				self:SetHighlightTexture(highlight)
			end
		end
	end)

	-- Help box
	local HelpBox = {
		ToyBox.favoriteHelpBox,
		WardrobeCollectionFrame.ItemsCollectionFrame.HelpBox,
		WardrobeCollectionFrame.SetsTabHelpBox
	}

	for i = 1, #HelpBox do
		local frame = HelpBox[i]
		T.SkinHelpBox(frame)
	end
end

T.SkinFuncs["Blizzard_Collections"] = LoadSkin