local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true then return end

----------------------------------------------------------------------------------------
--	AlertFrames skin
----------------------------------------------------------------------------------------
local function LoadSkin()
	local function forceAlpha(self, alpha, isForced)
		if alpha ~= 1 and isForced ~= true then
			self:SetAlpha(1, true)
		end
	end

	-- Keep the alert at full alpha. Alert frames are reused, so hook only once
	local function HookAlpha(frame)
		frame:SetAlpha(1)
		if not frame.hooked then
			hooksecurefunc(frame, "SetAlpha", forceAlpha)
			frame.hooked = true
		end
	end

	local function CreateAlertBackdrop(frame, left, right)
		if not frame.backdrop then
			frame:CreateBackdrop("Transparent")
			frame.backdrop:SetPoint("TOPLEFT", frame, "TOPLEFT", left, -6)
			frame.backdrop:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", right, 6)
		end
	end

	local function CreateIconBorder(frame, icon, level)
		if not icon.b then
			icon.b = CreateFrame("Frame", nil, frame)
			icon.b:SetTemplate("Default")
			if level then
				icon.b:SetFrameLevel(level)
			end
			icon.b:SetPoint("TOPLEFT", icon, "TOPLEFT", -2, 2)
			icon.b:SetPoint("BOTTOMRIGHT", icon, "BOTTOMRIGHT", 2, -2)
			icon:SetParent(icon.b)
		end
	end

	local function SkinAchievementAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, -1, -2)

		-- Background
		frame.Background:SetTexture(nil)
		frame.glow:Kill()
		frame.shine:Kill()
		frame.GuildBanner:Kill()
		frame.GuildBorder:Kill()

		-- Text
		frame.Unlocked:SetTextColor(1, 1, 1)
		frame.Name:SetTextColor(1, 0.8, 0)

		-- Icon
		frame.Icon.Texture:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon.Overlay:Kill()
		frame.Icon.Texture:ClearAllPoints()
		frame.Icon.Texture:SetPoint("LEFT", frame, 8, 0)

		CreateIconBorder(frame, frame.Icon.Texture)
	end
	hooksecurefunc(AchievementAlertSystem, "setUpFunction", SkinAchievementAlert)

	local function SkinCriteriaAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, -9, 5)

		frame.Unlocked:SetTextColor(1, 1, 1)
		frame.Name:SetTextColor(1, 0.8, 0)
		frame.Background:Kill()
		frame.glow:Kill()
		frame.shine:Kill()
		frame.Icon.Bling:Kill()
		frame.Icon.Overlay:Kill()

		-- Icon
		frame.Icon.Texture:SetSize(27, 27)
		frame.Icon.Texture:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon.Texture:ClearAllPoints()
		frame.Icon.Texture:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon.Texture)
	end
	hooksecurefunc(CriteriaAlertSystem, "setUpFunction", SkinCriteriaAlert)
	hooksecurefunc(MonthlyActivityAlertSystem, "setUpFunction", SkinCriteriaAlert)

	local function SkinDungeonCompletionAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 31, -35)

		if frame.glowFrame then
			frame.glowFrame:Kill()

			if frame.glowFrame.glow then
				frame.glowFrame.glow:Kill()
			end
		end

		if frame.shine then frame.shine:Kill() end
		if frame.raidArt then frame.raidArt:Kill() end
		if frame.heroicIcon then frame.heroicIcon:Kill() end
		if frame.dungeonArt then frame.dungeonArt:Kill() end
		if frame.dungeonArt1 then frame.dungeonArt1:Kill() end
		if frame.dungeonArt2 then frame.dungeonArt2:Kill() end
		if frame.dungeonArt3 then frame.dungeonArt3:Kill() end
		if frame.dungeonArt4 then frame.dungeonArt4:Kill() end

		-- Icon
		frame.dungeonTexture:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.dungeonTexture:SetDrawLayer("OVERLAY")
		frame.dungeonTexture:ClearAllPoints()
		frame.dungeonTexture:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.dungeonTexture)
	end
	hooksecurefunc(DungeonCompletionAlertSystem, "setUpFunction", SkinDungeonCompletionAlert)

	local function SkinGuildChallengeAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, -2, -2)

		-- Background
		local region = select(2, frame:GetRegions())
		if region:GetObjectType() == "Texture" then
			if region:GetTexture() == 516664 then
				region:Kill()
			end
		end

		frame.glow:Kill()
		frame.shine:Kill()
		frame.EmblemBorder:Kill()

		-- Icon border
		frame.EmblemBackground:SetPoint("LEFT", frame.backdrop, 9, 0)
		frame.EmblemIcon:SetPoint("CENTER", frame.EmblemBackground, 0, 0)
		frame.EmblemBackground:SetDrawLayer("ARTWORK", 1)
		frame.EmblemIcon:SetDrawLayer("ARTWORK", 2)

		if not frame.EmblemBackground.b then
			CreateIconBorder(frame, frame.EmblemBackground)
			frame.EmblemIcon:SetParent(frame.EmblemBackground.b)
		end
	end
	hooksecurefunc(GuildChallengeAlertSystem, "setUpFunction", SkinGuildChallengeAlert)

	local function SkinInvasionAlert(frame)
		if not frame.isSkinned then
			HookAlpha(frame)
			CreateAlertBackdrop(frame, 4, -7)

			local region, icon = frame:GetRegions()
			if region and region:GetObjectType() == "Texture" then
				if region:GetAtlas() == "legioninvasion-Toast-Frame" then
					region:Kill()
				end
			end
			-- Icon border
			if icon and icon:GetObjectType() == "Texture" then
				if icon:GetTexture() == 236293 then
					CreateIconBorder(frame, icon)
					icon:SetDrawLayer("OVERLAY")
					icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
					icon:ClearAllPoints()
					icon:SetPoint("LEFT", frame.backdrop, 9, 0)
				end
			end

			frame.isSkinned = true
		end
	end
	hooksecurefunc(InvasionAlertSystem, "setUpFunction", SkinInvasionAlert)

	local function SkinScenarioAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 4, -7)

		-- Background
		for i = 1, frame:GetNumRegions() do
			local region = select(i, frame:GetRegions())
			if region:GetObjectType() == "Texture" then
				if region:GetAtlas() == "Toast-IconBG" or region:GetAtlas() == "Toast-Frame" then
					region:Kill()
				end
			end
		end

		frame.shine:Kill()
		frame.glowFrame:Kill()
		frame.glowFrame.glow:Kill()

		-- Icon
		frame.dungeonTexture:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.dungeonTexture:ClearAllPoints()
		frame.dungeonTexture:SetPoint("LEFT", frame.backdrop, 9, 0)
		frame.dungeonTexture:SetDrawLayer("OVERLAY")

		CreateIconBorder(frame, frame.dungeonTexture)
	end
	hooksecurefunc(ScenarioAlertSystem, "setUpFunction", SkinScenarioAlert)

	local function SkinWorldQuestCompleteAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 18, -22)

		-- Background
		frame.ToastBackground:Kill()
		frame.shine:Kill()

		-- Icon
		frame.QuestTexture:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.QuestTexture:SetDrawLayer("ARTWORK")
		frame.QuestTexture:SetPoint("LEFT", frame.backdrop, 8, 0)

		CreateIconBorder(frame, frame.QuestTexture)
	end
	hooksecurefunc(WorldQuestCompleteAlertSystem, "setUpFunction", SkinWorldQuestCompleteAlert)

	local function SkinGarrisonFollowerAlert(frame, _, _, _, quality)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 7, -10)

		frame.glow:Kill()
		frame.shine:Kill()
		frame.FollowerBG:SetAlpha(0)
		frame.DieIcon:SetAlpha(0)
		frame.PortraitFrame:ClearAllPoints()
		frame.PortraitFrame:SetPoint("LEFT", 12, -4)

		frame.PortraitFrame.PortraitRing:Hide()
		frame.PortraitFrame.PortraitRingQuality:SetTexture()
		frame.PortraitFrame.LevelBorder:SetAlpha(0)
		frame.PortraitFrame.Portrait:SetTexCoord(0.2, 0.85, 0.2, 0.85)

		local level = frame.PortraitFrame.Level
		level:ClearAllPoints()
		level:SetPoint("BOTTOM", frame.PortraitFrame, 0, 11)
		level:SetFontObject("SystemFont_Outline_Small")
		level:SetShadowOffset(0, 0)

		if not frame.squareBG then
			frame.squareBG = CreateFrame("Frame", nil, frame.PortraitFrame)
			frame.squareBG:SetFrameLevel(frame.PortraitFrame:GetFrameLevel()-1)
			frame.squareBG:SetPoint("TOPLEFT", 2, -2)
			frame.squareBG:SetPoint("BOTTOMRIGHT", -2, 10)
			frame.squareBG:SetTemplate("Default")
		end

		local cover = frame.PortraitFrame.PortraitRingCover
		if cover then
			cover:SetColorTexture(0.01, 0.01, 0.01)
			cover:SetAllPoints(frame.squareBG)
		end

		local color = ITEM_QUALITY_COLORS[quality]
		if color and quality > 1 then
			frame.Name:SetTextColor(color.r, color.g, color.b)
		end

		-- Background
		for i = 1, frame:GetNumRegions() do
			local region = select(i, frame:GetRegions())
			if region:GetObjectType() == "Texture" then
				if region:GetAtlas() == "Garr_MissionToast" then
					region:Kill()
				end
			end
		end
	end
	hooksecurefunc(GarrisonFollowerAlertSystem, "setUpFunction", SkinGarrisonFollowerAlert)

	local function SkinGarrisonShipFollowerAlert(frame)
		CreateAlertBackdrop(frame, 7, -10)

		frame.glow:Kill()
		frame.shine:Kill()
		frame.FollowerBG:SetAlpha(0)
		frame.DieIcon:SetAlpha(0)
		frame.Background:Kill()
	end
	hooksecurefunc(GarrisonShipFollowerAlertSystem, "setUpFunction", SkinGarrisonShipFollowerAlert)

	local function SkinGarrisonTalentAlert(frame)
		CreateAlertBackdrop(frame, 21, -25)

		frame:GetRegions():Hide()
		frame.glow:Kill()
		frame.shine:Kill()

		-- Icon
		frame.Icon:SetSize(50, 50)
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetDrawLayer("ARTWORK")
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(GarrisonTalentAlertSystem, "setUpFunction", SkinGarrisonTalentAlert)

	local function SkinGarrisonBuildingAlert(frame)
		CreateAlertBackdrop(frame, 7, -10)

		frame.glow:Kill()
		frame.shine:Kill()
		frame:GetRegions():Hide()

		-- Icon
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetDrawLayer("ARTWORK")
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(GarrisonBuildingAlertSystem, "setUpFunction", SkinGarrisonBuildingAlert)

	local function SkinGarrisonMissionAlert(frame)
		CreateAlertBackdrop(frame, 7, -10)

		frame.glow:Kill()
		frame.shine:Kill()
		frame.IconBG:Hide()
		frame.Background:Kill()

		-- Icon
		frame.MissionType:SetSize(45, 45)
		frame.MissionType:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.MissionType:SetDrawLayer("ARTWORK")
		frame.MissionType:ClearAllPoints()
		frame.MissionType:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.MissionType)

		frame.EncounterIcon:SetSize(45, 45)
		frame.EncounterIcon:SetOutside(frame.MissionType.b)
		frame.EncounterIcon.CircleMask:Hide()
		frame.EncounterIcon.PortraitBorder:Hide()
		frame.EncounterIcon.RareOverlay:Hide()
		frame.EncounterIcon.EliteOverlay:Hide()
		frame.EncounterIcon.Portrait:SetTexCoord(0.2, 0.85, 0.2, 0.85)
	end
	hooksecurefunc(GarrisonMissionAlertSystem, "setUpFunction", SkinGarrisonMissionAlert)

	local function SkinGarrisonShipMissionAlert(frame)
		CreateAlertBackdrop(frame, 7, -10)

		frame.Background:Kill()
		frame.glow:Kill()
		frame.shine:Kill()

		-- Icon
		frame.MissionType:SetSize(45, 45)
		frame.MissionType:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.MissionType:SetDrawLayer("ARTWORK")
		frame.MissionType:ClearAllPoints()
		frame.MissionType:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.MissionType)
	end
	hooksecurefunc(GarrisonShipMissionAlertSystem, "setUpFunction", SkinGarrisonShipMissionAlert)

	local function SkinGarrisonRandomMissionAlert(frame)
		CreateAlertBackdrop(frame, 7, -10)

		frame.Background:Kill()
		frame.Blank:Kill()
		frame.IconBG:Kill()
		frame.glow:Kill()
		frame.shine:Kill()

		-- Icon
		frame.MissionType:SetSize(45, 45)
		frame.MissionType:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.MissionType:SetDrawLayer("ARTWORK")
		frame.MissionType:ClearAllPoints()
		frame.MissionType:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.MissionType)
	end
	hooksecurefunc(GarrisonRandomMissionAlertSystem, "setUpFunction", SkinGarrisonRandomMissionAlert)

	local function SkinLegendaryItemAlert(frame)
		CreateAlertBackdrop(frame, 14, -18)

		frame.Background:Kill()
		frame.Background2:Kill()
		frame.Background3:Kill()
		frame.Ring1:Kill()
		frame.Particles3:Kill()
		frame.Particles2:Kill()
		frame.Particles1:Kill()
		frame.Starglow:Kill()
		frame.glow:Kill()
		frame.shine:Kill()

		-- Icon
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetDrawLayer("ARTWORK")
		frame.Icon:ClearAllPoints()
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(LegendaryItemAlertSystem, "setUpFunction", SkinLegendaryItemAlert)

	local function SkinLootWonAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 1, -5)

		frame.Background:Kill()
		frame.glow:Kill()
		frame.shine:Kill()
		frame.BGAtlas:Kill()
		frame.PvPBackground:Kill()
		frame.RatedPvPBackground:Kill()

		local lootItem = frame.lootItem
		lootItem.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		lootItem.Icon:SetDrawLayer("BORDER")
		lootItem.Icon:ClearAllPoints()
		lootItem.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)
		lootItem.IconBorder:Kill()
		lootItem.SpecRing:SetTexture("")

		CreateIconBorder(frame, lootItem.Icon)
	end
	hooksecurefunc(LootAlertSystem, "setUpFunction", SkinLootWonAlert)

	local function SkinLootUpgradeAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 1, -5)

		frame.Background:Kill()
		frame.BaseQualityBorder:Kill()
		frame.UpgradeQualityBorder:Kill()
		frame.BorderGlow:Kill()
		frame.Sheen:Kill()

		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetDrawLayer("BORDER", 5)
		frame.Icon:ClearAllPoints()
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon, 1)
	end
	hooksecurefunc(LootUpgradeAlertSystem, "setUpFunction", SkinLootUpgradeAlert)

	local function SkinMoneyWonAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, -13, 9)

		frame.Background:Kill()
		frame.IconBorder:Kill()
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		frame.Label:ClearAllPoints()
		frame.Label:SetPoint("CENTER", frame.backdrop, 0, 10)

		frame.Amount:ClearAllPoints()
		frame.Amount:SetPoint("CENTER", frame.backdrop, 0, -10)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(MoneyWonAlertSystem, "setUpFunction", SkinMoneyWonAlert)

	local function SkinHonorAwardedAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, -12, 9)

		frame.Background:Kill()
		frame.IconBorder:Kill()
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		frame.Label:ClearAllPoints()
		frame.Label:SetPoint("CENTER", frame.backdrop, 0, 10)

		frame.Amount:ClearAllPoints()
		frame.Amount:SetPoint("CENTER", frame.backdrop, 0, -10)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(HonorAwardedAlertSystem, "setUpFunction", SkinHonorAwardedAlert)

	local function SkinEntitlementDeliveredAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 10, -14)

		-- Background
		frame.Background:Kill()
		frame.glow:Kill()
		frame.shine:Kill()

		-- Icon
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:ClearAllPoints()
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(EntitlementDeliveredAlertSystem, "setUpFunction", SkinEntitlementDeliveredAlert)

	local function SkinRafRewardDeliveredAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 10, -14)

		-- Background
		frame.StandardBackground:Kill()
		frame.FancyBackground:Kill()
		frame.glow:Kill()
		frame.shine:Kill()

		-- Icon
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:ClearAllPoints()
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon)
	end

	hooksecurefunc(RafRewardDeliveredAlertSystem, "setUpFunction", SkinRafRewardDeliveredAlert)

	local function SkinDigsiteCompleteAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, -17, 13)

		frame.glow:Kill()
		frame.shine:Kill()
		frame:GetRegions():Hide()
		frame.DigsiteTypeTexture:SetPoint("LEFT", -10, -14)
	end

	hooksecurefunc(DigsiteCompleteAlertSystem, "setUpFunction", SkinDigsiteCompleteAlert)

	local function SkinNewRecipeLearnedAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 19, -23)

		frame.glow:Kill()
		frame.shine:Kill()
		frame:GetRegions():Hide()

		frame.Icon:SetMask("")
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetDrawLayer("BORDER", 5)
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)
		frame.Icon:SetSize(50, 50)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(NewRecipeLearnedAlertSystem, "setUpFunction", SkinNewRecipeLearnedAlert)
	hooksecurefunc(SkillLineSpecsUnlockedAlertSystem, "setUpFunction", SkinNewRecipeLearnedAlert)

	local function SkinNewPetMountAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 1, -5)

		frame.Background:Kill()
		frame.IconBorder:Kill()
		frame.glow:Kill()
		frame.shine:Kill()

		frame.Icon:SetMask("")
		frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
		frame.Icon:SetDrawLayer("BORDER", 5)
		frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)

		CreateIconBorder(frame, frame.Icon)
	end
	hooksecurefunc(NewPetAlertSystem, "setUpFunction", SkinNewPetMountAlert)
	hooksecurefunc(NewMountAlertSystem, "setUpFunction", SkinNewPetMountAlert)
	hooksecurefunc(NewToyAlertSystem, "setUpFunction", SkinNewPetMountAlert)
	hooksecurefunc(NewRuneforgePowerAlertSystem, "setUpFunction", SkinNewPetMountAlert)
	hooksecurefunc(NewCosmeticAlertFrameSystem, "setUpFunction", SkinNewPetMountAlert)
	hooksecurefunc(NewWarbandSceneAlertSystem, "setUpFunction", SkinNewPetMountAlert)

	local function SkinHousingItemAlert(frame)
		HookAlpha(frame)
		CreateAlertBackdrop(frame, 1, -5)

		frame.Background:Kill()
		frame:DisableDrawLayer("BORDER")
		frame.Glow:Kill()
		frame.LightRays:Kill()
		frame.LightRays2:Kill()
		frame.Divider:Kill()

		if frame.Icon then
			frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
			frame.Icon:SetDrawLayer("BORDER", 5)
			frame.Icon:ClearAllPoints()
			frame.Icon:SetPoint("LEFT", frame.backdrop, 9, 0)
			frame.Icon:SetSize(50, 50)

			CreateIconBorder(frame, frame.Icon)
		end
	end
	hooksecurefunc(HousingItemEarnedAlertFrameSystem, "setUpFunction", SkinHousingItemAlert)
	hooksecurefunc(InitiativeTaskCompleteAlertFrameSystem, "setUpFunction", SkinHousingItemAlert)

	hooksecurefunc("StandardRewardAlertFrame_AdjustRewardAnchors", function(frame)
		if frame.RewardFrames then
			for _, button in next, frame.RewardFrames do
				if not button.isSkinned then
					local icon, ring = button:GetRegions()
					icon:SetSize(18, 18)
					icon:SkinIcon(true)
					ring:Hide()
					button.isSkinned = true
				end
			end
		end
	end)

	-- Bonus Roll Money
	local frame = BonusRollMoneyWonFrame
	HookAlpha(frame)
	frame.Background:Kill()
	frame.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
	frame.IconBorder:Kill()
	CreateIconBorder(frame, frame.Icon)
	-- Create Backdrop
	frame:CreateBackdrop("Transparent")
	frame.backdrop:SetPoint("TOPLEFT", frame, "TOPLEFT", -9, 6)
	frame.backdrop:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 5, -6)

	-- Bonus Roll Loot
	frame = BonusRollLootWonFrame
	HookAlpha(frame)
	frame.Background:Kill()
	frame.glow:Kill()
	frame.shine:Kill()

	local lootItem = frame.lootItem
	lootItem.Icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
	lootItem.IconBorder:SetAlpha(0)
	CreateIconBorder(frame, lootItem.Icon, 1)
	-- Create Backdrop
	frame:CreateBackdrop("Transparent")
	frame.backdrop:SetPoint("TOPLEFT", frame, "TOPLEFT", -9, 6)
	frame.backdrop:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 5, -6)
end

tinsert(T.SkinFuncs["ShestakUI"], LoadSkin)