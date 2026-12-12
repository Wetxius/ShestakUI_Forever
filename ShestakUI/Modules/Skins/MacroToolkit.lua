local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.macro_toolkit ~= true then return end

----------------------------------------------------------------------------------------
--	Macro Toolkit skin
----------------------------------------------------------------------------------------
local function SkinButtons(...)
	for i = 1, select("#", ...) do
		local button = _G[select(i, ...)]
		if button and not button.isSkinned then
			button:SkinButton()
			button.isSkinned = true
		end
	end
end

local function SkinScrollBars(...)
	for i = 1, select("#", ...) do
		local scrollBar = _G[select(i, ...)]
		if scrollBar and not scrollBar.isSkinned then
			T.SkinScrollBar(scrollBar)
			scrollBar.isSkinned = true
		end
	end
end

-- Text areas with the tooltip backdrop
local function SkinTextBackgrounds(...)
	for i = 1, select("#", ...) do
		local frame = _G[select(i, ...)]
		if frame and not frame.isSkinned then
			frame:SetTemplate("Overlay")
			frame.isSkinned = true
		end
	end
end

local function SkinEditBox(name)
	local editBox = _G[name]
	if editBox and not editBox.isSkinned then
		T.SkinEditBox(editBox)
		editBox.backdrop:SetPoint("TOPLEFT", -4, 0)
		editBox.backdrop:SetPoint("BOTTOMRIGHT", 0, 0)
		editBox.isSkinned = true
	end
end

-- Popups with a dialog backdrop or the old macro popup textures
local function SkinPopup(name)
	local frame = _G[name]
	if frame and not frame.isSkinned then
		frame:StripTextures()
		frame:SetTemplate("Transparent")
		frame.isSkinned = true
	end
	return frame
end

-- Macro and icon buttons (SelectorButtonTemplate). The icon is the normal texture, so only
-- the empty slot art is removed, and the selected macro keeps its own highlight.
local function SkinIconButton(button)
	if not button or button.isSkinned then return end

	for _, region in next, {button:GetRegions()} do
		if region:IsObjectType("Texture") and region ~= button.Icon and region:GetDrawLayer() == "BACKGROUND" then
			region:SetTexture("")
		end
	end
	button:SetTemplate("Default")

	if button.Icon then
		button.Icon:ClearAllPoints()
		button.Icon:SetPoint("TOPLEFT", 2, -2)
		button.Icon:SetPoint("BOTTOMRIGHT", -2, 2)
		button.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
	end

	local highlight = button:GetHighlightTexture()
	if highlight then
		highlight:SetColorTexture(1, 1, 1, 0.3)
		highlight:SetInside()
	end

	if button.SelectedTexture then
		button.SelectedTexture:SetColorTexture(0, 1, 0, 0.3)
		button.SelectedTexture:SetInside()
	end

	button.isSkinned = true
end

-- "Toolkit" button on the Blizzard macro frame, placed between Delete and New
local function SkinToolkitButton()
	local button = MacroToolkitOpen
	if not button or button.isSkinned or not MacroDeleteButton or not MacroNewButton then return end

	button:SkinButton()
	button:ClearAllPoints()
	button:SetPoint("LEFT", MacroDeleteButton, "RIGHT", 3, 0)
	button:SetPoint("RIGHT", MacroNewButton, "LEFT", -3, 0)
	button.isSkinned = true
end

local function SkinMainFrame()
	local frame = MacroToolkitFrame
	if not frame or frame.isSkinned then return end

	T.SkinFrame(frame)
	if MacroToolkitButtonScroll then
		MacroToolkitButtonScroll:StripTextures()
	end

	local lastTab
	for i = 1, 3 do
		local tab = _G["MacroToolkitFrameTab"..i]
		if tab then
			tab:SkinButton(true)
			tab:SetHeight(22)
			if tab.Text then
				tab.Text:SetAllPoints(tab)
			end
			tab:ClearAllPoints()
			if lastTab then
				tab:SetPoint("LEFT", lastTab, "RIGHT", 4, 0)
			else
				tab:SetPoint("TOPLEFT", frame, "TOPLEFT", 10, -32)
			end
			lastTab = tab
		end
	end

	SkinButtons(
		"MacroToolkitSave", "MacroToolkitCancel", "MacroToolkitEdit",
		"MacroToolkitDelete", "MacroToolkitMacroBox", "MacroToolkitExtend", "MacroToolkitShorten", "MacroToolkitBind",
		"MacroToolkitNew", "MacroToolkitExit",
		"MacroToolkitConditions", "MacroToolkitOptionsButton", "MacroToolkitCustom",
		"MacroToolkitBackup", "MacroToolkitRestore", "MacroToolkitClear", "MacroToolkitShare",
		"MacroToolkitAddScript", "MacroToolkitAddSlot"
	)
	SkinScrollBars(
		"MacroToolkitButtonScrollScrollBar",
		"MacroToolkitScrollFrameScrollBar",
		"MacroToolkitFauxScrollFrameScrollBar",
		"MacroToolkitErrorScrollFrameScrollBar"
	)
	SkinTextBackgrounds("MacroToolkitTextBg", "MacroToolkitErrorBg")

	-- The skinned arrow is smaller, so keep it and the Custom row centered on the tabs
	if MacroToolkitFlyout then
		T.SkinNextPrevButton(MacroToolkitFlyout)
		MacroToolkitFlyout:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -30)
		if MacroToolkitCustom then
			MacroToolkitCustom:ClearAllPoints()
			MacroToolkitCustom:SetPoint("RIGHT", MacroToolkitFlyout, "LEFT", -3, 0)
		end
	end

	SkinIconButton(MacroToolkitSelMacroButton)

	frame.isSkinned = true
end

-- Up to 1000 macro buttons exist (Key bind only tab), so only skin the ones the current tab can show
local numSkinned = 0
local function SkinMacroButtons()
	local maxButtons = MacroToolkitFrame and MacroToolkitFrame.macroMax or 0
	for i = numSkinned + 1, maxButtons do
		SkinIconButton(_G["MacroToolkitButton"..i])
	end
	numSkinned = math.max(numSkinned, maxButtons)
end

-- Change Name/Icon and New
local function SkinIconPopup()
	local frame = SkinPopup("MacroToolkitPopup")
	if not frame or frame.isIconsSkinned then return end

	if MacroToolkitFrame then
		frame:SetPoint("TOPLEFT", MacroToolkitFrame, "TOPRIGHT", 3, 0)
	end

	SkinEditBox("MacroToolkitPopupEdit")
	SkinEditBox("MacroToolkitSearchBox")
	SkinButtons("MacroToolkitPopupOk", "MacroToolkitPopupCancel", "MacroToolkitPopupGoLarge")
	SkinScrollBars("MacroToolkitPopupIcons_ScrollFrameScrollBar")

	-- Icon buttons are created when the icon area changes size (Go Large / Go Small)
	local icons = MacroToolkitPopupIcons
	if icons and icons.icons and icons.internalFrame then
		local function SkinIcons()
			for _, button in pairs(icons.icons) do
				SkinIconButton(button)
			end
		end
		SkinIcons()
		icons.internalFrame:HookScript("OnSizeChanged", SkinIcons)
	end

	frame.isIconsSkinned = true
end

-- Conditions
local function SkinBuilderFrame()
	local frame = MacroToolkitBuilderFrame
	if not frame or frame.isSkinned then return end

	T.SkinFrame(frame)
	SkinButtons("MacroToolkitBuilderCancel", "MacroToolkitBuilderInsert")

	frame.isSkinned = true
end

-- Copy an extended macro from another character
local function SkinCopyFrame()
	local frame = MacroToolkitCopyFrame
	if not frame or frame.isSkinned then return end

	T.SkinFrame(frame)
	SkinTextBackgrounds("MacroToolkitCTextBg")
	SkinScrollBars("MacroToolkitCScrollFrameScrollBar", "MacroToolkitCFauxScrollFrameScrollBar")
	SkinButtons("MacroToolkitCopy", "MacroToolkitCExit")

	SkinIconButton(MacroToolkitCSelMacroButton)
	local i = 1
	while _G["MacroToolkitCButton"..i] do
		SkinIconButton(_G["MacroToolkitCButton"..i])
		i = i + 1
	end

	frame.isSkinned = true
end

-- Restore (backups)
local function SkinRestoreFrame()
	local frame = SkinPopup("MacroToolkitRestoreFrame")
	if not frame then return end

	if MacroToolkitFrame then
		frame:SetPoint("TOPLEFT", MacroToolkitFrame, "TOPRIGHT", 3, 0)
	end
	SkinButtons("MacroToolkitRestoreRestore", "MacroToolkitRestoreCancel", "MacroToolkitRestoreDelete")
end

-- Share
local function SkinSharePopup()
	if not SkinPopup("MacroToolkitSharePopup") then return end

	SkinEditBox("MacroToolkitShareEdit")
	SkinButtons("MacroToolkitShareOK", "MacroToolkitShareCancel")
end

-- Key Bindings
local function SkinBindingFrame()
	if not SkinPopup("MacroToolkitBindingFrame") then return end

	SkinButtons(
		"MacroToolkitBindButton1", "MacroToolkitBindButton2", "MacroToolkitUnbind",
		"MacroToolkitBindingOk", "MacroToolkitBindingCancel"
	)
	if MacroToolkitBindingProfile and not MacroToolkitBindingProfile.isSkinned then
		T.SkinCheckBox(MacroToolkitBindingProfile)
		MacroToolkitBindingProfile.isSkinned = true
	end
end

-- Custom slash command
local function SkinScriptFrame()
	local frame = MacroToolkitScriptFrame
	if not frame or frame.isSkinned then return end

	T.SkinFrame(frame)
	SkinTextBackgrounds("MacroToolkitScriptScrollBg", "MacroToolkitScriptErrorBg")
	SkinScrollBars("MacroToolkitScriptScrollScrollBar", "MacroToolkitScriptErrorsScrollBar")
	SkinButtons("MacroToolkitScriptSave", "MacroToolkitScriptDelete", "MacroToolkitScriptExit")

	frame.isSkinned = true
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	local MT = MacroToolkit
	if not C_AddOns.IsAddOnLoaded("MacroToolkit") or type(MT) ~= "table" then return end

	-- Macro Toolkit loads Blizzard_MacroUI and adds this button before PLAYER_LOGIN
	SkinToolkitButton()

	-- Macro Toolkit makes its main window on PLAYER_LOGIN and the other windows when first opened
	if MacroToolkitFrame then
		SkinMainFrame()
	elseif MT.CreateMTFrame then
		hooksecurefunc(MT, "CreateMTFrame", SkinMainFrame)
	end

	local hooks = {
		MacroFrameUpdate = SkinMacroButtons,
		CreateMTPopup = SkinIconPopup,
		CreateBuilderFrame = SkinBuilderFrame,
		CreateCopyFrame = SkinCopyFrame,
		CreateRestoreFrame = SkinRestoreFrame,
		CreateSharePopup = SkinSharePopup,
		CreateBindingFrame = SkinBindingFrame,
		CreateScriptFrame = SkinScriptFrame,
	}
	for method, func in pairs(hooks) do
		if type(MT[method]) == "function" then
			hooksecurefunc(MT, method, func)
		end
	end
end)
