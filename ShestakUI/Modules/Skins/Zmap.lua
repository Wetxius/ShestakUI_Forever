local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.zmap ~= true then return end

----------------------------------------------------------------------------------------
--	Zmap skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("Zmap") then return end

	-- The addon colors its panels, how much you can see through them is one of its options
	local function SkinPanel(panel)
		local r, g, b, a = panel:GetBackdropColor()
		panel:SetTemplate("Transparent")
		panel:SetBackdropColor(r, g, b, a)
	end

	local function SkinButton(button)
		button:SetTemplate("Overlay")
		button:HookScript("OnEnter", T.SetModifiedBackdrop)
		button:HookScript("OnLeave", T.SetOriginalBackdrop)
	end

	-- Panel on the left side
	local function SkinLayers(panel)
		SkinPanel(panel)
		SkinPanel(panel.tab)
		T.SkinNextPrevButton(panel.foldButton, true)

		for _, row in next, panel.rows do
			if row.fold then
				T.SkinExpandTexture(row.fold)
			end
		end
	end

	-- Quest log on the right side
	local function SkinQuestCheck(check)
		check:CreateBackdrop("Overlay")
		check.backdrop:ClearAllPoints()
		check.backdrop:SetPoint("TOPLEFT", 6, -3) -- below the symbol of the zone
		check.backdrop:SetSize(13, 13)
		check.box:SetTexture(nil)
		check.mark:SetColorTexture(1, 0.82, 0, 0.8)
		check.mark:SetInside(check.backdrop)
	end

	local function SkinQuests(panel)
		local _, bar, view, back, go, track, share, abandon = panel:GetChildren()
		local list = view:GetChildren()

		SkinPanel(panel)
		SkinPanel(panel.tab)
		T.SkinNextPrevButton(panel.foldButton)
		T.SkinEditBox(bar.search)
		SkinButton(bar.fold)
		SkinButton(bar.sort)
		SkinButton(back)
		SkinButton(go)
		SkinButton(track)
		SkinButton(share)
		SkinButton(abandon)

		-- Zones and quests, the addon adds rows when they are needed
		local function SkinRows()
			for _, row in next, {list:GetChildren()} do
				if not row.isSkinned then
					row.isSkinned = true
					if row.fold then
						T.SkinExpandTexture(row.fold)
					elseif row.check then
						SkinQuestCheck(row.check)
					end
				end
			end
		end
		hooksecurefunc(panel.title, "SetText", SkinRows) -- set each time the list is filled
		SkinRows()
	end

	-- The window is created when it is opened for the first time
	local function SkinWindow()
		if not ZmapFrame or ZmapFrame.isSkinned then return end
		ZmapFrame.isSkinned = true

		local _, close, _, _, results = ZmapFrame:GetChildren()
		local full, blizzardMap, center, pins, search = ZmapFrame.header:GetChildren()

		SkinPanel(ZmapFrame)
		T.SkinCloseButton(close)
		SkinButton(full)
		SkinButton(blizzardMap)
		SkinButton(center)
		SkinButton(pins)
		T.SkinEditBox(search)
		SkinPanel(results)
		SkinLayers(ZmapFrame.layersPanel)
		SkinQuests(ZmapFrame.questsPanel)
	end

	ZmapToggleButton:HookScript("OnClick", SkinWindow) -- key of the map
	ZmapQuestsButton:HookScript("OnClick", SkinWindow) -- key of the quest log
	hooksecurefunc("Zmap_Toggle", SkinWindow) -- keys of the addon
	hooksecurefunc("Zmap_ToggleQuests", SkinWindow)
	hooksecurefunc(SlashCmdList, "ZMAP", SkinWindow)
	hooksecurefunc("SetItemRef", SkinWindow) -- link to a place
end)
