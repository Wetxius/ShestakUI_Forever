local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.layer_swap ~= true then return end

----------------------------------------------------------------------------------------
--	LayerSwap skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("LayerSwap") then return end

	-- How much you can see through the panel and the mini bar is an option of the addon,
	-- so they keep their background and only get a border
	local function SetBorder(window, isShown)
		local r, g, b = unpack(C.media.border_color)
		window:SetBackdropColor(0, 0, 0, 0)
		window:SetBackdropBorderColor(r, g, b, isShown and 1 or 0)
		window.iborder:SetShown(isShown)
		window.oborder:SetShown(isShown)
	end

	local function SkinMini(mini)
		mini:SetTemplate("Transparent")
		SetBorder(mini, LayerSwapDB.miniBackground ~= 0)
		hooksecurefunc(mini.bg, "SetColorTexture", function(_, _, _, _, alpha) -- option "Mini bar background"
			SetBorder(mini, alpha > 0)
		end)
	end

	-- Menus and dialogs are solid, they open on top of other windows
	local function SkinPopup(popup)
		popup:SetTemplate("Transparent")
		popup:SetBackdropColor(unpack(C.media.backdrop_color))
	end

	local function SkinField(field)
		T.SkinEditBox(field)
		field.backdrop:SetPoint("TOPLEFT", -5, 1)
		field.backdrop:SetPoint("BOTTOMRIGHT", 0, -1)
	end

	-- The panel has no name, it's found through its close button
	local panel
	local function SkinPanel()
		panel:SetTemplate("Transparent")
		for _, line in next, panel.edges do
			line:SetTexture(nil)
		end
		SetBorder(panel, panel.edges[1]:IsShown())
		hooksecurefunc(panel.edges[1], "SetShown", function(_, isShown) -- option "Panel edges"
			SetBorder(panel, isShown)
		end)

		T.SkinCloseButton(panel.closeButton)
		panel.closeButton:SetPoint("TOPRIGHT", -8, -7)
		panel.lineButton:SkinButton()
		panel.swapButton:SkinButton()
		panel.hostButton:SkinButton()

		-- Language, its background and its four edges come first and have no name
		for i = 1, 5 do
			select(i, panel.lang:GetRegions()):SetTexture(nil)
		end
		panel.lang:DisableDrawLayer("HIGHLIGHT")
		panel.lang:SetTemplate("Overlay")
		panel.lang:HookScript("OnEnter", T.SetModifiedBackdrop)
		panel.lang:HookScript("OnLeave", T.SetOriginalBackdrop)
		panel.lang:HookScript("OnClick", function() -- creates its menu
			local menu = panel.langMenu
			if menu and not menu.isSkinned then
				menu.isSkinned = true
				SkinPopup(menu)
				menu.fold.yes:SkinButton()
			end
		end)
	end

	local function SkinOptions(options)
		for _, check in next, options.checks do
			T.SkinCheckBox(check, 26)
		end

		for _, slider in next, options.sliders do
			T.SkinSlider(slider)
			if slider.label then -- the bar starts below its name
				slider:SetPoint("TOPLEFT", slider.label, "BOTTOMLEFT", -14, -6)
			end
		end

		for _, sign in next, {"Minus", "Plus"} do
			local button = _G["LayerSwapOptionLeaveAfter"..sign]
			T.SkinExpandOrCollapse(button)
			button:SetNormalTexture("Interface\\Buttons\\UI-"..sign.."Button-Up")
		end

		LayerSwapOptionGreetingSave:SkinButton()
		LayerSwapOptionsOpen:SkinButton()
		LayerSwapOptionsReset:SkinButton()
		SkinField(options.greetField)

		local bar = options.scrollBar
		bar:StripTextures()
		bar.thumbbg = CreateFrame("Frame", nil, bar)
		bar.thumbbg:SetAllPoints(bar:GetThumbTexture())
		bar.thumbbg:SetTemplate("Overlay")

		-- Window with a link
		local link = options.alsoLink
		local close = link:GetChildren()
		SkinPopup(link)
		T.SkinCloseButton(close)
		link.field:SetFrameLevel(link.field:GetFrameLevel() + 1)
		SkinField(link.field)
	end

	local skins = {
		LayerSwapBackBox = function(box)
			SkinPopup(box)
			T.SkinCheckBox(box.again)
			box.off:SkinButton()
			box.later:SkinButton()
		end,
		LayerSwapMenu = SkinPopup,
		LayerSwapMini = SkinMini,
		LayerSwapOptions = SkinOptions,
		LayerSwapSettingsMenu = SkinPopup
	}

	for name, skin in next, skins do
		if _G[name] then
			skin(_G[name])
		end
	end

	hooksecurefunc("CreateFrame", function(_, name, parent, template)
		if skins[name] then
			C_Timer.After(0, function() skins[name](_G[name]) end)
		elseif template == "UIPanelCloseButton" and parent and parent.edges and not panel then
			C_Timer.After(0, function()
				if parent.swapButton and parent.hostButton then
					panel = parent
					SkinPanel()
				end
			end)
		end
	end)
end)
