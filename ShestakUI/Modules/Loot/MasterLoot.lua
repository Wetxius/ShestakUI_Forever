local T, C, L = unpack(ShestakUI)
if C.loot.lootframe ~= true then return end

----------------------------------------------------------------------------------------
--	MasterLoot by Ammo
----------------------------------------------------------------------------------------
local hexColors = {}
for k, v in pairs(RAID_CLASS_COLORS) do
	hexColors[k] = "|c"..v.colorStr
end
hexColors["UNKNOWN"] = string.format("|cff%02x%02x%02x", 0.6 * 255, 0.6 * 255, 0.6 * 255)

if CUSTOM_CLASS_COLORS then
	local function update()
		for k, v in pairs(CUSTOM_CLASS_COLORS) do
			hexColors[k] = "|c"..v.colorStr
		end
	end
	CUSTOM_CLASS_COLORS:RegisterCallback(update)
	update()
end

local function MasterLoot_RequestRoll(slot)
	DoMasterLootRoll(slot)
end

local function MasterLoot_GiveLoot(slot, candidateId, candidateName)
	MasterLooterFrame.slot = slot
	MasterLooterFrame.candidateId = candidateId
	if LootFrame.selectedQuality >= Constants.LootConsts.MasterLootQualityThreshold then
		StaticPopup_Show("CONFIRM_LOOT_DISTRIBUTION", ITEM_QUALITY_COLORS[LootFrame.selectedQuality].hex..LootFrame.selectedItemName..FONT_COLOR_CODE_CLOSE, candidateName or UNKNOWN, "LootWindow")
	else
		GiveMasterLoot(slot, candidateId)
	end
end

function T.OpenMasterLootMenu()
	local owner = LootFrame.selectedLootButton
	if not owner then return end
	LootFrame.selectedLootButton = nil -- open it only once per click

	local slot = LootFrame.selectedSlot or 0
	MenuUtil.CreateContextMenu(owner, function(_, rootDescription)
		rootDescription:SetTag("MENU_GROUP_LOOT")
		rootDescription:CreateTitle(GIVE_LOOT)

		local classes = {}
		for i = 1, MAX_RAID_MEMBERS do
			local candidate, className, classToken = GetMasterLootCandidate(slot, i)
			if candidate and IsInRaid() then
				classes[classToken] = className
			end
		end

		if IsInRaid() then
			for _, classToken in ipairs(CLASS_SORT_ORDER) do
				local className = classes[classToken]
				if className then
					local classMenu = rootDescription:CreateButton((hexColors[classToken] or hexColors.UNKNOWN)..className.."|r")
					local candidates = {}
					for i = 1, MAX_RAID_MEMBERS do
						local candidate, _, candidateClass = GetMasterLootCandidate(slot, i)
						if candidate and candidateClass == classToken then
							table.insert(candidates, {name = candidate, id = i})
						end
					end
					table.sort(candidates, function(a, b) return a.name < b.name end)

					for _, entry in ipairs(candidates) do
						local candidateId = entry.id
						local candidateName = entry.name
						classMenu:CreateButton((hexColors[classToken] or hexColors.UNKNOWN)..candidateName.."|r", function()
							MasterLoot_GiveLoot(slot, candidateId, candidateName)
						end)
					end
				end
			end
		else
			for i = 1, MAX_PARTY_MEMBERS + 1 do
				local candidate, _, classToken = GetMasterLootCandidate(slot, i)
				if candidate then
					local candidateId = i
					local candidateName = candidate
					rootDescription:CreateButton((hexColors[classToken] or hexColors.UNKNOWN)..candidateName.."|r", function()
						MasterLoot_GiveLoot(slot, candidateId, candidateName)
					end)
				end
			end
		end

		rootDescription:CreateButton(REQUEST_ROLL, function()
			MasterLoot_RequestRoll(slot)
		end)

		local randomCandidates = {}
		local selfCandidate
		local fullName = NameUtil.GetUnmodifiedUnitFullName("player") -- T.name is only the first name
		for i = 1, MAX_RAID_MEMBERS do
			local candidate, _, classToken = GetMasterLootCandidate(slot, i)
			if candidate then
				table.insert(randomCandidates, i)
				if candidate == fullName then
					selfCandidate = {id = i, name = candidate, classToken = classToken}
				end
			end
		end

		if #randomCandidates > 0 then
			local randomCandidateId = randomCandidates[math.random(1, #randomCandidates)]
			rootDescription:CreateButton(L_LOOT_RANDOM, function()
				local candidateName = GetMasterLootCandidate(slot, randomCandidateId)
				MasterLoot_GiveLoot(slot, randomCandidateId, candidateName)
			end)
		end

		if selfCandidate then
			local candidateId = selfCandidate.id
			local candidateName = selfCandidate.name
			local classToken = selfCandidate.classToken
			rootDescription:CreateButton((hexColors[classToken] or hexColors.UNKNOWN)..L_LOOT_SELF.."|r", function()
				MasterLoot_GiveLoot(slot, candidateId, candidateName)
			end)
		end
	end)
end
