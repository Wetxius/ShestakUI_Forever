local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.global_ignore_list ~= true then return end

----------------------------------------------------------------------------------------
--	Global Ignore List skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("GlobalIgnoreList") then return end

	local pages = {
		GILFrame1 = 6, -- number of column headers
		GILFrame2 = 4,
		GILFrame2Block = 2,
		GILFrame2Edit = 0,
		GILFrame3 = 0,
		GILFrameGuild = 4,
		GILFrameNotes = 6,
		GILFrameNotesEdit = 0
	}

	local scrollBars = {
		"GILIgnoreScrollFrameScrollBar",
		"GILFilterScrollFrameScrollBar",
		"GILBlockScrollFrameScrollBar",
		"GILSlate3ScrollBar",
		"GILGuildScrollFrameScrollBar",
		"GILNotesScrollFrameScrollBar"
	}

	local buttons = {
		"GILFrame1AddButton",
		"GILFrame1IgnoreButton",
		"GILFrame1PruneButton",
		"GILFrame1ShareButton",
		"GILFrame2BlockButton",
		"GILFrame2BlockCloseButton",
		"GILFrame2BlockEdit",
		"GILFrame2CreateButton",
		"GILFrame2EditCancelButton",
		"GILFrame2EditFilterHelp",
		"GILFrame2EditLinkHelp",
		"GILFrame2EditSaveButton",
		"GILFrame2EditTestHelp",
		"GILFrame2EditTestTest",
		"GILFrame2RemoveButton",
		"GILFrame2ResetButton",
		"GILFrame2ShareButton",
		"GILFrameGuildAdd",
		"GILFrameGuildExcluded",
		"GILFrameGuildRemove",
		"GILFrameGuildScan",
		"GILFrameGuildShare",
		"GILFrameNotesAdd",
		"GILFrameNotesEditCancel",
		"GILFrameNotesEditDelete",
		"GILFrameNotesEditKOSHelp",
		"GILFrameNotesEditSave",
		"GILFrameNotesFilter",
		"GILFrameNotesRemove",
		"GILFrameNotesShare"
	}

	local checkBoxes = {
		"GILFrame2Active",
		"GILFrame3AskNote",
		"GILFrame3EnableFilter",
		"GILFrame3GuildEnable",
		"GILFrame3GuildMsg",
		"GILFrame3HackLFG",
		"GILFrame3HackUnit",
		"GILFrame3IgnoreResponse",
		"GILFrame3InvertFilter",
		"GILFrame3KoSEnable",
		"GILFrame3LFGIgnored",
		"GILFrame3Minimap",
		"GILFrame3NoteGroupWarn",
		"GILFrame3OpenUI",
		"GILFrame3SameFaction",
		"GILFrame3SameServer",
		"GILFrame3ShowDeclines",
		"GILFrame3SkipGuild",
		"GILFrame3SkipParty",
		"GILFrame3SkipPrivate",
		"GILFrame3SkipYourself",
		"GILFrame3SyncMsgs",
		"GILFrame3SyncWarning",
		"GILFrame3TrackChanges",
		"GILFrame3UpdateFilter",
		"GILFrameNotesEditHideLFG",
		"GILFrameNotesEditKOS"
	}

	local dropDowns = {
		"GILFrame3FloodMenu",
		"GILFrame3KoSSoundMenu",
		"GILFrame3StrataMenu",
		"GILFrameNotesEditFaction",
		"GILFrameNotesEditStanding"
	}

	local function SkinWindow()
		T.SkinFrame(GIL)

		for i = 1, 5 do
			local tab = _G["GILTab"..i]
			T.SkinTab(tab)
			if i > 1 then
				tab:ClearAllPoints()
				tab:SetPoint("LEFT", _G["GILTab"..i - 1], "RIGHT", 1, 0)
			end
		end

		for name, numHeaders in next, pages do
			local page = _G[name]
			page:StripTextures()
			page:SetFrameLevel(page:GetFrameLevel() + 1)
			page:CreateBackdrop("Overlay")
			page.backdrop:SetAllPoints()

			for i = 1, numHeaders do
				local header = _G[name.."Header"..i]
				header:StripTextures()
				header:CreateBackdrop("Overlay")
				header.backdrop:SetPoint("TOPLEFT", 2, 0)
				header.backdrop:SetPoint("BOTTOMRIGHT", -2, 0)
			end
		end

		for i = 1, #scrollBars do
			T.SkinScrollBar(_G[scrollBars[i]])
		end

		for i = 1, #buttons do
			_G[buttons[i]]:SkinButton()
		end

		for i = 1, #checkBoxes do
			local checkBox = _G[checkBoxes[i]]
			if checkBox then
				T.SkinCheckBox(checkBox, 26)
			end
		end

		for i = 1, #dropDowns do
			T.SkinDropDownBox(_G[dropDowns[i]])
		end

		T.SkinEditBox(GILFrame2EditDescField)
		T.SkinEditBox(GILFrame2EditLinkField)
		T.SkinEditBox(GILFrame3Exp)

		-- Text boxes with more than one line
		for _, field in next, {GILFrame2EditFilterField, GILFrame2EditTestField, GILFrameNotesEditNote} do
			field:StripTextures()
			field:CreateBackdrop("Overlay")
			T.SkinScrollBar(field.ScrollBar)
		end

		-- Filter of the notes, its four dropdowns and the button have no name
		local standing, faction, kos, group, clear = GILFrameNotesFilterPanel:GetChildren()
		T.SkinDropDownBox(standing)
		T.SkinDropDownBox(faction)
		T.SkinDropDownBox(kos)
		T.SkinDropDownBox(group)
		clear:SkinButton()
		GILFrameNotesFilterPanel:SetTemplate("Overlay")

		-- Buttons that touch each other
		GILFrame1IgnoreButton:SetPoint("RIGHT", GILFrame1AddButton, "LEFT", -3, 0)
		GILFrame1PruneButton:SetPoint("RIGHT", GILFrame1IgnoreButton, "LEFT", -3, 0)
		GILFrame2RemoveButton:SetPoint("RIGHT", GILFrame2CreateButton, "LEFT", -3, 0)
		GILFrame2BlockButton:SetPoint("RIGHT", GILFrame2RemoveButton, "LEFT", -3, 0)
		GILFrame2ShareButton:SetPoint("LEFT", GILFrame2ResetButton, "RIGHT", 3, 0)
		GILFrame2EditSaveButton:SetPoint("RIGHT", GILFrame2EditCancelButton, "LEFT", -3, 0)
		GILFrame2BlockEdit:SetPoint("RIGHT", GILFrame2BlockCloseButton, "LEFT", -3, 0)
		GILFrameGuildRemove:SetPoint("RIGHT", GILFrameGuildAdd, "LEFT", -3, 0)
		GILFrameNotesRemove:SetPoint("RIGHT", GILFrameNotesAdd, "LEFT", -3, 0)
		GILFrameNotesFilter:SetPoint("LEFT", GILFrameNotesShare, "RIGHT", 3, 0)
		GILFrameNotesEditSave:SetPoint("RIGHT", GILFrameNotesEditCancel, "LEFT", -3, 0)
	end

	-- The window is created when it is opened for the first time
	hooksecurefunc("PanelTemplates_SetNumTabs", function(self)
		if not GIL or self ~= GIL or GIL.isSkinned then return end
		GIL.isSkinned = true
		SkinWindow()
	end)

	-- Everything else is created when it is needed
	local function SkinPopup(popup)
		popup:SetTemplate("Transparent")
		popup:SetBackdropColor(unpack(C.media.backdrop_color)) -- solid, it opens on top of the lists
	end

	local function SkinDialog(dialog)
		SkinPopup(dialog)
		T.SkinEditBox(dialog.edit)
		dialog.button1:SkinButton()
		dialog.button2:SkinButton()
	end

	local skins = {
		GIL_ContextMenu = SkinPopup,
		GILLFGButton = function(button) -- group finder
			button:SkinButton()
		end,
		GILLFGTooltip = function(tooltip) -- group finder
			tooltip.NineSlice:SetAlpha(0)
			tooltip:CreateBackdrop("Transparent")
			tooltip.backdrop:SetAllPoints()
		end
	}

	hooksecurefunc("CreateFrame", function(_, name)
		local skin = type(name) == "string" and (skins[name] or name:find("^GIL_Dialog") and SkinDialog)
		if skin then
			C_Timer.After(0, function() -- the addon adds its backdrop and buttons first
				skin(_G[name])
			end)
		end
	end)
end)
