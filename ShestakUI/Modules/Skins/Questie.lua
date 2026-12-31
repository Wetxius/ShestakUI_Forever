local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.questie ~= true then return end

----------------------------------------------------------------------------------------
--	Questie skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("Questie") then return end

	local Window = QuestieLoader:ImportModule("QuestieOptionsWindow")
	local Controls = QuestieLoader:ImportModule("QuestieOptionsControls")
	if not Window.Create or not Controls.Create then return end

	-- Questie builds its windows when they are opened for the first time, so skin what its functions return
	local function SkinResult(module, name, skin)
		local create = module[name]
		if not create then return end
		module[name] = function(...)
			local object = create(...)
			if object then skin(object, ...) end
			return object
		end
	end

	local function SkinScrollBars(parent)
		for _, child in next, {parent:GetChildren()} do
			if child.Track and child.Back and not child.thumbbg then
				T.SkinScrollBar(child)
			end
		end
	end

	local function SkinDropDown(dropdown)
		T.SkinDropDownBox(dropdown)
		dropdown.Arrow:Hide() -- Questie colors the regions of its dropdowns, which would show it again
	end

	-- Windows
	SkinResult(Window, "Create", function(window, settings)
		T.SkinFrame(window)
		if settings.isPopup then -- opens on top of another window, its text would show through
			window:SetBackdropColor(unpack(C.media.backdrop_color))
		end
	end)

	local function SkinTab(tab)
		local size = tab.Icon:GetWidth()
		tab.SelectedTexture = tab.Selected
		tab.HighlightTexture = tab.Highlight
		T.SkinSideTabs(tab)
		if size < 40 then -- icons that are smaller than the tab
			tab.Icon:ClearAllPoints()
			tab.Icon:SetPoint("CENTER", tab.backdrop)
		end
	end
	SkinResult(Window, "CreateSideTab", SkinTab)
	SkinResult(Window, "CreateLinkTab", SkinTab)

	hooksecurefunc(Window, "AddSearchBox", function(window)
		T.SkinEditBox(window.searchBox)
	end)

	-- Controls of the settings and the Journey
	local skins = {
		checkbox = function(control)
			T.SkinCheckBox(control.widget)
			control.widget:GetDisabledTexture():SetAlpha(0)
			control.widget.HoverTex:SetAlpha(0)
		end,
		radioButton = function(control)
			T.SkinCheckBox(control.widget)
			control.widget:GetDisabledTexture():SetAlpha(0)
		end,
		slider = function(control)
			local slider = control.widget
			slider:StripTextures()
			slider:CreateBackdrop("Overlay")
			slider.backdrop:SetPoint("TOPLEFT", 0, -4)
			slider.backdrop:SetPoint("BOTTOMRIGHT", 0, 4)
			slider:SetThumbTexture("Interface\\CastingBar\\UI-CastingBar-Spark")
			slider:GetThumbTexture():SetBlendMode("ADD")
			slider:GetThumbTexture():SetSize(20, 20)
		end,
		dropdown = function(control)
			SkinDropDown(control.widget)
		end,
		container = function(control)
			control.containerFrame:StripTextures()
			control.containerFrame:SetAlpha(1)
			control.containerFrame:CreateBackdrop("Overlay")
			control.containerFrame.backdrop:SetPoint("TOPLEFT", 5, -2)
			control.containerFrame.backdrop:SetPoint("BOTTOMRIGHT", -5, 2)
		end,
		button = function(control)
			control.widget:SkinButton(true)
		end,
		soundButton = function(control)
			local button = control.widget
			button:GetNormalTexture():SetRotation(0)
			button:GetPushedTexture():SetRotation(0)
			button:GetDisabledTexture():SetRotation(0)
			T.SkinNextPrevButton(button, nil, "Any")
		end,
		colorPicker = function(control)
			local button = control.widget
			button.border:SetTexture(nil) -- Questie colors it again on every update, which would bring its alpha back
			button.swatch:RemoveMaskTexture(button.swatch:GetMaskTexture(1))
			button:CreateBackdrop("Default")
			button.backdrop:SetOutside(button.swatch)
		end,
		textbox = function(control)
			T.SkinEditBox(control.widget)
			control.okBtn:SkinButton()
		end
	}
	skins.fontDropdown = skins.dropdown

	SkinResult(Controls, "Create", function(control, parent)
		local skin = skins[control.itemData.type]
		if skin then skin(control) end

		if parent.ScrollBar and not parent.ScrollBar.thumbbg then -- page of the settings
			T.SkinScrollBar(parent.ScrollBar)
		end
	end)

	-- Journey
	local ScrollBox = QuestieLoader:ImportModule("JourneyScrollBox")
	local Picker = QuestieLoader:ImportModule("JourneyPicker")
	local TabBar = QuestieLoader:ImportModule("JourneyTabBar")
	local Journey = QuestieLoader:ImportModule("QuestieJourney").private

	SkinResult(ScrollBox, "Create", function(_, parent)
		SkinScrollBars(parent)
	end)

	SkinResult(Picker, "Create", SkinDropDown)

	SkinResult(QuestieLoader:ImportModule("JourneyIcon"), "Create", function(_, row)
		if row.Toggle then -- row of a list
			T.SkinExpandTexture(row.Toggle)
		end
	end)

	local function SkinPageTab(tab)
		if tab.backdrop then return end
		tab.Left:SetAlpha(0)
		tab.Middle:SetAlpha(0)
		tab.Right:SetAlpha(0)
		tab:CreateBackdrop("Overlay")
		tab.backdrop:SetAllPoints()
	end

	if TabBar.SetTabs then
		hooksecurefunc(TabBar, "SetTabs", function(bar)
			SkinPageTab(bar.findTab)
			for _, tab in next, bar.buttons do
				SkinPageTab(tab)
			end
		end)
	end

	if Journey and Journey.quests and Journey.quests.Build then
		hooksecurefunc(Journey.quests, "Build", function(canvas)
			local last
			for _, child in next, {canvas:GetChildren()} do
				if child:IsObjectType("EditBox") then
					T.SkinEditBox(child)
				elseif child:IsObjectType("StatusBar") then
					child:StripTextures()
					child:SetStatusBarTexture(C.media.texture)
					child:CreateBackdrop("Overlay")
				elseif child:IsObjectType("Button") and child:GetNormalTexture() then -- back and forward
					T.SkinNextPrevButton(child)
					child:SetSize(18, 18)
					if last then
						child:SetPoint("LEFT", last, "RIGHT", 2, 0)
					end
					last = child
				end
			end
		end)
	end

	if Journey and Journey.ToggleNoteWindow then
		hooksecurefunc(Journey, "ToggleNoteWindow", function()
			local canvas = QuestieJourneyNoteFrame.canvasContainer
			if canvas.isSkinned then return end
			for _, child in next, {canvas:GetChildren()} do
				if child:IsObjectType("EditBox") then
					T.SkinEditBox(child)
				elseif child.contentArea then
					SkinScrollBars(child.contentArea)
				end
			end
			canvas.isSkinned = true
		end)
	end

	-- Dialogs
	SkinResult(QuestieLoader:ImportModule("QuestiePopup"), "Show", function(dialog)
		if dialog.isSkinned then return end
		dialog.Background:SetAlpha(0)
		dialog.Border:SetAlpha(0)
		dialog:SetTemplate("Transparent")
		dialog:SetBackdropColor(unpack(C.media.backdrop_color)) -- opens on top of Questie's windows too
		dialog.Button1:SkinButton()
		dialog.Button2:SkinButton()
		T.SkinEditBox(dialog.EditBox)
		dialog.isSkinned = true
	end)
end)
