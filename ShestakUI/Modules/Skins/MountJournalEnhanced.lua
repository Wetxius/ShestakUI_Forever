local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.mount_journal_enhanced ~= true then return end

----------------------------------------------------------------------------------------
--	Mount Journal Enhanced skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("MountJournalEnhanced") then return end

	local function SkinIconButton(button, icon)
		button:SetNormalTexture(0)
		button:SetPushedTexture(0)
		button:CreateBackdrop("Default")
		button:StyleButton(nil, 0)
		icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		button.isSkinned = true
	end

	local function SkinButtons()
		MountJournalSearchBox:SetHeight(18) -- same as in our Collections skin, the addon makes it higher

		for _, child in next, {MountJournal:GetChildren()} do
			if not child.isSkinned then
				if child:GetAttribute("MJE_ToolbarIndex") and child.NormalTexture then
					SkinIconButton(child, child.Icon or child.texture)
				elseif child.Icon and child.MiddleMiddle then -- settings
					child:SkinButton()
					child:SetSize(18, 18)
					child:SetPoint("RIGHT", CollectionsJournal.CloseButton, "LEFT", -2, 0)
					child.Icon:SetInside(child, 3, 3)
					child.isSkinned = true
				end
			end
		end

		-- Blizzard button that is only shown by the addon
		local random = MountJournal.SummonRandomFavoriteSpellFrame
		if random and random.Button.Icon and not random.Button.isSkinned then
			random.Button.Border:SetAlpha(0)
			SkinIconButton(random.Button, random.Button.Icon)
		end
	end

	-- The buttons are created when the window is opened for the first time
	EventUtil.ContinueOnAddOnLoaded("Blizzard_Collections", function()
		MountJournal:HookScript("OnShow", function()
			C_Timer.After(0, SkinButtons)
		end)
	end)
end)
