local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.allthethings ~= true then return end

----------------------------------------------------------------------------------------
--	AllTheThings skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("AllTheThings") then return end

	local function SetPoints(window)
		window.CloseButton:SetPoint("TOPRIGHT", -3, -3)
		window.ScrollBar:SetPoint("TOP", window.CloseButton, "BOTTOM", 0, -19)
		window.ScrollBar:SetPoint("BOTTOMRIGHT", -4, 41)
	end

	-- Lists, most of them are created when they are opened for the first time
	local function SkinList(window)
		if window.backdrop then return end
		window:DisableDrawLayer("BACKGROUND") -- the addon saves this backdrop with the position, so it's only hidden
		window:DisableDrawLayer("BORDER")
		window:CreateBackdrop("Transparent")
		window.backdrop:SetAllPoints()
		T.SkinCloseButton(window.CloseButton)
		T.SkinScrollBar(window.ScrollBar)
		hooksecurefunc(window, "SetScrollBarPoints", SetPoints)
		SetPoints(window)
	end

	AllTheThings.AddEventHandler("OnWindowCreated", SkinList)
	for _, window in next, AllTheThings.Windows do
		SkinList(window)
	end

	-- Tabs next to the auction house and the profession window, these functions create and place them
	local function SkinTab(tab)
		if not tab or tab.backdrop then return end
		T.SkinSideTabs(tab)
		tab.Icon:SetAlpha(0) -- cropped like an icon, that cuts off the logo
		local logo = tab:CreateTexture(nil, "ARTWORK")
		logo:SetTexture("Interface\\AddOns\\AllTheThings\\assets\\logo_32x32")
		logo:SetInside(tab.backdrop, 8, 8)
	end

	hooksecurefunc(AllTheThings.Windows.Auctions, "UpdatePosition", function()
		SkinTab(AllTheThings.AuctionHouseTab)
	end)

	hooksecurefunc(AllTheThings.Windows.Tradeskills, "SetTSMCraftingVisible", function()
		SkinTab(AllTheThings.TradeskillTab)
	end)

	-- Text to copy
	hooksecurefunc(AllTheThings, "ShowPopupDialogWithMultiLineEditBox", function()
		if ATTEditBox.isSkinned then return end
		ATTEditBox.isSkinned = true
		ATTEditBox:SetTemplate("Transparent")
		ATTEditBoxButton:SkinButton()
		ATTEditBoxButton:SetSize(110, 22)
		T.SkinScrollBar(ATTEditBoxScrollFrame.ScrollBar)
	end)
end)
