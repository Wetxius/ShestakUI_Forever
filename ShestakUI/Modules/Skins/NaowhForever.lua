local T, C, L = unpack(ShestakUI)
if C.skins.naowh_forever ~= true or not C_AddOns.IsAddOnLoaded("NaowhForever") then return end

----------------------------------------------------------------------------------------
--	NaowhForever skin
----------------------------------------------------------------------------------------
-- NaowhForever builds all its windows from a few shared functions and one color table, so
-- the skin changes those instead of every window. Its "Forever" skin uses Blizzard art, skip it.
local Naowh = NaowhForever
if not Naowh or Naowh.foreverSkin then return end

local UI, Parts, Style, Theme = Naowh.UI, Naowh.Shared.Parts, Naowh.Shared.Style, Naowh.THEME

-- Colors. Its own function applies them, so the saved theme isn't changed
local function GetColor(color, alpha)
	return {r = color[1], g = color[2], b = color[3], a = alpha}
end

local settings = {
	themePreset = "custom",
	themeColors = {
		bg = GetColor(C.media.backdrop_color, C.media.backdrop_alpha),
		panel = GetColor(C.media.overlay_color),
		line = GetColor(C.media.border_color),
		fg = GetColor({1, 1, 1}),
		muted = GetColor({0.6, 0.6, 0.6}),
		accent = GetColor(C.media.classborder_color),
	}
}

local AccountSettings = Naowh.AccountSettings
Naowh.AccountSettings = function() return settings end
xpcall(Naowh.ApplyThemeColors, geterrorhandler())
Naowh.AccountSettings = AccountSettings

local edge = Style.WINDOW_EDGE_RGB
edge.r, edge.g, edge.b = unpack(C.media.border_color)

-- Font, unless one is picked in NaowhForever
if not AccountSettings().uiFont then
	local font = Naowh.LocaleFont("ShestakUI", C.media.normal_font)
	Naowh.UIFontPath = function() return font end

	local AddonFontPath = Naowh.AddonFontPath
	Naowh.AddonFontPath = function(classic)
		return classic and AddonFontPath(classic) or font
	end
end

-- Black borders get the border color
local Border = Naowh.Border
Naowh.Border = function(frame, color, alpha)
	if color and color.r == 0 and color.g == 0 and color.b == 0 then
		color = Theme.line
	end

	local border = Border(frame, color, alpha)
	local SetColor = border.SetColor
	border.SetColor = function(self, r, g, b, a)
		if r == 0 and g == 0 and b == 0 then
			r, g, b = Theme.line.r, Theme.line.g, Theme.line.b
		end
		SetColor(self, r, g, b, a)
	end

	return border
end

-- Backgrounds without gradients and header pictures
local flat = {bg = Theme.bg, panel = Theme.bg}
local Backdrop = Parts.Backdrop
Parts.Backdrop = function(...)
	local backdrop = Backdrop(...)
	local Paint = backdrop.Paint
	backdrop.Paint = function(self, alpha, colors)
		Paint(self, alpha, colors or flat)
	end

	return backdrop
end

Naowh.DialogSurface = function(panel, color, alpha)
	Naowh.Solid(panel, "BACKGROUND", color, alpha):SetAllPoints()
end

local HeaderScene = Parts.HeaderScene
Parts.HeaderScene = function(...)
	local scene = HeaderScene(...)
	scene:Hide()

	return scene
end

-- Main buttons are dark with a class color border
Naowh.PrimaryButton = Naowh.AccentBorder

-- Check boxes instead of switches
UI.BuildToggleControl = function(parent, level, get, set, _, height)
	local check = CreateFrame("CheckButton", nil, parent)
	T.SkinCheckBox(check, (height or 20) + 4)
	if level then
		check:SetFrameLevel(level)
	end
	check._get, check._set, check.padToggle = get, set, check

	local function Paint(state)
		check:SetChecked(state and true or false)
	end

	local function Refresh()
		Paint(check._get())
	end

	check:SetScript("OnClick", function()
		check._set(not check._get())
		Refresh()
	end)
	check._refreshValue = Refresh
	Refresh()

	return check, Paint, Refresh
end

-- Sliders
local BuildSliderCore = UI.BuildSliderCore
UI.BuildSliderCore = function(...)
	local slider, value, Paint = BuildSliderCore(...)

	slider:CreateBackdrop("Overlay")
	slider:SetFrameLevel(slider:GetFrameLevel() + 2)
	slider.rail:SetAlpha(0)

	slider.fill:SetTexture(C.media.texture)
	slider.fill:SetVertexColor(1, 0.82, 0)
	slider.fill:SetHeight(slider:GetHeight())

	slider.thumb:SetTexture([[Interface\CastingBar\UI-CastingBar-Spark]])
	slider.thumb:SetBlendMode("ADD")
	slider.thumb:SetVertexColor(1, 1, 1)
	slider.thumb:SetSize(20, 30)

	return slider, value, Paint
end

-- Side tabs are square, so hide Blizzard's rounded tab art that NaowhForever colors or adds
local function HideOutline(tab)
	for _, region in next, {tab:GetRegions()} do
		if region ~= tab.HighlightTexture and region:IsObjectType("Texture") and region:GetAtlas() == "common-sidetab-hover" then
			region:SetAlpha(0)
		end
	end
end

hooksecurefunc(T, "SkinSideTabs", function(tab)
	if tab.Background then
		tab.Background:Hide()
	end
	hooksecurefunc(tab, "SetParent", HideOutline)
end)

-- Its tabs below the auction house get the border of the tabs next to them
local HouseTabs = C.skins.blizzard_frames == true and Naowh.Market and Naowh.Market.HouseTabs
if HouseTabs then
	local New = HouseTabs.New
	HouseTabs.New = function(...)
		local row = New(...)
		for _, button in next, row.buttons do
			T.SkinTab(button)
		end

		return row
	end
end

-- NaowhForever puts Blizzard's professions on its own cards, there our boxes would cover the skill bars
if T.SkinFuncs["Blizzard_Professions"] then
	hooksecurefunc(T.SkinFuncs, "Blizzard_Professions", function()
		if not Naowh.Professions then return end

		local content = ProfessionsFrame.BookPage.ProfessionsContentFrame
		local function UpdateBackdrop(frame, parent)
			frame.backdrop:SetShown(parent == content)
		end

		for _, name in next, Naowh.Professions.Book.ORDER do
			hooksecurefunc(content[name], "SetParent", UpdateBackdrop)
		end
	end)
end
