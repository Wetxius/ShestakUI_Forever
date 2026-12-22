local T, C, L = unpack(ShestakUI)
if C.skins.postal ~= true then return end

----------------------------------------------------------------------------------------
--	Postal skin
----------------------------------------------------------------------------------------
-- Keep the time left and the delete/return icon inside of the skinned rows
local function LayoutInbox()
	for i = 1, INBOXITEMS_TO_DISPLAY do
		local item = _G["MailItem"..i]
		local expireTime = _G["MailItem"..i.."ExpireTime"]

		item:SetWidth(301)
		item.backdrop:SetPoint("TOPLEFT", 0, 1)
		_G["MailItem"..i.."Subject"]:SetWidth(230)

		expireTime:SetPoint("TOPRIGHT", item, "TOPRIGHT", -5, -4)
		if expireTime.returnicon then
			expireTime.returnicon:SetPoint("TOPRIGHT", expireTime, "BOTTOMRIGHT", -1, -1)
		end
	end
end

local function SkinQuickAttach()
	local column, columnX, previous
	local i = 1
	local button = Postal_QuickAttachButton1
	while button do
		local _, _, _, x = button:GetPoint()

		button:SetNormalTexture(0)
		button.IconMask:Hide()
		button.SlotArt:SetAlpha(0)
		button.SlotBackground:SetAlpha(0)
		button:SetTemplate("Default")
		button:StyleButton()
		button.icon:CropIcon()
		button.icon:SetDrawLayer("BACKGROUND", 7)

		button:SetScale(1)
		button:SetSize(32, 32)
		button:ClearAllPoints()
		if x ~= columnX then -- first button of a column
			button:SetPoint("TOPLEFT", column or MailFrame, "TOPRIGHT", 3, 0)
			column, columnX = button, x
		else
			button:SetPoint("TOPLEFT", previous, "BOTTOMLEFT", 0, -3)
		end

		previous = button
		i = i + 1
		button = _G["Postal_QuickAttachButton"..i]
	end
end

-- Posty Forever: list of recipients next to the quick attach buttons
local function SkinQuickRecipients()
	local frame = PostyQR_Frame
	if not frame then return end

	if not frame.isSkinned then
		frame:SetTemplate("Transparent")
		frame.isSkinned = true
	end

	for _, button in next, {frame:GetChildren()} do
		if button:IsObjectType("Button") and not button.isSkinned then
			button:SkinButton()
			button:SetHeight(20)
			button.isSkinned = true
		end
	end
	frame:SetHeight(frame:GetHeight() - 2)
end

-- Posty Forever: own dropdown menus
local function SkinMenus()
	local i = 1
	local list = PostyDDList1
	while list do
		if not list.isSkinned then
			list:SetTemplate("Transparent")
			list.isSkinned = true
		end
		i = i + 1
		list = _G["PostyDDList"..i]
	end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	local isPosty = C_AddOns.IsAddOnLoaded("Posty_Forever")
	if not C_AddOns.IsAddOnLoaded("Postal") and not isPosty then return end

	T.SkinRotateButton(Postal_ModuleMenuButton)
	Postal_ModuleMenuButton:ClearAllPoints()
	Postal_ModuleMenuButton:SetWidth(18)
	Postal_ModuleMenuButton:SetHeight(18)
	Postal_ModuleMenuButton:SetPoint("TOPRIGHT", MailFrameCloseButton, "TOPLEFT", -2, 0)

	-- The buttons below only exist if their module is enabled
	if PostalOpenAllButton then
		T.SkinRotateButton(Postal_OpenAllMenuButton)
		Postal_OpenAllMenuButton:ClearAllPoints()
		Postal_OpenAllMenuButton:SetWidth(18)
		Postal_OpenAllMenuButton:SetHeight(18)
		Postal_OpenAllMenuButton:SetPoint("TOPLEFT", PostalOpenAllButton, "TOPRIGHT", 2, -4)

		PostalOpenAllButton:SkinButton()
		PostalOpenAllButton:ClearAllPoints()
		PostalOpenAllButton:SetPoint("BOTTOM", InboxFrame, "BOTTOM", -10, 10)
	end

	if Postal_BlackBookButton then
		T.SkinRotateButton(Postal_BlackBookButton)
		Postal_BlackBookButton:ClearAllPoints()
		Postal_BlackBookButton:SetWidth(16)
		Postal_BlackBookButton:SetHeight(20)
		Postal_BlackBookButton:SetPoint("TOPLEFT", SendMailNameEditBox, "TOPRIGHT", 4, -2)
	end

	if PostalSelectOpenButton then
		PostalSelectOpenButton:SkinButton()
		PostalSelectOpenButton:SetPoint("RIGHT", InboxFrame, "TOP", -2, -42)
		PostalSelectReturnButton:SkinButton()
		PostalSelectReturnButton:SetPoint("LEFT", InboxFrame, "TOP", 2, -42)

		for i = 1, INBOXITEMS_TO_DISPLAY do
			T.SkinCheckBox(_G["PostalInboxCB"..i])
		end

		if MailItem1.backdrop then
			LayoutInbox()
			hooksecurefunc(PostalSelectOpenButton, "Show", LayoutInbox) -- the module resets it when enabled again
		end
	end

	if OpenMailForwardButton then
		OpenMailForwardButton:SkinButton()
		OpenMailForwardButton:SetPoint("RIGHT", OpenMailReplyButton, "LEFT", -2, 0)
	end

	SkinQuickAttach()

	if isPosty then
		hooksecurefunc("PostyDDM_Toggle", SkinMenus)

		local recipients = PostyForever:GetModule("QuickRecipients", true)
		if recipients then
			hooksecurefunc(recipients, "Refresh", SkinQuickRecipients)
		end
	end
end)