local T, C, L = unpack(ShestakUI)
if C.skins.skada ~= true then return end

----------------------------------------------------------------------------------------
--	Skada skin (Skada 2.8+, its own bar renderer)
----------------------------------------------------------------------------------------
local BAR_HEIGHT = 12
local BAR_SPACING = 7
local TITLE_HEIGHT = 19

local function SetShadow(fs)
	if not fs then return end
	if C.font.stylization_font_shadow then
		fs:SetShadowOffset(1, -1)
		fs:SetShadowColor(0, 0, 0, 1)
	else
		fs:SetShadowOffset(0, 0)
	end
end

local function SetStylizationFont(fs)
	if not fs then return end
	fs:SetFont(C.font.stylization_font, C.font.stylization_font_size, C.font.stylization_font_style)
end

-- Used to strip options the skin overrides from the in-game config
local stripped = {
	baroptions = {"barfont", "barfontsize", "barfontflags", "bartexture", "barheight", "barspacing", "textshadow"},
	titleoptions = {"height", "font", "fontsize", "fontflags", "texture", "color", "color2", "opacity", "bordertexture", "bordercolor", "thickness"},
	windowoptions = {"bgheader", "texture", "tile", "tilesize", "color", "opacity", "borderheader", "bordertexture", "bordercolor", "thickness"}
}

local function StripOptions(options)
	if type(options) ~= "table" then return end
	for group, keys in pairs(stripped) do
		local args = options[group] and options[group].args
		if args then
			for _, key in ipairs(keys) do
				args[key] = nil
			end
		end
	end
end

local function StyleHeader(frame)
	local header = frame.header
	if not header or not header.labels then return end
	for i = 1, 3 do
		local fs = header.labels[i]
		SetStylizationFont(fs)
		SetShadow(fs)
	end
	frame.ShestakHeaderKey = frame._headerKey
end

local function StyleRow(row)
	row:SetHeight(BAR_HEIGHT)
	row._barTexture = C.media.texture
	if row.fill then row.fill:SetTexture(C.media.texture) end
	if row.overfill then row.overfill:SetTexture(C.media.texture) end
	SetStylizationFont(row.label)
	for i = 1, 3 do
		SetStylizationFont(row.columns and row.columns[i])
	end
end

-- Runs after Skada lays out a window (login, settings change, resize, embed)
local function StyleWindow(win)
	local frame = win and win.bargroup
	if not frame then return end

	-- Window: bars get their own backdrops, so hide Skada's background and border.
	-- Hide them with colors, don't clear them: Skada lays the window out again from its
	-- OnSizeChanged handler while its own SetBackdrop is still running, and a backdrop
	-- cleared there breaks Blizzard's backdrop code (backdropInfo is nil).
	frame:SetBackdropColor(0, 0, 0, 0)
	if frame.borderFrame then frame.borderFrame:SetBackdropBorderColor(0, 0, 0, 0) end

	-- Bars: Skada reads these values when it creates, places and updates rows
	frame.rowHeight = BAR_HEIGHT
	frame.rowSpacing = BAR_SPACING
	frame._barTexture = C.media.texture
	frame._fontPath = C.font.stylization_font
	frame._fontSize = C.font.stylization_font_size
	frame._fontFlags = C.font.stylization_font_style

	for _, row in ipairs(frame.rows) do StyleRow(row) end
	for _, row in ipairs(frame.rowPool) do StyleRow(row) end

	-- Title: a bar-like strip with a 3px gap above the first bar
	local button = frame.button
	if not button then return end

	button:SetHeight(TITLE_HEIGHT)
	if button.skadaBackground then button.skadaBackground:Hide() end
	if button.borderFrame then button.borderFrame:SetBackdropBorderColor(0, 0, 0, 0) end

	if not button.backdrop then
		button:CreateBackdrop("Transparent")
		button.backdrop:ClearAllPoints()
		button.backdrop:SetPoint("TOPLEFT", button, "TOPLEFT", -2, 2)
		button.backdrop:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 2, 5)

		button.bg = button:CreateTexture(nil, "BACKGROUND")
		button.bg:SetTexture(C.media.texture)
		button.bg:SetVertexColor(unpack(C.media.border_color))
		button.bg:SetPoint("TOPLEFT", button, "TOPLEFT", 0, 0)
		button.bg:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 0, 7)
	end

	local titlefont = button:GetNormalFontObject()
	if titlefont then
		titlefont:SetFont(C.font.stylization_font, C.font.stylization_font_size, C.font.stylization_font_style)
	end

	-- Keep Skada's horizontal positions, center title text and buttons on the strip
	local fs = button:GetFontString()
	if fs then
		SetShadow(fs)
		local point, _, relativePoint, x = fs:GetPoint(1)
		if point then fs:SetPoint(point, button.bg, relativePoint, x, 0) end
	end
	local icons = {frame.displayToggle}
	for _, b in ipairs(frame.buttons or {}) do icons[#icons + 1] = b end
	for _, b in ipairs(icons) do
		local point, relativeTo, relativePoint, x = b:GetPoint(1)
		if point and relativeTo == button then
			b:SetPoint(point, button.bg, relativePoint, x, 0)
		end
	end

	if frame.header then
		frame.header:ClearAllPoints()
		frame.header:SetAllPoints(button.bg)
		StyleHeader(frame)
	end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("Skada") then return end

	local barmod = Skada.displays and Skada.displays["bar"]
	-- Skada 2.8 replaced LibBars with its own renderer; older Skada isn't supported
	if not barmod or not barmod.Layout or not barmod.Update then return end

	hooksecurefunc(barmod, "AddDisplayOptions", function(self, win, options)
		StripOptions(options)
	end)

	for _, options in pairs(Skada.options.args.windows.args) do
		if options.type == "group" then
			StripOptions(options.args)
		end
	end

	-- Override settings from in-game GUI
	hooksecurefunc(barmod, "Layout", function(self, win)
		StyleWindow(win)
	end)

	hooksecurefunc(barmod, "Update", function(self, win)
		local bargroup = win and win.bargroup
		if not bargroup then return end

		for _, row in ipairs(bargroup.rows) do
			if not row.backdrop then
				row:CreateBackdrop("Transparent")
			end

			-- Skada resets text shadows when it restyles a row or adds a value column
			local columns = (row.columns[1] and 1 or 0) + (row.columns[2] and 2 or 0) + (row.columns[3] and 4 or 0)
			if row.ShestakStyleKey ~= row._styleKey or row.ShestakColumns ~= columns then
				row.ShestakStyleKey = row._styleKey
				row.ShestakColumns = columns
				SetShadow(row.label)
				for i = 1, 3 do
					SetShadow(row.columns[i])
				end
			end
		end

		if bargroup.ShestakHeaderKey ~= bargroup._headerKey then
			StyleHeader(bargroup)
		end
	end)

	if Skada.CreateReportWindow then
		hooksecurefunc(Skada, "CreateReportWindow", function(self)
			local report = self.ReportWindow
			if not report or report.reskinned then return end
			report:SetTemplate("Transparent")
			for _, child in ipairs({report:GetChildren()}) do
				if child:IsObjectType("Button") and child:GetPoint(1) == "TOPRIGHT" then
					T.SkinCloseButton(child)
					break
				end
			end
			report.reskinned = true
		end)
	end

	-- Update pre-existing windows
	for _, win in ipairs(Skada:GetWindows()) do
		if win.display == barmod and win.bargroup then
			barmod:ApplySettings(win)
		end
	end
end)
