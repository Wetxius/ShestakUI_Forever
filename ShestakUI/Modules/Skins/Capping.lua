local T, C, L = unpack(ShestakUI)
if C.skins.capping ~= true then return end

----------------------------------------------------------------------------------------
--	Capping skin
----------------------------------------------------------------------------------------
local SPACING = 7	-- Smallest gap that leaves room for the borders

local function CheckSpacing()
	local db = CappingFrame.db.profile
	local changed
	for _, option in pairs({"spacing", "iconOffset", "enemiesSpacing"}) do
		if db[option] and db[option] < SPACING then
			db[option] = SPACING
			changed = true
		end
	end
	return changed
end

local function SetFont(text)
	text:SetFont(C.font.stylization_font, C.font.stylization_font_size, C.font.stylization_font_style)
	text:SetShadowOffset(C.font.stylization_font_shadow and 1 or 0, C.font.stylization_font_shadow and -1 or 0)
end

local function SetBorder(backdrop, anchor)
	backdrop:SetTemplate("Default")
	backdrop:SetOutside(anchor)
	backdrop:Show()
end

-- Same style as our movers, moved away from the border of the first bar
local function StyleMover(mover, growUp)
	if not mover.styled then
		mover:StripTextures()
		mover:SetTemplate("Transparent")
		mover:SetBackdropBorderColor(0, 0.6, 0.6)
		mover.styled = true
	end

	local anchor = mover:GetParent()
	mover:ClearAllPoints()
	if growUp then
		mover:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", -2, -5)
		mover:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 2, -5)
	else
		mover:SetPoint("BOTTOMLEFT", anchor, "TOPLEFT", -2, 5)
		mover:SetPoint("BOTTOMRIGHT", anchor, "TOPRIGHT", 2, 5)
	end
end

----------------------------------------------------------------------------------------
--	Timer bars
----------------------------------------------------------------------------------------
-- Other addons get these bars too when Capping is done with them (LibCandyBar),
-- so use only the frames that the library cleans up
local function StyleBar(bar)
	local db = CappingFrame.db.profile

	bar.candyBarBar:GetStatusBarTexture():SetTexture(C.media.texture)
	SetFont(bar.candyBarLabel)
	SetFont(bar.candyBarDuration)

	if db.icon and db.detachedIcon then
		SetBorder(bar.candyBarBackdrop, bar.candyBarBar)
		SetBorder(bar.candyBarIconFrameBackdrop, bar.candyBarIconFrame)
	else
		SetBorder(bar.candyBarBackdrop, bar)
	end

	bar:Set("shestakui:styled", true)
end

local function StyleBars()
	if CheckSpacing() then
		CappingFrame.UpdateProfile()	-- comes back here
		return
	end

	for bar in pairs(CappingFrame.bars) do
		StyleBar(bar)
	end
	StyleMover(CappingFrame.mover, CappingFrame.db.profile.growUp)
end

----------------------------------------------------------------------------------------
--	Enemies
----------------------------------------------------------------------------------------
local function StyleRow(row, db)
	SetBorder(row.backdrop, row)
	row.targetBorder:SetOutside(row)

	row.healthBar:GetStatusBarTexture():SetTexture(C.media.texture)
	if db.enemiesPowerHeight > 0 then
		row.powerBar:GetStatusBarTexture():SetTexture(C.media.texture)
		row.healthBar:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", 0, db.enemiesPowerHeight + T.Scale(1))
	end

	SetFont(row.nameText)
	SetFont(row.healthText)
	SetFont(row.targetCountText)
	SetFont(row.carrierStackText)

	-- Flag or orb
	row.carrierIcon:SetSize(row:GetHeight(), row:GetHeight())
	row.carrierFrame:CreateBackdrop("Default")
	row.carrierFrame.backdrop:SetOutside(row.carrierIcon)
	if db.enemiesCarrierIconPosition == "RIGHT" then
		row.carrierIcon:SetPoint("LEFT", row.carrierFrame, "LEFT", 3, 0)
		row.carrierStackText:SetPoint("LEFT", row.carrierIcon, "RIGHT", 5, 0)
	else
		row.carrierIcon:SetPoint("RIGHT", row.carrierFrame, "RIGHT", -3, 0)
		row.carrierStackText:SetPoint("RIGHT", row.carrierIcon, "LEFT", -5, 0)
	end

	-- Number of teammates targeting this enemy
	if db.enemiesTargetCountPosition == "LEFT" then
		row.targetCountText:SetPoint("RIGHT", row.targetCountFrame, "RIGHT", -2, 0)
	else
		row.targetCountText:SetPoint("LEFT", row.targetCountFrame, "LEFT", 2, 0)
	end
end

local function StyleEnemies()
	if CheckSpacing() then
		CappingFrame.UpdateProfile()	-- comes back here
		return
	end
	if not CappingEnemiesFrame:IsShown() then return end

	local db = CappingFrame.db.profile
	for _, child in pairs({CappingEnemiesFrame:GetChildren()}) do
		if child.healthBar then
			StyleRow(child, db)
		else
			StyleMover(child, db.enemiesGrowUp)
		end
	end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("Capping") then return end

	-- Capping calls this last, after applying its own settings to the bars
	hooksecurefunc(CappingFrame, "RearrangeBars", StyleBars)

	-- New bars
	CappingFrame:HookScript("OnUpdate", function(self)
		for bar in pairs(self.bars) do
			if not bar:Get("shestakui:styled") then
				StyleBar(bar)
			end
		end
	end)

	if CappingEnemiesFrame then
		hooksecurefunc(CappingFrame, "EnterEnemiesZone", StyleEnemies)
		hooksecurefunc(CappingFrame, "TestEnemies", StyleEnemies)
		hooksecurefunc(CappingFrame, "UpdateEnemiesProfile", StyleEnemies)
		-- Changes made in combat are applied after it
		CappingEnemiesFrame:HookScript("OnEvent", function(_, event)
			if event == "PLAYER_REGEN_ENABLED" then
				StyleEnemies()
			end
		end)
	end

	if C.tooltip.enable then
		CappingTooltip.NineSlice:SetAlpha(0)
		CappingTooltip:CreateBackdrop("Transparent")
		CappingTooltip.backdrop:SetAllPoints()
	end

	CappingFrame.UpdateProfile()
end)
