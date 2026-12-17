local T, C, L = unpack(ShestakUI)
if C.unitframe.enable ~= true or C.unitframe_class_bar.totem ~= true then return end

----------------------------------------------------------------------------------------
--	Based on oUF_TotemBar(by Soeters)
----------------------------------------------------------------------------------------
local _, ns = ...
local oUF = ns.oUF

local function UpdateSlot(self, slot)
	local element = self.TotemBar
	if not element[slot] then return end

	local totem = element[slot]
	local haveTotem = GetTotemInfo(slot)
	local durationObj = GetTotemDuration(slot)

	totem:SetAlphaFromBoolean(haveTotem, 1, 0)
	if durationObj then
		totem:SetTimerDuration(durationObj, Enum.StatusBarInterpolation.Immediate, Enum.StatusBarTimerDirection.RemainingTime)
	else
		totem:SetAlpha(0)
	end
end

local function Update(self)
	-- Update every slot on login, still have issues with it
	for i = 1, MAX_TOTEMS do
		UpdateSlot(self, i)
	end
end

local function Event(self, event, ...)
	if event == "PLAYER_TOTEM_UPDATE" then
		UpdateSlot(self, ...)
	end
end

local function anchorTotems(element)
	for t in _G.TotemFrame.totemPool:EnumerateActive() do
		local i = t.slot
		t:ClearAllPoints()
		t:SetParent(element[i])
		t:SetAllPoints(element[i])
		t:SetFrameLevel(element[i]:GetFrameLevel() + 1)
		t:SetFrameStrata(element[i]:GetFrameStrata())
		t:SetAlpha(0)
		t.Icon:Hide()
	end
end

local function Enable(self)
	local element = self.TotemBar
	if element then
		self:RegisterEvent("PLAYER_TOTEM_UPDATE", Event, true)
		element.colors = setmetatable(element.colors or {}, {__index = colors})
		if element.Destroy then
			anchorTotems(element)
			hooksecurefunc(TotemFrame, "Update", function()
				anchorTotems(element)
			end)
		end
		return true
	end
end

local function Disable(self)
	local element = self.TotemBar
	if element then
		self:UnregisterEvent("PLAYER_TOTEM_UPDATE", Event)
		TotemFrame:Show()
	end
end

oUF:AddElement("TotemBar", Update, Enable, Disable)