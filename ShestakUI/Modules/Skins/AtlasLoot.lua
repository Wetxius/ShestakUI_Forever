local T, C, L = unpack(ShestakUI)
if C.skins.atlasloot ~= true then return end

----------------------------------------------------------------------------------------
--	AtlasLoot skin (AtlasLoot Classic Forever and AtlasLoot Continued)
----------------------------------------------------------------------------------------
-- AtlasLoot changes the color of its boxes, so the skin needs its own backdrop
local function SkinBox(box, template, offset)
	if not box or box.backdrop then return end
	box:SetBackdrop(nil)
	box:CreateBackdrop(template or "Overlay")
	if offset then
		box.backdrop:SetOutside(box, offset, offset)
	end
end

-- The lists are created when they are opened
local function SkinDropDownLists()
	local i = 1
	while _G["AtlasLoot-DropDown-CatFrame"..i] do
		SkinBox(_G["AtlasLoot-DropDown-CatFrame"..i], "Overlay", 0)
		i = i + 1
	end
end

local function SkinDropDown(dropdown)
	local frame = dropdown.frame
	SkinBox(frame, "Overlay", 0)
	T.SkinNextPrevButton(frame.button, nil, "Down")
	frame.button:SetPoint("RIGHT", frame, "RIGHT", -2, 0)
	frame:HookScript("OnClick", SkinDropDownLists)
	frame.button:HookScript("OnClick", SkinDropDownLists)
end

local function SkinWindow(frame)
	SkinBox(frame, "Transparent")
	frame.titleFrame:SetBackdrop(nil)
	T.SkinCloseButton(frame.CloseButton)
end

----------------------------------------------------------------------------------------
--	Classic window
----------------------------------------------------------------------------------------
local function SkinFavourites(GUI)
	local frame = GUI.frame
	if not frame or frame.backdrop then return end
	SkinWindow(frame)

	local content = frame.content
	SkinBox(content.slotBg, "Overlay", 0)
	SkinBox(content.itemListBg, "Overlay", 0)
	content.headerBg:SetBackdrop(nil)
	content.bottomBg:SetBackdrop(nil)

	SkinDropDown(content.listSelect)
	T.SkinCheckBox(content.isGlobal.frame)
	content.optionsButton:SkinButton()
	content.chatLinkButton:SkinButton()
	content.showAllItems:SkinButton()
	T.SkinEditBox(content.editBox, nil, 18)
	T.SkinScrollBar(content.scrollFrame.scrollbar)
end

local function SkinClassic(frame)
	SkinWindow(frame)
	SkinDropDown(frame.moduleSelect)
	SkinDropDown(frame.subCatSelect)

	for _, list in pairs({frame.difficulty, frame.boss, frame.extra}) do
		SkinBox(list.frame)
		T.SkinScrollBar(list.frame.scrollbar)
	end

	local content = frame.contentFrame
	content:CreateBackdrop("Overlay")

	T.SkinNextPrevButton(content.prevPageButton, true)
	T.SkinNextPrevButton(content.nextPageButton)
	content.nextPageButton:SetPoint("RIGHT", content.downBG, "RIGHT", -5, 0)

	content.itemsButton:SkinButton()
	content.modelButton:SkinButton()
	content.soundsButton:SkinButton()
	T.SkinEditBox(content.searchBox, nil, 18)

	content.clasFilterButton:CreateBackdrop("Default")
	content.clasFilterButton.texture:SetTexCoord(0.1, 0.9, 0.1, 0.9)
	content.clasFilterButton:HookScript("OnClick", function(self)
		SkinBox(self.selectionFrame)
	end)

	-- Bars below the window of AtlasLoot Classic Forever
	local footer = AtlasLoot_BiS_Footer
	if footer then
		SkinBox(footer, "Transparent")
		footer.backdrop:SetPoint("TOPLEFT", footer, "TOPLEFT", -2, -3)

		-- Two checkboxes and the text next to the dropdown have no name
		local dropdown = AtlasLoot_BiSPhaseDropdown
		local group = dropdown:GetParent()
		local tooltipCheck, _, classCheck = group:GetChildren()
		local tooltipText = group:GetRegions()
		T.SkinCheckBox(tooltipCheck)
		T.SkinCheckBox(classCheck)
		T.SkinCheckBox(AtlasLootArenaEstimateCheckbox)
		T.SkinCheckBox(AtlasLootItemSourceCheckbox)
		T.SkinDropDownBox(dropdown, 117)
		dropdown:SetPoint("LEFT", tooltipCheck, "RIGHT", -15, -3)
		dropdown.backdrop:SetPoint("TOPLEFT", 20, -4)
		dropdown.Button:SetSize(15, 15)
		tooltipText:SetPoint("LEFT", dropdown, "RIGHT", -2, 5)
	end

	if AtlasLoot_PSA_Footer then
		SkinBox(AtlasLoot_PSA_Footer, "Transparent")
		AtlasLoot_PSA_Footer.backdrop:SetPoint("TOPLEFT", AtlasLoot_PSA_Footer, "TOPLEFT", -2, -3)
	end
end

----------------------------------------------------------------------------------------
--	New look of AtlasLoot Continued
----------------------------------------------------------------------------------------
local function SkinResult(object, name, skin)
	local original = object[name]
	object[name] = function(...)
		local result, reason = original(...)
		if result then
			skin(result)
		end
		return result, reason
	end
end

local function SkinNav(GUI)
	local Nav, Theme, Chrome = GUI.Nav, GUI.NavTheme, GUI.NavChrome

	-- Every look keeps its layout, only the colors are changed
	local border, overlay = C.media.border_color, C.media.overlay_color
	local gold, white, gray, dark, button = {1, 0.82, 0}, {1, 1, 1}, {0.7, 0.7, 0.7}, {0.05, 0.05, 0.05}, {0.2, 0.2, 0.2}
	local colors = {
		bg = overlay, rail = overlay, panel = overlay, tip = overlay, titlebar = overlay,
		line = border, guide = border, edge = border, plateEdge = border, slotEdge = border, closeEdge = border,
		field = dark, slot = dark, ink = dark, closeFill = dark,
		plate = button, fieldHover = button, btnDown = button,
		selTop = {0.3, 0.25, 0}, selBottom = {0.3, 0.25, 0},
		text = white, muted = gray, dim = gray, closeText = white,
		title = gold, inst = gold, instOpen = gold,
		stripe = {1, 1, 1, 0.04}, hover = {1, 1, 1, 0.1},
	}

	for _, theme in pairs(Theme.themes) do
		theme.accentLocked = true
		theme.accent = {r = 1, g = 0.82, b = 0}
		theme.maxRadius = 1
		theme.frame = nil
		theme.closeButton = "plain"
		theme.pressedSelect = true
		theme.colors = colors
	end

	-- Game frames that are used for the windows
	SkinResult(Chrome, "Window", function(window)
		T.SkinFrame(window.frame)
		window.frame.PortraitContainer:Hide()
		if window.close then
			T.SkinCloseButton(window.close)
		end
	end)

	SkinResult(Chrome, "Inset", function(inset)
		inset:StripTextures()
		inset:SetTemplate("Overlay")
	end)

	SkinResult(Chrome, "SideTab", T.SkinSideTabs)

	-- Windows that the addon draws itself, like the settings
	local function SkinHeaderClose(header)
		header.close:ClearAllPoints()
		T.SkinCloseButton(header.close)
	end

	SkinResult(Nav.Kit, "WindowHeader", function(header)
		header:GetParent():CreateBorder(true, true)
		SkinHeaderClose(header)
	end)

	-- The window is built before ShestakUI is loaded, build it again with the new colors
	Theme.active = nil
	Nav:Revert()
	Nav:Apply(GUI.frame)

	if Nav.active and Nav.chrome ~= "blizzard" then
		Nav.parts.window:Hide()
		GUI.frame:CreateBackdrop("Transparent")
		SkinHeaderClose(Nav.header)
	end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_ENTERING_WORLD")
	if C_AddOns.IsAddOnLoaded("Skinner") or C_AddOns.IsAddOnLoaded("Aurora") then return end
	if not C_AddOns.IsAddOnLoaded("AtlasLootClassic") and not C_AddOns.IsAddOnLoaded("AtlasLootContinued") then return end

	local GUI = AtlasLoot and AtlasLoot.GUI
	if not GUI or not GUI.frame then return end

	if GUI.Nav and GUI.Nav.active then
		SkinNav(GUI)
	else
		SkinClassic(GUI.frame)

		local favourites = AtlasLoot.Addons:GetAddon("Favourites")
		if favourites and favourites.GUI then
			hooksecurefunc(favourites.GUI, "Create", SkinFavourites)
		end
	end
end)
