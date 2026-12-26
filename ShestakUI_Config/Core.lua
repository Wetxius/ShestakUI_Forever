local T, C
local _, ns = ...
local L = ns

----------------------------------------------------------------------------------------
--	GUI for ShestakUI(by Haleth, Solor)
----------------------------------------------------------------------------------------
local realm = GetRealmName()
local name = UnitName("player")

-- [[ Variables ]]

ns.buttons = {}
ns.NextPrevButtons = {}

local checkboxes = {}
local sliders = {}
local editboxes = {}
local dropdowns = {}
local colourpickers = {}
local panels = {}

-- cache old values to check whether UI needs to be reloaded
local old = {}
local oldColours = {}

local userChangedSlider = true -- to use SetValue without triggering OnValueChanged
local baseName = "ShestakUIOptionsPanel"

-- [[ Functions ]]

-- when an option needs a reload
local function setReloadNeeded(isNeeded)
	ShestakUIOptionsPanel.reloadText:SetShown(isNeeded)
	ns.needReload = isNeeded -- for the popup when clicking okay
	if isNeeded then
		ShestakUIOptionsPanelOkayButton:Enable()
	else
		ShestakUIOptionsPanelOkayButton:Disable()
	end
end
ns.setReloadNeeded = setReloadNeeded

-- check if a reload is needed
local function checkIsReloadNeeded()
	for frame, value in pairs(old) do
		if C[frame.group][frame.option] ~= value then
			setReloadNeeded(true)
			return
		end
	end

	for colourOption, oldTable in pairs(oldColours) do
		local savedTable = C[colourOption.group][colourOption.option]
		if savedTable[1] ~= oldTable[1] or savedTable[2] ~= oldTable[2] or savedTable[3] ~= oldTable[3] then
			setReloadNeeded(true)
			return
		end
	end

	-- if the tables were empty, or all of the old values match their current ones
	setReloadNeeded(false)
end

-- Called by every widget to save a value
local function SaveValue(f, value)
	if not C.options[f.group] then C.options[f.group] = {} end
	if not C.options[f.group][f.option] then C.options[f.group][f.option] = {} end

	C.options[f.group][f.option] = value -- these are the saved variables
	C[f.group][f.option] = value -- and this is from the lua options
end

local function addTooltip(f, offset)
	f:SetScript("OnEnter", function()
		GameTooltip:SetOwner(f, "ANCHOR_RIGHT", offset, offset)
		GameTooltip:SetText(f.tooltipText, nil, nil, nil, nil, true)
	end)

	f:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
end

-- [[ Widgets ]]

-- Check boxes

local function toggleChildren(self, checked)
	local tR, tG, tB
	if checked then
		tR, tG, tB = 1, 1, 1
	else
		tR, tG, tB = .3, .3, .3
	end

	for _, child in next, self.children do
		child:SetEnabled(checked)
		child.Text:SetTextColor(tR, tG, tB)
	end
end

local function toggle(self)
	local checked = self:GetChecked()

	if checked then
		PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
	else
		PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF)
	end

	SaveValue(self, checked)
	if self.children then toggleChildren(self, checked) end

	if self.needsReload then
		if old[self] == nil then
			old[self] = not checked
		end

		checkIsReloadNeeded()
	end
end

ns.CreateCheckBox = function(parent, option, text, textDesc)
	local f = CreateFrame("CheckButton", nil, parent)

	f:SetSize(26, 26)

	f.Text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	f.Text:SetJustifyH("LEFT")
	f.Text:SetTextColor(1, 1, 1)
	f.Text:SetPoint("LEFT", f, "RIGHT", 3, 0)

	f.group = parent.tag
	f.option = option

	f.Text:SetText(text or ns[parent.tag.."_"..option])
	f.Text:SetWidth(540)
	f.Text:SetWordWrap(false)

	f.tooltipText = ns[parent.tag.."_"..option.."_desc"] or textDesc or ns[parent.tag.."_"..option] or text
	addTooltip(f, 0)

	f.needsReload = true

	f:SetScript("OnClick", toggle)
	parent[option] = f

	tinsert(checkboxes, f)

	return f
end

-- Sliders

local function roundSliderValue(self, value)
	if self.step < 1 then
		return tonumber(string.format(self.option == "uiscale" and "%.3f" or "%.2f", value))
	end
	return floor(value + 0.5)
end

local function saveSliderValue(self, value)
	if not userChangedSlider then return end

	SaveValue(self, value)

	if self.needsReload then
		if self.step < 1 then
			self.oldValue = tonumber(string.format("%.2f", self.oldValue))
		end
		old[self] = self.oldValue
		checkIsReloadNeeded()
	end
end

local function onValueChanged(self, value)
	value = roundSliderValue(self, value)

	if self.textInput then
		self.textInput:SetText(value)
	end

	saveSliderValue(self, value)
end

local function onMouseWheel(self, delta)
	if not IsControlKeyDown() and not IsShiftKeyDown() then
		local script = self.parent:GetScript("OnMouseWheel")
		if script then
			script(self.parent, delta)
		end
		return
	end

	local value = self.textInput:GetText()

	local step = self.step
	if IsControlKeyDown() then
		step = self.step * 5
	elseif IsShiftKeyDown() then
		step = self.step
	end

	if delta < 0 then
		value = value + step
	else
		value = value - step
	end

	value = roundSliderValue(self, value)

	if value < self.min then
		value = self.min
	elseif value > self.max then
		value = self.max
	end

	if self.textInput then
		self.textInput:SetText(value)
	end

	self:SetValue(value)

	saveSliderValue(self, value)
end

local function createSlider(parent, option, lowText, highText, low, high, step, needsReload, text, textDesc)
	local sliderName = parent:GetName()..option
	local f = CreateFrame("Slider", sliderName, parent, "OptionsSliderTemplate")

	f.group = parent.tag
	f.option = option

	_G[sliderName.."Text"]:SetFontObject(GameFontHighlightSmall)
	_G[sliderName.."Text"]:SetSize(150, 20)

	_G[sliderName.."Text"]:SetText(text or ns[parent.tag.."_"..option])
	_G[sliderName.."Low"]:SetText(lowText)
	_G[sliderName.."High"]:SetText(highText)

	f:SetMinMaxValues(low, high)
	f:SetObeyStepOnDrag(true)
	f:SetValueStep(step)
	f:SetWidth(150)

	f.tooltipText = ns[parent.tag.."_"..option.."_desc"] or textDesc or ns[parent.tag.."_"..option] or text
	addTooltip(f, 0)

	f.needsReload = needsReload
	f.step = step
	f.min = low
	f.max = high
	f.parent = parent

	f:SetScript("OnValueChanged", onValueChanged)
	f:SetScript("OnMouseWheel", onMouseWheel)
	parent[option] = f

	tinsert(sliders, f)

	return f
end

local function onSliderEscapePressed(self)
	self:ClearFocus()
end

local function onSliderEnterPressed(self)
	local slider = self:GetParent()
	local min, max = slider:GetMinMaxValues()

	local value = tonumber(self:GetText())
	if value and value >= floor(min) and value <= floor(max) then
		if slider.option == "uiscale" then
			slider:SetValueStep(0.001)
		end
		slider:SetValue(value)
	else
		self:SetText(floor(slider:GetValue()*1000)/1000)
	end

	self:ClearFocus()
end

ns.CreateNumberSlider = function(parent, option, lowText, highText, low, high, step, needsReload, text, textDesc)
	local slider = createSlider(parent, option, lowText, highText, low, high, step, needsReload, text, textDesc)

	local f = CreateFrame("EditBox", parent:GetName()..option.."TextInput", slider, "InputBoxTemplate")
	f:SetAutoFocus(false)
	f:SetWidth(50)
	f:SetHeight(18)
	f:SetMaxLetters(8)
	f:SetFontObject(GameFontHighlight)

	f:SetPoint("LEFT", slider, "RIGHT", 10, 0)

	f:SetScript("OnEscapePressed", onSliderEscapePressed)
	f:SetScript("OnEnterPressed", onSliderEnterPressed)
	f:SetScript("OnEditFocusGained", nil)
	f:SetScript("OnEditFocusLost", onSliderEnterPressed)

	slider.textInput = f

	return slider
end

-- EditBox

local function onEnterPressed(self)
	local value = self.valueNumber and tonumber(self:GetText()) or tostring(self:GetText())
	SaveValue(self, value)
	self:ClearFocus()
	old[self] = self.oldValue
	checkIsReloadNeeded()
end

ns.CreateEditBox = function(parent, option, needsReload, text, number)
	local f = CreateFrame("EditBox", parent:GetName()..option.."TextInput", parent, "InputBoxTemplate")
	f:SetAutoFocus(false)
	f:SetWidth(60)
	f:SetHeight(18)
	f:SetMaxLetters(8)
	f:SetFontObject(GameFontHighlight)

	f:SetPoint("LEFT", 40, 0)

	f.value = ""
	f.valueNumber = number and true or false

	f:SetScript("OnEscapePressed", function(self) self:ClearFocus() self:SetText(f.value) end)
	f:SetScript("OnEnterPressed", onEnterPressed)
	f:SetScript("OnEditFocusGained", function() f.value = f:GetText() end)
	f:SetScript("OnEditFocusLost", onEnterPressed)

	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetWidth(440)
	label:SetHeight(20)
	label:SetJustifyH("LEFT")
	label:SetPoint("LEFT", f, "RIGHT", 10, 0)
	label:SetText(text or ns[parent.tag.."_"..option])

	f.label = label
	f.tooltipText = ns[parent.tag.."_"..option.."_desc"] or text or ""
	addTooltip(f, 5)

	f.group = parent.tag
	f.option = option

	f.needsReload = needsReload
	parent[option] = f

	tinsert(editboxes, f)

	return f
end

-- Colour pickers

-- we update this in onColourSwatchClicked, need it for setColour / resetColour
-- because it can't be passed as parameter
local currentColourOption

local function round(x)
	return floor((x * 100) + .5) / 100
end

local function setColour()
	local newR, newG, newB = ColorPickerFrame:GetColorRGB()
	newR, newG, newB = round(newR), round(newG), round(newB)

	currentColourOption:SetBackdropBorderColor(newR, newG, newB)
	currentColourOption:SetBackdropColor(newR, newG, newB, 0.3)
	SaveValue(currentColourOption, {newR, newG, newB})

	checkIsReloadNeeded()
end

local function resetColour(previousValues)
	local oldR, oldG, oldB = unpack(previousValues)

	currentColourOption:SetBackdropBorderColor(oldR, oldG, oldB)
	currentColourOption:SetBackdropColor(oldR, oldG, oldB, 0.3)
	SaveValue(currentColourOption, {oldR, oldG, oldB})

	checkIsReloadNeeded()
end

local function onColourSwatchClicked(self, button)
	if button == "RightButton" then
		if not C.options[self.group] then return end -- nothing to reset
		C.options[self.group][self.option] = nil
		setReloadNeeded(true)
		return
	end

	local colourTable = C[self.group][self.option]
	local r, g, b = unpack(colourTable)
	r, g, b = round(r), round(g), round(b)
	local originalR, originalG, originalB = r, g, b

	currentColourOption = self

	if self.needsReload and oldColours[self] == nil then
		oldColours[self] = {r, g, b}
	end

	ColorPickerFrame.Content.ColorPicker:SetColorRGB(r, g, b)
	ColorPickerFrame.previousValues = {originalR, originalG, originalB}
	ColorPickerFrame.swatchFunc = setColour
	ColorPickerFrame.cancelFunc = resetColour
	ColorPickerFrame:Hide()
	ColorPickerFrame:Show()
end

ns.CreateColourPicker = function(parent, option, needsReload, text)
	local f = CreateFrame("Button", nil, parent)
	f:SetSize(40, 20)

	local colortext = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	colortext:SetText(COLOR)
	colortext:SetPoint("CENTER")
	colortext:SetJustifyH("CENTER")
	f:SetWidth(colortext:GetWidth() + 5)

	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetText(text or ns[parent.tag.."_"..option])
	label:SetWidth(440)
	label:SetHeight(20)
	label:SetJustifyH("LEFT")
	label:SetPoint("LEFT", 50, 0)

	f.group = parent.tag
	f.option = option

	f.needsReload = needsReload

	f:SetScript("OnMouseUp", onColourSwatchClicked)
	parent[option] = f

	tinsert(colourpickers, f)

	return f
end

-- DropDown
local DropDownText = {
	["Interface\\AddOns\\ShestakUI\\Media\\Textures\\Texture.tga"] = "Normal texture",
	["Interface\\AddOns\\ShestakUI\\Media\\Fonts\\Normal.ttf"] = "Normal font",
	["Interface\\AddOns\\ShestakUI\\Media\\Fonts\\Pixel.ttf"] = "Pixel Font",
	[STANDARD_TEXT_FONT] = "Blizzard font",
	["BLACKLIST"] = L.general_error_blacklist,
	["WHITELIST"] = L.general_error_whitelist,
	["COMBAT"] = L.general_error_combat,
	["NONE"] = L.general_error_none,
	["RAID"] = L.automation_auto_collapse_raid,
	["RELOAD"] = L.automation_auto_collapse_reload,
	["SCENARIO"] = L.automation_auto_collapse_scenario,
	["DYNAMIC"] = L.raidframe_auto_position_dynamic,
	["STATIC"] = L.raidframe_auto_position_static,
	["HEAL"] = L.raidframe_heal_layout,
	["DPS"] = L.raidframe_dps_layout,
	["AUTO"] = L.raidframe_auto_layout,
	["BLIZZARD"] = "Blizzard",
	["ICONS"] = L.unitframe_portrait_type_icons,
	["OVERLAY"] = L.unitframe_portrait_type_overlay,
	["ICON"] = L.unitframe_castbar_focus_type_icon,
	["BAR"] = L.unitframe_castbar_focus_type_bar,
	["DOWN"] = L.enemycooldown_down,
	["LEFT"] = L.enemycooldown_left,
	["RIGHT"] = L.enemycooldown_right,
	["UP"] = L.enemycooldown_up,
}

ns.CreateDropDown = function(parent, option, needsReload, text, tableValue, LSM, isFont)
	local f = CreateFrame("Frame", parent:GetName()..option.."DropDown", parent, "UIDropDownMenuTemplate")
	UIDropDownMenu_SetWidth(f, 110)

	UIDropDownMenu_Initialize(f, function(self)
		local info = UIDropDownMenu_CreateInfo()
		info.func = self.SetValue
		for key, value in pairs(tableValue) do
			info.text = LSM and (DropDownText[value] or key) or DropDownText[value] or value
			info.arg1 = value
			info.arg2 = key
			info.checked = value == f.selectedValue

			if isFont then
				local fObject = CreateFont(info.text)
				fObject:SetFont(value, 12, "")
				info.fontObject = fObject
			end

			UIDropDownMenu_AddButton(info)
		end
	end)

	function f:SetValue(newValue, newkey)
		f.selectedValue = newValue
		local text = LSM and (DropDownText[newValue] or newkey) or DropDownText[newValue] or newValue
		if isFont then
			local style = _G[parent:GetName()..option.."_styleDropDown"]
			if style then
				if text == "Pixel Font" then
					style.selectedValue = "MONOCHROMEOUTLINE"
					UIDropDownMenu_SetText(style, "MONOCHROMEOUTLINE")
					SaveValue(style, "MONOCHROMEOUTLINE")
					old[style] = style.oldValue
				else
					local new_style = style.oldValue == "MONOCHROMEOUTLINE" and "OUTLINE" or style.oldValue
					style.selectedValue = new_style
					UIDropDownMenu_SetText(style, new_style)
					SaveValue(style, new_style)
					old[style] = style.oldValue
				end
			end
		end
		UIDropDownMenu_SetText(f, text)
		SaveValue(f, newValue)
		old[f] = f.oldValue
		checkIsReloadNeeded()
		CloseDropDownMenus()
	end

	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetText(text or ns[parent.tag.."_"..option])
	label:SetHeight(20)
	label:SetJustifyH("LEFT")
	label:SetPoint("LEFT", 160, 4)
	f.label = label

	f.tooltipText = ns[parent.tag.."_"..option.."_desc"]
	if f.tooltipText then
		addTooltip(f, 0)
	end

	f.group = parent.tag
	f.option = option

	f.needsReload = needsReload

	parent[option] = f

	tinsert(dropdowns, f)

	return f
end

-- [[ Categories and tabs ]]

local offset = 50
local activeTab = nil

local function setPage(panel, page)
	panel.currentPage = page
	panel.pageText:SetFormattedText(COLLECTION_PAGE_NUMBER, page, panel.maxPages)

	for i = 1, panel.maxPages do
		panel[i]:SetShown(i == page)
	end

	panel.PrevPageButton:SetEnabled(page > 1)
	panel.NextPageButton:SetEnabled(page < panel.maxPages)
end

local function setActiveTab(tab)
	activeTab = tab

	local panel = tab.panel
	tab.Text:SetTextColor(1, 1, 1)
	panel:Show()

	if panel.maxPages > 1 then
		panel.PrevPageButton:Show()
		setPage(panel, 1)
	end

	C.category = panel.tag
end

local onTabClick = function(tab)
	local panel = activeTab.panel
	activeTab.Text:SetTextColor(1, 0.82, 0)

	for i = 1, panel.maxPages do
		panel[i]:Hide()
	end

	if panel.maxPages > 1 then
		panel.PrevPageButton:Hide()
	end

	setActiveTab(tab)

	ns.HideSpellList()
end

local function CreateOptionPanel(name, text, subText)
	local panel = CreateFrame("Frame", name, ShestakUIOptionsPanel)
	panel:SetSize(600, 670)
	panel:SetPoint("RIGHT", 0, 10)
	panel:EnableMouseWheel(true)
	panel:Hide()

	panel.Title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
	panel.Title:SetPoint("TOPLEFT", 8, -16)
	panel.Title:SetText(text)

	panel.subText = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
	panel.subText:SetPoint("TOPLEFT", panel.Title, "BOTTOMLEFT", 0, -8)
	panel.subText:SetJustifyH("LEFT")
	panel.subText:SetJustifyV("TOP")
	panel.subText:SetSize(570, 30)
	panel.subText:SetText(subText)

	return panel
end

ns.addCategory = function(name, text, subText, num)
	local tab = CreateFrame("Button", nil, ShestakUIOptionsPanel)
	tab:SetPoint("TOPLEFT", 11, -offset)
	tab:SetSize(168, 22)

	tab.Text = tab:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	tab.Text:SetPoint("LEFT", tab, 8, 0)
	tab.Text:SetText(text)
	tab.Text:SetSize(160, 20)
	tab.Text:SetJustifyH("LEFT")

	tab:SetScript("OnMouseUp", onTabClick)
	offset = (offset + 24)

	local tag = strlower(name)
	local numPages = num or 1
	local panel -- first page, the others are in panel[i]
	for i = 1, numPages do
		local pageName = i == 1 and name or name..i
		local page = CreateOptionPanel(baseName..pageName, text, subText)
		tinsert(panels, page)
		ShestakUIOptionsPanel[strlower(pageName)] = page

		-- Second page of general holds the media options
		page.tag = pageName == "general2" and "media" or tag

		panel = panel or page
		panel[i] = page
	end
	panel.maxPages = numPages

	tab.panel = panel
	panel.tab = tab

	if numPages > 1 then
		local PrevPageButton = CreateFrame("Button", baseName..name.."PrevButton", ShestakUIOptionsPanel)
		PrevPageButton:SetPoint("TOPRIGHT", -45, -44)
		PrevPageButton:SetSize(28, 28)
		PrevPageButton:SetHighlightTexture("Interface\Buttons\UI-Common-MouseHilight")
		PrevPageButton:Hide()
		PrevPageButton:Disable()

		local pageText = PrevPageButton:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
		pageText:SetPoint("RIGHT", PrevPageButton, "LEFT", -5, 0)
		panel.pageText = pageText

		local NextPageButton = CreateFrame("Button", baseName..name.."NextButton", PrevPageButton)
		NextPageButton:SetPoint("LEFT", PrevPageButton, "RIGHT", 5, 0)
		NextPageButton:SetSize(28, 28)
		NextPageButton:SetHighlightTexture("Interface\Buttons\UI-Common-MouseHilight")

		panel.currentPage = 1

		PrevPageButton:SetScript("OnClick", function()
			setPage(panel, panel.currentPage - 1)
		end)

		NextPageButton:SetScript("OnClick", function()
			setPage(panel, panel.currentPage + 1)
		end)

		tinsert(ns.NextPrevButtons, PrevPageButton)
		tinsert(ns.NextPrevButtons, NextPageButton)

		panel.PrevPageButton = PrevPageButton
		panel.NextPageButton = NextPageButton

		local function onPageMouseWheel(_, delta)
			if delta > 0 and panel.currentPage > 1 then
				PrevPageButton:Click()
			elseif delta < 0 and panel.currentPage < numPages then
				NextPageButton:Click()
			end
		end

		for i = 1, numPages do
			panel[i]:SetScript("OnMouseWheel", onPageMouseWheel)
		end
	end
end

ns.addSubCategory = function(category, name)
	local header = category:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
	header:SetText(name)
	header:SetTextColor(179/255, 211/255, 243/255)

	local line = category:CreateTexture(nil, "ARTWORK")
	line:SetSize(500, 1)
	line:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 0, -4)
	line:SetColorTexture(0.37, 0.3, 0.3, 1)

	return header, line
end

-- [[ Init ]]

local function displaySettings()
	for _, box in pairs(checkboxes) do
		box:SetChecked(C[box.group][box.option])
		if box.children then toggleChildren(box, box:GetChecked()) end
	end

	userChangedSlider = false

	for _, slider in pairs(sliders) do
		local value = C[slider.group][slider.option]
		if T.screenHeight > 1200 and (slider.group == "font" and slider.option ~= "nameplates_font_size") or slider.option == "pixel_font_size" then
			value = value / T.mult
		end
		slider:SetValue(value)
		slider.textInput:SetText(floor(value * 1000) / 1000)
		slider.textInput:SetCursorPosition(0)
		slider.oldValue = value
	end

	userChangedSlider = true

	for _, editbox in pairs(editboxes) do
		editbox:SetText(C[editbox.group][editbox.option])
		editbox:SetCursorPosition(0)
		editbox.oldValue = C[editbox.group][editbox.option]
	end

	for _, dropdown in pairs(dropdowns) do
		local text = DropDownText[C[dropdown.group][dropdown.option]] or C[dropdown.group][dropdown.option] or ""
		UIDropDownMenu_SetText(dropdown, text)
		dropdown.selectedValue = C[dropdown.group][dropdown.option]
		dropdown.oldValue = C[dropdown.group][dropdown.option]
	end
end

local init = CreateFrame("Frame")
init:RegisterEvent("PLAYER_LOGIN")
init:SetScript("OnEvent", function()
	if not ShestakUI then return end

	T, C = unpack(ShestakUI)

	local ShestakUIOptionsPanel = ShestakUIOptionsPanel

	StaticPopupDialogs.PERCHAR = {
		text = L_GUI_PER_CHAR,
		OnAccept = function()
			if ShestakUIOptionsPanel.ProfileBox:GetChecked() then
				ShestakUIOptionsGlobal[realm][name] = true
			else
				ShestakUIOptionsGlobal[realm][name] = false
			end
			ReloadUI()
		end,
		OnCancel = function()
			if ShestakUIOptionsPanel.ProfileBox:GetChecked() then
				ShestakUIOptionsPanel.ProfileBox:SetChecked(false)
			else
				ShestakUIOptionsPanel.ProfileBox:SetChecked(true)
			end
		end,
		button1 = ACCEPT,
		button2 = CANCEL,
		timeout = 0,
		whileDead = 1,
		preferredIndex = 5,
	}

	ShestakUIOptionsPanel.ProfileBox:SetChecked(ShestakUIOptionsGlobal[realm][name])
	ShestakUIOptionsPanel.ProfileBox:SetScript("OnClick", function()
		StaticPopup_Show("PERCHAR")
	end)

	ShestakUIOptionsPanel:SetTemplate("Transparent")

	local sunFrame = CreateFrame("Frame", nil, ShestakUIOptionsPanel)
	sunFrame:SetPoint("LEFT", 10, 9)
	sunFrame:SetSize(175, 670)
	sunFrame:CreateBackdrop("Overlay")
	sunFrame.backdrop:SetPoint("TOPLEFT", 0, 3)
	sunFrame.backdrop:SetPoint("BOTTOMRIGHT", -2, -4)

	T.SkinCheckBox(ShestakUIOptionsPanel.ProfileBox)

	for _, panel in pairs(panels) do
		panel:CreateBackdrop("Overlay")
		panel.backdrop:SetPoint("TOPLEFT", -10, 2)
		panel.backdrop:SetPoint("BOTTOMRIGHT", -10, -5)
	end

	for _, button in pairs(ns.buttons) do
		button:SkinButton()
	end

	for _, button in pairs(ns.NextPrevButtons) do
		T.SkinNextPrevButton(button, nil, "Any")
	end

	for _, box in pairs(checkboxes) do
		T.SkinCheckBox(box)
	end

	for _, slider in pairs(sliders) do
		T.SkinSlider(slider)
		T.SkinEditBox(slider.textInput)
	end

	for _, picker in pairs(colourpickers) do
		local value = C[picker.group][picker.option]
		picker:SetTemplate("Transparent")
		picker:SetBackdropBorderColor(unpack(value))
		picker:SetBackdropColor(value[1], value[2], value[3], 0.3)
	end

	for _, editbox in pairs(editboxes) do
		T.SkinEditBox(editbox)
	end

	for _, dropdown in pairs(dropdowns) do
		T.SkinDropDownBox(dropdown)
	end

	local title = ShestakUIOptionsPanel:CreateFontString("UIConfigTitleVer", "OVERLAY", "GameFontNormal")
	title:SetPoint("TOP", 0, -10)
	title:SetText("ShestakUI "..T.version)

	setActiveTab(ShestakUIOptionsPanel.general.tab)

	displaySettings()
end)