local T, C, L = unpack(ShestakUI)
if C.skins.dominos ~= true or not C_AddOns.IsAddOnLoaded("Dominos") then return end

----------------------------------------------------------------------------------------
--	Dominos skin
----------------------------------------------------------------------------------------
local function StyleText(text, point, y)
	text:ClearAllPoints()
	text:SetPoint(point, 0, y)
	text:SetFont(C.font.action_bars_font, C.font.action_bars_font_size, C.font.action_bars_font_style)
	text:SetShadowOffset(C.font.action_bars_font_shadow and 1 or 0, C.font.action_bars_font_shadow and -1 or 0)
end

local function StyleButton(button, small)
	button:StyleButton()
	button:SetNormalTexture(0)
	button.NormalTexture:SetAlpha(0)
	button.SlotArt:SetAlpha(0)
	button.SlotBackground:SetAlpha(0)
	button.NewActionTexture:SetAlpha(0)
	button.Border:SetTexture("")
	button.IconMask:Hide()

	if small then
		button.Flash:SetColorTexture(0.8, 0.8, 0.8, 0.5)
		button.Flash:SetPoint("TOPLEFT", button, 2, -2)
		button.Flash:SetPoint("BOTTOMRIGHT", button, -2, 2)
		button.AutoCastOverlay:SetSize(button:GetWidth() * 1.05, button:GetWidth() * 1.05)
	else
		button.Flash:SetTexture("")
		StyleText(button.Count, "BOTTOMRIGHT", 2)
		StyleText(button.Name, "BOTTOM", 0)
	end

	StyleText(button.HotKey, "TOPRIGHT", 0)
	button.HotKey:SetWidth(button:GetWidth() - 1)

	button:CreateBackdrop("Transparent")
	button.backdrop:SetAllPoints()

	button.icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
	button.icon:ClearAllPoints()
	button.icon:SetPoint("TOPLEFT", button, 2, -2)
	button.icon:SetPoint("BOTTOMRIGHT", button, -2, 2)

	button.isSkinned = true
end

-- Dominos calls this for every button it puts on a bar
hooksecurefunc(Dominos:GetModule("ButtonThemer"), "Register", function(_, button)
	if button.isSkinned then return end

	local name = button:GetName() or ""
	if name:match("^ActionButton") or name:match("^MultiBar") or name:match("^DominosActionButton") then
		StyleButton(button)
	elseif name:match("^DominosStanceButton") or name:match("^PetActionButton") or name:match("^DominosPossessButton") then
		StyleButton(button, true)
	end
end)