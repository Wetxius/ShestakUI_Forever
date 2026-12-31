local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.global_ignore_list ~= true then return end

----------------------------------------------------------------------------------------
--	Global Ignore List skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("GlobalIgnoreList") then return end

	local function SkinChild(child)
		local name = child:GetName()
		if child:IsObjectType("CheckButton") then
			T.SkinCheckBox(child, 26)
			return true
		elseif name and name:find("Header") then
			child:StripTextures()
			child:CreateBackdrop("Overlay")
			child.backdrop:SetPoint("TOPLEFT", 2, 0)
			child.backdrop:SetPoint("BOTTOMRIGHT", -2, 0)
			return true
		elseif child:IsObjectType("Button") then
			local point, anchor, relativePoint, x, y = child:GetPoint()
			if child.Left and x == 0 and (point == "LEFT" or point == "RIGHT") then -- buttons in a row
				child:SetPoint(point, anchor, relativePoint, point == "LEFT" and 3 or -3, y)
			end
		elseif child.EditBox and not child.backdrop then -- text box with more than one line
			child:StripTextures()
			child:CreateBackdrop("Overlay")
		end
	end

	-- The window is created when it is opened for the first time
	hooksecurefunc("PanelTemplates_SetNumTabs", function(self)
		if not GIL or self ~= GIL or GIL.isSkinned then return end
		GIL.isSkinned = true

		T.SkinFrame(GIL)
		for i = 1, 5 do
			local tab = _G["GILTab"..i]
			T.SkinTab(tab)
			if i > 1 then
				tab:ClearAllPoints()
				tab:SetPoint("LEFT", _G["GILTab"..i - 1], "RIGHT", 1, 0)
			end
		end

		for _, page in next, {GILFrame1, GILFrame2, GILFrame2Edit, GILFrame2Block, GILFrame3, GILFrameNotes, GILFrameNotesEdit, GILFrameGuild} do
			page:StripTextures()
			page:SetFrameLevel(page:GetFrameLevel() + 1)
			page:CreateBackdrop("Overlay")
			page.backdrop:SetAllPoints()
			T.SkinWidgets(page, SkinChild)
		end
		GILFrameNotesFilterPanel:SetTemplate("Overlay")
	end)

	-- Everything else is created when it is needed
	local function SkinPopup(popup)
		popup:SetTemplate("Transparent")
		popup:SetBackdropColor(unpack(C.media.backdrop_color)) -- solid, it opens on top of the lists
		T.SkinWidgets(popup)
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
		local skin = type(name) == "string" and (skins[name] or name:find("^GIL_Dialog") and SkinPopup)
		if skin then
			C_Timer.After(0, function() -- the addon adds its backdrop and buttons first
				skin(_G[name])
			end)
		end
	end)
end)
