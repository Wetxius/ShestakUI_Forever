local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.layer_anarchy ~= true then return end

----------------------------------------------------------------------------------------
--	Layer Anarchy skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("LayerAnarchy") then return end

	-- The edge turns green or orange while something happens, otherwise it's gray
	local function UpdateBorder(self)
		local r, g, b = unpack(self.edge)
		if max(r, g, b) - min(r, g, b) < 0.1 then
			r, g, b = unpack(C.media.border_color)
		end
		self:SetBackdropBorderColor(r, g, b)
	end

	-- Everything with an edge: the box and its small version, panels, buttons, switches
	local function SkinBox(box)
		for _, region in next, {box:GetRegions()} do
			if region:IsObjectType("Texture") and region:GetDrawLayer() ~= "ARTWORK" then
				region:SetTexture(nil)
			end
		end

		local isPanel = box.line1 or box.head
		local isWindow = isPanel or box.glyph
		box:SetTemplate(isWindow and "Transparent" or "Overlay")
		if isPanel then -- solid as in the addon, otherwise what is behind it shines through the text
			box:SetBackdropColor(unpack(C.media.backdrop_color))
		end
		hooksecurefunc(box.edges[1], "SetVertexColor", function() UpdateBorder(box) end)
		UpdateBorder(box)

		if box:IsObjectType("Button") and not isWindow then
			box:HookScript("OnEnter", T.SetModifiedBackdrop)
			box:HookScript("OnLeave", T.SetOriginalBackdrop)
			box:HookScript("OnLeave", UpdateBorder)
		end

		if box.close then
			box.close.glyph:Hide()
			T.SkinCloseButton(box.close)
			box.close:ClearAllPoints()
			box.close:SetPoint("RIGHT")
		end
	end

	local function SetFont(fs, font, size, style)
		if font == C.media.normal_font then return end
		fs:SetFont(C.media.normal_font, size, style)
		fs.cur = nil -- the addon measures the text again
	end

	local function SkinSlider(slider)
		slider:CreateBackdrop("Overlay")
		slider.backdrop:SetPoint("TOPLEFT", 0, -4)
		slider.backdrop:SetPoint("BOTTOMRIGHT", 0, 4)
		for _, region in next, {slider:GetRegions()} do
			if region:GetDrawLayer() == "BACKGROUND" then
				region:SetTexture(nil)
			end
		end
		hooksecurefunc(slider.readout, "SetFont", SetFont)
	end

	local function SkinChildren(parent)
		for _, child in next, {parent:GetChildren()} do
			if not child.isSkinned then
				child.isSkinned = true

				for _, region in next, {child:GetRegions()} do
					if region:IsObjectType("FontString") then
						SetFont(region, region:GetFont())
					end
				end

				if child.edges then
					SkinBox(child)
				elseif child:IsObjectType("Slider") then
					SkinSlider(child)
				elseif child.Track then
					T.SkinScrollBar(child)
				elseif child.buttons then -- notice, its buttons are added when they are needed
					hooksecurefunc(child, "SetShown", SkinChildren)
				end
			end

			if not child.Track and not child.ScrollBox then
				SkinChildren(child)
			end
		end
	end

	local skins = {
		LayerAnarchyBox = function(box)
			SkinChildren(box:GetParent())
			hooksecurefunc(LayerAnarchyLayers, "SetHeight", SkinChildren) -- new rows
		end,
		LayerAnarchyReport = function(report)
			SkinBox(report)
			SkinChildren(report)
		end
	}

	for name, skin in next, skins do
		if _G[name] then
			skin(_G[name])
		end
	end

	hooksecurefunc("CreateFrame", function(_, name)
		if skins[name] then
			C_Timer.After(0, function() skins[name](_G[name]) end)
		end
	end)
end)
