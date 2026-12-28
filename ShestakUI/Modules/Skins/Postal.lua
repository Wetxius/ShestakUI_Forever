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

local function SkinAttachButton(button)
	if button.isSkinned then return end

	button:SetNormalTexture(0)
	button.IconMask:Hide()
	button.SlotArt:SetAlpha(0)
	button.SlotBackground:SetAlpha(0)
	button:SetTemplate("Default")
	button:StyleButton()
	button.icon:CropIcon()
	button.icon:SetDrawLayer("BACKGROUND", 7)
	button:SetScale(1)
	button.isSkinned = true
end

local function SkinQuickAttach()
	local column, columnX, previous
	local i = 1
	local button = Postal_QuickAttachButton1
	while button do
		local _, _, _, x = button:GetPoint()

		SkinAttachButton(button)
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

-- Posty Forever: panel next to the mail window with the quick attach buttons and a list of recipients.
-- With its option "Minimalist" they are shown without the panel.
local PostyPanel = PostyForever and PostyForever.Panel

local function LayoutItems(section, height)
	local buttons = {section.frame:GetChildren()}
	local columns, rows = 1, 1
	for _, button in next, buttons do
		columns, rows = max(columns, button.col + 1), max(rows, button.row + 1)
	end

	local isMinimal = PostyPanel:IsMinimal()
	local step = isMinimal and 35 or max(24, min(36, floor(height / rows)))
	for _, button in next, buttons do
		SkinAttachButton(button)
		button:SetSize(step - 3, step - 3)
		button:ClearAllPoints()
		button:SetPoint("TOPLEFT", button.col * step + (isMinimal and 3 or 0), -button.row * step)
	end
	return columns * step - (isMinimal and 1 or 3), rows * step
end

local function SkinRecipients(section)
	for _, list in next, {section.frame:GetChildren()} do
		if list.backdropInfo and not list.isSkinned then -- only the list of "Minimalist" has a border
			list:SetTemplate("Transparent")
			list.isSkinned = true
		end

		for _, button in next, {list:GetChildren()} do
			if button:IsObjectType("Button") and not button.isSkinned then
				if button.Left then
					button:SkinButton()
					button:SetHeight(20)
				else
					button:GetHighlightTexture():SetColorTexture(1, 0.82, 0, 0.2)
				end
				button.isSkinned = true
			end
		end
	end
end

local function SkinPanel()
	local panel = PostyForeverSendPanel
	if panel.isSkinned then return end

	T.SkinFrame(panel, true, 0, 0)
	panel.backdrop:SetPoint("TOPLEFT", 3, 0)
	panel:SetPoint("TOPLEFT", MailFrame, "TOPRIGHT") -- it overlaps the border of Blizzard's window
	panel:SetPoint("BOTTOMLEFT", MailFrame, "BOTTOMRIGHT")
	panel:SetHitRectInsets(3, 0, 0, 0)
	T.SkinCheckBox(PostyForeverMinimalCheck)
	panel.isSkinned = true
end

if PostyPanel then
	local AddSection = PostyPanel.AddSection
	function PostyPanel:AddSection(order, ...)
		local section = AddSection(self, order, ...)
		SkinPanel()
		section.inset:StripTextures()
		section.inset:SetTemplate("Overlay")

		local layout = section.layout
		section.layout = function(height)
			if order == 1 then
				return LayoutItems(section, height)
			end
			SkinRecipients(section)
			return layout(height)
		end
		return section
	end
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

-- Posty Forever: window with the sent mails
local function SkinHistory()
	local frame = PostyForeverHistoryFrame
	if frame.isSkinned then return end

	T.SkinFrame(frame)
	frame.inset:CreateBackdrop("Overlay")
	for _, child in next, {frame:GetChildren()} do
		if child:IsObjectType("EditBox") then
			child:SetFrameLevel(child:GetFrameLevel() + 1) -- its border was behind the inset
			T.SkinEditBox(child)
			child.backdrop:SetPoint("TOPLEFT", -4, 0) -- as high as the button next to it
			child.backdrop:SetPoint("BOTTOMRIGHT", 0, 0)
		elseif child:IsObjectType("Button") and child ~= frame.close then
			child:SkinButton()
		end
	end
	frame.isSkinned = true
end

-- Its attached items
local function CreateHistoryIcon(parent, size)
	local button = CreateFrame("Button", nil, parent)
	button:SetSize(size, size)
	button:SetTemplate("Default")
	button:StyleButton()
	button.tex = button:CreateTexture(nil, "ARTWORK")
	button.tex:CropIcon()
	return button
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

	if not PostyPanel then
		SkinQuickAttach()
	end

	if isPosty then
		hooksecurefunc("PostyDDM_Toggle", SkinMenus)

		if PostyForever.Skin then
			PostyForever.Skin.Icon = CreateHistoryIcon
			hooksecurefunc(PostyForever, "OpenHistory", SkinHistory)
			hooksecurefunc(PostyForever, "ToggleHistory", SkinHistory)
		end
	end
end)