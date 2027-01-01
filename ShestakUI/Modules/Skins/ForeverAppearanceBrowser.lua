local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.forever_appearance_browser ~= true then return end

----------------------------------------------------------------------------------------
--	Forever Appearance Browser skin
----------------------------------------------------------------------------------------
local function SkinSets(panel)
	panel.Bg:SetAlpha(0)
	panel.LeftInset:StripTextures()
	panel.RightInset:StripTextures()
	panel.RightInset:CreateBackdrop("Overlay")
	panel.RightInset.backdrop:SetPoint("TOPLEFT", -2, -3) -- below the buttons
	panel.Details:StripTextures()

	T.SkinDropDownBox(panel.ArmorDropdown)
	T.SkinEditBox(panel.SearchBox, nil, 18)
	T.SkinFilter(panel.Filter)
	T.SkinScrollBar(panel.ScrollBar)
	panel.ViewToggle:SkinButton()
	panel.Details.ChestToggle:SkinButton()
	T.SkinNextPrevButton(panel.Grid.Prev, true)
	T.SkinNextPrevButton(panel.Grid.Next)

	for _, cell in next, panel.Grid.cells do
		local color = C.media.border_color
		cell.Border:SetAlpha(0)
		cell.Highlight:SetAlpha(0)
		cell.Card:CreateBackdrop("Overlay")

		hooksecurefunc(cell.Border, "SetAtlas", function(_, atlas)
			color = atlas == "transmog-wardrobe-border-uncollected" and {0.3, 0.3, 1} or C.media.border_color
			cell.Card.backdrop:SetBackdropBorderColor(unpack(color))
		end)

		cell:HookScript("OnEnter", function()
			cell.Card.backdrop:SetBackdropBorderColor(unpack(C.media.classborder_color))
		end)

		cell:HookScript("OnLeave", function()
			cell.Card.backdrop:SetBackdropBorderColor(unpack(color))
		end)
	end

	-- Items of the selected set, they are added when they are needed
	hooksecurefunc(panel, "Refresh", function()
		for _, button in next, panel.Details.Pieces do
			if not button.isSkinned then
				button.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
				button:CreateBackdrop("Default")
				button:StyleButton(nil, 0)
				button.isSkinned = true
			end
		end
	end)
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("ForeverAppearanceBrowser") then return end

	EventUtil.ContinueOnAddOnLoaded("Blizzard_Collections", function()
		C_Timer.After(0, function() -- the addon waits for this window too
			-- Tab with the items
			Menu.ModifyMenu("MENU_FOREVER_APPEARANCE_BROWSER_ARMOR", function(dropdown)
				if dropdown.isSkinned then return end
				dropdown.isSkinned = true
				T.SkinDropDownBox(dropdown)
			end)

			-- Tab with the sets
			Menu.ModifyMenu("MENU_FOREVER_APPEARANCE_BROWSER_SETS", function(filter)
				local panel = filter:GetParent()
				if panel.isSkinned then return end
				panel.isSkinned = true
				SkinSets(panel)
			end)
		end)
	end)
end)
