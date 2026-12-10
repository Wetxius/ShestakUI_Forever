local T, C, L = unpack(ShestakUI)
if C.unitframe.enable ~= true or C.filger.enable ~= true then return end

----------------------------------------------------------------------------------------
--	The best way to add or delete spell is to go at www.wowhead.com, search for a spell.
--	Example: Renew -> http://www.wowhead.com/spell=139
--	Take the number ID at the end of the URL, and add it to the list
----------------------------------------------------------------------------------------
P_BUFF_ICON_Anchor = CreateFrame("Frame", "P_BUFF_ICON_Anchor", UIParent)
P_PROC_ICON_Anchor = CreateFrame("Frame", "P_PROC_ICON_Anchor", UIParent)
SPECIAL_P_BUFF_ICON_Anchor = CreateFrame("Frame", "SPECIAL_P_BUFF_ICON_Anchor", UIParent)
T_DEBUFF_ICON_Anchor = CreateFrame("Frame", "T_DEBUFF_ICON_Anchor", UIParent)
T_CC_Anchor = CreateFrame("Frame", "T_CC_Anchor", UIParent)
T_BUFF_Anchor = CreateFrame("Frame", "T_BUFF_Anchor", UIParent)
PVE_PVP_DEBUFF_Anchor = CreateFrame("Frame", "PVE_PVP_DEBUFF_Anchor", UIParent)
FOCUS_CC_Anchor = CreateFrame("Frame", "FOCUS_CC_Anchor", UIParent)
COOLDOWN_Anchor = CreateFrame("Frame", "COOLDOWN_Anchor", UIParent)
T_DE_BUFF_BAR_Anchor = CreateFrame("Frame", "T_DE_BUFF_BAR_Anchor", UIParent)
P_BUFF_BAR_Anchor = CreateFrame("Frame", "P_BUFF_BAR_Anchor", UIParent)

C["filger_spells"] = {
	["DRUID"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = 3,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Berserk [Season of Discovery]
			{spellID = 417141, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Dash
			{spellID = 1850, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9821, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Enrage
			{spellID = 5229, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frenzied Regeneration
			{spellID = 22842, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 22895, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 22896, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Nature's Grace
			{spellID = 16886, unitID = "player", caster = "player", filter = "BUFF"},
			-- Nature's Grasp
			{spellID = 16689, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16810, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16811, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16812, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16813, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 17329, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Nature's Swiftness
			{spellID = 17116, unitID = "player", caster = "player", filter = "BUFF"},
			-- Savage Roar [Season of Discovery]
			{spellID = 407988, unitID = "player", caster = "player", filter = "BUFF"},
			-- Survival Instincts [Season of Discovery]
			{spellID = 408024, unitID = "player", caster = "player", filter = "BUFF"},
			-- Tiger's Fury
			{spellID = 5217, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6793, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9845, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9846, unitID = "player", caster = "player", filter = "BUFF", absID = true},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Clearcasting [Omen of Clarity]
			{spellID = 16870, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Eclipse (Lunar) [Season of Discovery]
			{spellID = 408255, unitID = "player", caster = "player", filter = "BUFF"},
			-- Eclipse (Solar) [Season of Discovery]
			{spellID = 408250, unitID = "player", caster = "player", filter = "BUFF"},
			-- Fury of Stormrage [Season of Discovery]
			{spellID = 414800, unitID = "player", caster = "player", filter = "BUFF"},
			-- Dreamstate [Season of Discovery]
			{spellID = 408261, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Metamorphosis Rune (Special, Use) [Rune of Metamorphosis]
			{spellID = 23724, unitID = "player", caster = "player", filter = "BUFF"},
			-- Nimble Healing Touch (Special, Use) [Wushoolay's Charm of Nature]
			{spellID = 24542, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Tanking
			-- Brittle Armor (Special, Use) [Zandalarian Hero Badge]
			{spellID = 24575, unitID = "player", caster = "player", filter = "BUFF"},
			-- Force of Will (Special, Proc) [Force of Will]
			{spellID = 15595, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Physical]
			-- Insight of the Qiraji (Armor Penetration, Use) [Badge of the Swarmguard]
			{spellID = 26481, unitID = "player", caster = "player", filter = "BUFF"},
			-- Jom Gabbar (Attack Power, Use) [Jom Gabbar]
			{spellID = 29604, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Kiss of the Spider (Physical Haste, Use) [Kiss of the Spider]
			{spellID = 28866, unitID = "player", caster = "player", filter = "BUFF"},
			-- Restless Strength (Special, Use) [Zandalarian Hero Medallion]
			{spellID = 24662, unitID = "player", caster = "player", filter = "BUFF"},
			-- Slayer's Crest (Attack Power, Use) [Slayer's Crest]
			{spellID = 28777, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Magic]
			-- Ascendance (Spell Power, Use) [Talisman of Ascendance]
			{spellID = 28204, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ephemeral Power (Spell Power, Use) [Talisman of Ephemeral Power]
			{spellID = 23271, unitID = "player", caster = "player", filter = "BUFF"},
			-- Essence of Sapphiron (Spell Power, Use) [The Restrained Essence of Sapphiron]
			{spellID = 28779, unitID = "player", caster = "player", filter = "BUFF"},
			-- Obsidian Insight (Spell Power, Special, Use) [Eye of Moam]
			{spellID = 26166, unitID = "player", caster = "player", filter = "BUFF"},
			-- Pagle's Broken Reel (Spell Hit, Use) [Nat Pagle's Broken Reel]
			{spellID = 24610, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Eye of Diminution (Special, Use) [Eye of Diminution]
			{spellID = 28862, unitID = "player", caster = "player", filter = "BUFF"},
			-- Unstable Power (Spell Power, Use) [Zandalarian Hero Charm]
			{spellID = 24659, unitID = "player", caster = "player", filter = "BUFF"},

			-- Healing
			-- Chromatic Infusion (Healing Power, Use) [Draconic Infused Emblem]
			{spellID = 27675, unitID = "player", caster = "player", filter = "BUFF"},
			-- Healing of the Ages (Healing Power, Use) [Hibernation Crystal]
			{spellID = 24998, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mar'li's Brain Boost (Mp5, Use) [Mar'li's Eye]
			{spellID = 24268, unitID = "player", caster = "player", filter = "BUFF"},
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26467, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- The Eye of the Dead (Special, Use) [Eye of the Dead]
			{spellID = 28780, unitID = "player", caster = "player", filter = "BUFF"},

			-- Rings
			-- Spell Blasting (Spell Power, Proc) [Wrath of Cenarius]
			{spellID = 25906, unitID = "player", caster = "player", filter = "BUFF"},

			-- Weapons
			-- Bloodbark Cleave (Special, Use) [Bloodbark Crusher / Ritualist's Hammer] [Season of Discovery]
			{spellID = 436482, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Haste (Physical Haste, Proc) [Manual Crowd Pummeler]
			{spellID = 13494, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Haste (Physical Haste, Proc) [Empyrean Demolisher]
			{spellID = 21165, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Enchants
			-- Holy Strength (Strength) [Enchant Weapon - Crusader]
			{spellID = 20007, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Bash r1
			{spellID = 5211, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Bash r2
			{spellID = 6798, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Bash r3
			{spellID = 8983, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Celestial Focus (Starfire Stun)
			{spellID = 16922, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Challenging Roar
			{spellID = 5209, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Demoralizing Roar
			{spellID = 99, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 1735, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 9490, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 9747, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 9898, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Faerie Fire
			{spellID = 770, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 778, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 9749, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 9907, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Faerie Fire (Feral)
			{spellID = 16857, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 17390, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 17391, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 17392, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Feral Charge Effect
			{spellID = 19675, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Hurricane
			-- {spellID = 16914, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Insect Swarm
			{spellID = 5570, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 24974, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 24975, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 24976, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 24977, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Lacerate [Season of Discovery]
			{spellID = 414644, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Mangle (Bear) [Season of Discovery]
			{spellID = 407995, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Mangle (Cat) [Season of Discovery]
			-- {spellID = 407993, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Moonfire
			{spellID = 8921, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8924, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8925, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8926, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8927, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8928, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8929, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9833, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9834, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9835, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Pounce r1
			{spellID = 9005, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Pounce r2
			{spellID = 9823, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Pounce r3
			{spellID = 9827, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Pounce Bleed
			{spellID = 9007, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9824, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9826, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rake
			{spellID = 1822, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 1823, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 1824, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9904, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rip
			{spellID = 1079, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9492, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9493, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9752, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9894, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9896, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Soothe Animal
			{spellID = 2908, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8955, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 9901, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Sunfire [Season of Discovery]
			{spellID = 414684, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Sunfire (Bear) [Season of Discovery]
			-- {spellID = 414687, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Sunfire (Cat) [Season of Discovery]
			-- {spellID = 414689, unitID = "target", caster = "player", filter = "DEBUFF"},

			-- Trinket Effects
		},
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},

			-- Abolish Poison
			{spellID = 2893, unitID = "target", caster = "player", filter = "BUFF"},
			-- Lifebloom [Season of Discovery]
			{spellID = 408124, unitID = "target", caster = "player", filter = "BUFF"},
			-- Living Seed [Season of Discovery]
			{spellID = 414680, unitID = "target", caster = "player", filter = "BUFF"},
			-- Regrowth
			{spellID = 8936, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 8938, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 8939, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 8940, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 8941, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9750, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9856, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9857, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9858, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Rejuvenation
			{spellID = 774, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 1058, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 1430, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 2090, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 2091, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 3627, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 8910, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9839, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9840, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 9841, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25299, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Wild Growth [Season of Discovery]
			{spellID = 408120, unitID = "target", caster = "player", filter = "BUFF"},

			-- Trinket Effects
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26470, unitID = "target", caster = "player", filter = "BUFF", absID = true},
		},
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},

			-- Entangling Roots r1
			{spellID = 339, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r2
			{spellID = 1062, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r3
			{spellID = 5195, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r4
			{spellID = 5196, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r5
			{spellID = 9852, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r6
			{spellID = 9853, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r1 (Nature's Grasp)
			{spellID = 19975, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r2 (Nature's Grasp)
			{spellID = 19974, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r3 (Nature's Grasp)
			{spellID = 19973, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r4 (Nature's Grasp)
			{spellID = 19972, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r5 (Nature's Grasp)
			{spellID = 19971, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r6 (Nature's Grasp)
			{spellID = 19970, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Hibernate
			{spellID = 2637, unitID = "focus", caster = "all", filter = "DEBUFF"},
		},
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Barkskin
			{spellID = 22812, filter = "CD"},
			-- Bash
			{spellID = 5211, filter = "CD"},
			-- Berserk [Season of Discovery]
			{spellID = 417141, filter = "CD", absID = true},
			-- Challenging Roar
			{spellID = 5209, filter = "CD"},
			-- Cower
			{spellID = 8998, filter = "CD"},
			-- Dash
			{spellID = 1850, filter = "CD"},
			-- Enrage
			{spellID = 5229, filter = "CD", absID = true},
			-- Faerie Fire (Feral)
			{spellID = 16857, filter = "CD"},
			-- Feral Charge
			{spellID = 16979, filter = "CD"},
			-- Frenzied Regeneration
			{spellID = 22842, filter = "CD"},
			-- Growl
			{spellID = 6795, filter = "CD"},
			-- Hurricane
			{spellID = 16914, filter = "CD"},
			-- Innervate
			{spellID = 29166, filter = "CD"},
			-- Mangle (Bear) [Season of Discovery]
			{spellID = 407995, filter = "CD"},
			-- Nature's Grasp
			{spellID = 16689, filter = "CD"},
			-- Nature's Swiftness
			{spellID = 17116, filter = "CD"},
			-- Prowl
			{spellID = 5215, filter = "CD"},
			-- Rebirth
			{spellID = 20484, filter = "CD"},
			-- Skull Bash [Season of Discovery]
			{spellID = 410176, filter = "CD"},
			-- Starsurge [Season of Discovery]
			{spellID = 417157, filter = "CD"},
			-- Survival Instincts [Season of Discovery]
			{spellID = 408024, filter = "CD"},
			-- Swiftmend
			{spellID = 18562, filter = "CD"},
			-- Tiger's Fury
			{spellID = 5217, filter = "CD"},
			-- Tranquility
			{spellID = 740, filter = "CD"},
			-- Wild Growth [Season of Discovery]
			{spellID = 408120, filter = "CD"},

			-- Racial
			-- Shadowmeld (Night Elf)
			{spellID = 20580, filter = "CD"},
			-- War Stomp (Tauren)
			{spellID = 20549, filter = "CD", absID = true},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["HUNTER"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Aspect of the Beast
			-- {spellID = 13161, unitID = "player", caster = "player", filter = "BUFF"},
			-- Aspect of the Cheetah
			{spellID = 5118, unitID = "player", caster = "player", filter = "BUFF"},
			-- Aspect of the Hawk
			-- {spellID = 13165, unitID = "player", caster = "player", filter = "BUFF"},
			-- Aspect of the Monkey
			-- {spellID = 13163, unitID = "player", caster = "player", filter = "BUFF"},
			-- Aspect of the Pack
			{spellID = 13159, unitID = "player", caster = "player", filter = "BUFF"},
			-- Aspect of the Wild
			-- {spellID = 20043, unitID = "player", caster = "player", filter = "BUFF"},
			-- Bestial Wrath
			{spellID = 19574, unitID = "pet", caster = "player", filter = "BUFF"},
			-- Cobra Reflexes
			{spellID = 25077, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Dash (Boar / Cat / Hyena / Raptor / Tallstrider / Wolf)
			-- {spellID = 23099, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Deterrence
			{spellID = 19263, unitID = "player", caster = "player", filter = "BUFF"},
			-- Dive (Bat / Bird of Prey / Carrion Bird / Wind Serpent)
			-- {spellID = 23145, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Eagle Eye
			-- {spellID = 6197, unitID = "player", caster = "player", filter = "BUFF"},
			-- Eyes of the Beast
			-- {spellID = 1002, unitID = "player", caster = "player", filter = "BUFF"},
			-- Feed Pet Effect
			-- {spellID = 1539, unitID = "pet", caster = "player", filter = "BUFF"},
			-- Feign Death
			{spellID = 5384, unitID = "player", caster = "player", filter = "BUFF"},
			-- Flanking Strike [Season of Discovery]
			{spellID = 415320, unitID = "player", caster = "player", filter = "BUFF"},
			-- Focus Fire [Season of Discovery]
			{spellID = 428726, unitID = "player", caster = "player", filter = "BUFF"},
			-- Frenzy Effect
			{spellID = 19615, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Furious Howl (Wolf)
			{spellID = 24604, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 24605, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 24603, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 24597, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Kill Command [Season of Discovery]
			{spellID = 409418, unitID = "pet", caster = "player", filter = "BUFF"},
			-- Lock and Load [Season of Discovery]
			{spellID = 415414, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mend Pet
			{spellID = 136, unitID = "pet", caster = "player", filter = "BUFF"},
			-- Prowl (Cat)
			-- {spellID = 24450, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Rapid Fire
			{spellID = 3045, unitID = "player", caster = "player", filter = "BUFF"},
			-- Rapid Killing [Season of Discovery]
			{spellID = 415407, unitID = "player", caster = "player", filter = "BUFF"},
			-- Raptor Fury [Season of Discovery]
			{spellID = 415362, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shell Shield (Turtle)
			{spellID = 26064, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Sniper Training [Season of Discovery]
			{spellID = 415401, unitID = "player", caster = "player", filter = "BUFF"},
			-- Spirit Bond
			-- {spellID = 19579, unitID = "player", caster = "player", filter = "BUFF"},
			-- Tame Beast
			-- {spellID = 1515, unitID = "player", caster = "player", filter = "BUFF"},
			-- Trueshot Aura
			{spellID = 20905, unitID = "pet", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19506, unitID = "pet", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20906, unitID = "pet", caster = "player", filter = "BUFF", absID = true},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Cobra Strikes [Season of Discovery]
			{spellID = 425714, unitID = "pet", caster = "player", filter = "BUFF"},
			-- Quick Shots
			{spellID = 6150, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Arcane Infused (Special, Use) [Arcane Infused Gem]
			{spellID = 23721, unitID = "player", caster = "player", filter = "BUFF"},
			-- Devilsaur Fury (Attack Power, Use) [Devilsaur Eye]
			{spellID = 24352, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Physical]
			-- Earthstrike (Attack Power, Use) [Earthstrike]
			{spellID = 25891, unitID = "player", caster = "player", filter = "BUFF"},
			-- Insight of the Qiraji (Armor Penetration, Use) [Badge of the Swarmguard]
			{spellID = 26481, unitID = "player", caster = "player", filter = "BUFF"},
			-- Jom Gabbar (Attack Power, Use) [Jom Gabbar]
			{spellID = 29604, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Kiss of the Spider (Physical Haste, Use) [Kiss of the Spider]
			{spellID = 28866, unitID = "player", caster = "player", filter = "BUFF"},
			-- Restless Strength (Special, Use) [Zandalarian Hero Medallion]
			{spellID = 24662, unitID = "player", caster = "player", filter = "BUFF"},
			-- Slayer's Crest (Attack Power, Use) [Slayer's Crest]
			{spellID = 28777, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Black Arrow
			{spellID = 3674, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Charge (Boar)
			{spellID = 25999, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Chimera Shot - Scorpid [Season of Discovery]
			{spellID = 409495, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Concussive Shot
			{spellID = 5116, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Counterattack
			{spellID = 19306, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20909, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20910, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Entrapment
			{spellID = 19185, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Explosive Shot [Season of Discovery]
			{spellID = 409552, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Explosive Trap Effect
			-- {spellID = 13812, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Expose Weakness [Season of Discovery]
			{spellID = 409507, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Trap Aura
			{spellID = 13810, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Hunter's Mark
			{spellID = 1130, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14323, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14324, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14325, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Immolation Trap
			{spellID = 13797, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14298, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14299, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14300, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14301, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Improved Concussive Shot
			{spellID = 19410, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Improved Wing Clip
			{spellID = 19229, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Intimidation
			{spellID = 24394, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Lava Breath [Season of Discovery]
			{spellID = 444678, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Scatter Shot
			{spellID = 19503, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Scorpid Poison r1 (Scorpid)
			{spellID = 24640, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Scorpid Poison r2 (Scorpid)
			{spellID = 24583, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Scorpid Poison r3 (Scorpid)
			{spellID = 24586, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Scorpid Poison r4 (Scorpid)
			{spellID = 24587, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Scorpid Sting
			{spellID = 3043, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 14275, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 14276, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 14277, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Screech r1 (Bat / Bird of Prey / Carrion Bird)
			{spellID = 24423, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Screech r2 (Bat / Bird of Prey / Carrion Bird)
			{spellID = 24577, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Screech r3 (Bat / Bird of Prey / Carrion Bird)
			{spellID = 24578, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Screech r4 (Bat / Bird of Prey / Carrion Bird)
			{spellID = 24579, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Serpent Sting
			{spellID = 1978, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 13549, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 13550, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 13551, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 13552, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 13553, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 13554, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 13555, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 25295, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Viper Sting
			{spellID = 3034, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14279, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14280, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Wing Clip
			{spellID = 2974, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14267, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 14268, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- Item Sets
			-- Expose Weakness (Special, Proc) [Dragonstalker Armor]
			{spellID = 23577, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- Trinket Effects
		},
		--[[
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},
		},
		--]]
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},

			-- Freezing Trap Effect
			{spellID = 3355, unitID = "focus", caster = "player", filter = "DEBUFF"},
			-- Scare Beast
			{spellID = 1513, unitID = "focus", caster = "player", filter = "DEBUFF"},
			-- Wyvern Sting
			{spellID = 19386, unitID = "focus", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Arcane Shot
			{spellID = 3044, filter = "CD"},
			-- Aimed Shot
			{spellID = 19434, filter = "CD"},
			-- Bestial Wrath
			{spellID = 19574, filter = "CD"},
			-- Carve [Season of Discovery]
			{spellID = 425711, filter = "CD"},
			-- Chimera Shot [Season of Discovery]
			{spellID = 409433, filter = "CD"},
			-- Concussive Shot
			{spellID = 5116, filter = "CD"},
			-- Counterattack
			{spellID = 19306, filter = "CD"},
			-- Deterrence
			{spellID = 19263, filter = "CD"},
			-- Disengage
			{spellID = 781, filter = "CD"},
			-- Distracting Shot
			{spellID = 20736, filter = "CD"},
			-- Explosive Shot [Season of Discovery]
			{spellID = 409552, filter = "CD"},
			-- Explosive Trap
			{spellID = 13813, filter = "CD"},
			-- Feign Death
			{spellID = 5384, filter = "CD"},
			-- Flanking Strike [Season of Discovery]
			{spellID = 415320, filter = "CD"},
			-- Flare
			{spellID = 1543, filter = "CD", absID = true},
			-- Freezing Trap
			{spellID = 1499, filter = "CD"},
			-- Frost Trap
			{spellID = 13809, filter = "CD"},
			-- Immolation Trap
			{spellID = 13795, filter = "CD"},
			-- Intimidation
			{spellID = 19577, filter = "CD", absID = true},
			-- Kill Command [Season of Discovery]
			{spellID = 409379, filter = "CD"},
			-- Mongoose Bite
			{spellID = 1495, filter = "CD"},
			-- Multi-Shot
			{spellID = 2643, filter = "CD"},
			-- Rapid Fire
			{spellID = 3045, filter = "CD"},
			-- Raptor Strike
			{spellID = 2973, filter = "CD"},
			-- Readiness
			{spellID = 23989, filter = "CD"},
			-- Scare Beast
			{spellID = 1513, filter = "CD"},
			-- Scatter Shot
			{spellID = 19503, filter = "CD"},
			-- Tranquilizing Shot
			{spellID = 19801, filter = "CD"},
			-- Viper Sting
			{spellID = 3034, filter = "CD"},
			-- Volley
			{spellID = 1510, filter = "CD"},
			-- Wyvern Sting
			{spellID = 19386, filter = "CD"},

			-- Pets
			-- Charge (Boar)
			{spellID = 7371, filter = "CD"},
			-- Dash (Boar / Cat / Hyena / Raptor / Tallstrider / Wolf)
			{spellID = 23099, filter = "CD"},
			-- Dive (Bat / Bird of Prey / Carrion Bird / Wind Serpent)
			{spellID = 23145, filter = "CD"},
			-- Shell Shield (Turtle)
			{spellID = 26064, filter = "CD"},
			-- Thunderstomp (Gorilla)
			{spellID = 26090, filter = "CD"},

			-- Racial
			-- Berserking (Mana)
			{spellID = 20554, filter = "CD", absID = true},
			-- Blood Fury
			{spellID = 23234, filter = "CD", absID = true},
			-- Shadowmeld (Night Elf)
			{spellID = 20580, filter = "CD"},
			-- Stoneform (Dwarf)
			{spellID = 20594, filter = "CD"},
			-- War Stomp (Tauren)
			{spellID = 20549, filter = "CD", absID = true},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["MAGE"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Arcane Blast [Season of Discovery]
			{spellID = 400573, unitID = "player", caster = "player", filter = "DEBUFF"},
			-- Arcane Power
			{spellID = 12042, unitID = "player", caster = "player", filter = "BUFF"},
			-- Arcane Surge [Season of Discovery]
			{spellID = 425124, unitID = "player", caster = "player", filter = "BUFF"},
			-- Balefire Bolt [Season of Discovery]
			{spellID = 428878, unitID = "player", caster = "player", filter = "DEBUFF"},
			-- Combustion
			{spellID = 28682, unitID = "player", caster = "player", filter = "BUFF"},
			-- Enlightenment [Season of Discovery]
			{spellID = 412325, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Enlightenment [Season of Discovery]
			{spellID = 412326, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Evocation
			{spellID = 12051, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Ward r1
			{spellID = 543, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Ward r2
			{spellID = 8457, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Ward r3
			{spellID = 8458, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Ward r4
			{spellID = 10223, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Ward r5
			{spellID = 10225, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Ward r1
			{spellID = 6143, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Ward r2
			{spellID = 8461, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Ward r3
			{spellID = 8462, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Ward r4
			{spellID = 10177, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Ward r5
			{spellID = 28609, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ice Barrier
			{spellID = 11426, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 13031, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 13032, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 13033, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ice Block
			{spellID = 11958, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Icy Veins [Season of Discovery]
			{spellID = 429125, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mana Shield r1
			{spellID = 1463, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Shield r2
			{spellID = 8494, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Shield r3
			{spellID = 8495, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Shield r4
			{spellID = 10191, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Shield r5
			{spellID = 10192, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Shield r6
			{spellID = 10193, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Presence of Mind
			{spellID = 12043, unitID = "player", caster = "player", filter = "BUFF"},
			-- Tangled Causality [Season of Discovery]
			{spellID = 25771, unitID = "player", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Clearcasting [Arcane Concentration]
			{spellID = 12536, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fingers of Frost [Season of Discovery]
			{spellID = 400669, unitID = "player", caster = "player", filter = "BUFF"},
			-- Fireball! [Brain Freeze] [Season of Discovery]
			{spellID = 400730, unitID = "player", caster = "player", filter = "BUFF"},
			-- Hot Streak [Season of Discovery]
			{spellID = 400624, unitID = "player", caster = "player", filter = "BUFF"},
			-- Missile Barrage [Season of Discovery]
			{spellID = 400589, unitID = "player", caster = "player", filter = "BUFF"},

			-- Item Sets
			-- Enigma's Answer (Spell Hit, Proc) [Enigma Vestments]
			{spellID = 26129, unitID = "player", caster = "player", filter = "BUFF"},
			-- Fire Resistance (Fire Resistance, Proc) [Frostfire Regalia]
			{spellID = 28765, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Resistance (Frost Resistance, Proc) [Frostfire Regalia]
			{spellID = 28766, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Nature Resistance (Nature Resistance, Proc) [Frostfire Regalia]
			{spellID = 28768, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Shadow Resistance (Shadow Resistance, Proc) [Frostfire Regalia]
			{spellID = 28769, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Arcane Resistance (Arcane Resistance, Proc) [Frostfire Regalia]
			{spellID = 28770, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Netherwind Focus (Special, Proc) [Netherwind Regalia]
			{spellID = 22008, unitID = "player", caster = "player", filter = "BUFF"},
			-- Not There (Special, Proc) [Frostfire Regalia]
			{spellID = 28762, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Arcane Potency (Spell Power, Use) [Hazza'rah's Charm of Magic]
			{spellID = 24544, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mind Quickening (Spell Haste, Use) [Mind Quickening Gem]
			{spellID = 23723, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Magic]
			-- Ascendance (Spell Power, Use) [Talisman of Ascendance]
			{spellID = 28204, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ephemeral Power (Spell Power, Use) [Talisman of Ephemeral Power]
			{spellID = 23271, unitID = "player", caster = "player", filter = "BUFF"},
			-- Essence of Sapphiron (Spell Power, Use) [The Restrained Essence of Sapphiron]
			{spellID = 28779, unitID = "player", caster = "player", filter = "BUFF"},
			-- Obsidian Insight (Spell Power, Special, Use) [Eye of Moam]
			{spellID = 26166, unitID = "player", caster = "player", filter = "BUFF"},
			-- Pagle's Broken Reel (Spell Hit, Use) [Nat Pagle's Broken Reel]
			{spellID = 24610, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Eye of Diminution (Special, Use) [Eye of Diminution]
			{spellID = 28862, unitID = "player", caster = "player", filter = "BUFF"},
			-- Unstable Power (Spell Power, Use) [Zandalarian Hero Charm]
			{spellID = 24659, unitID = "player", caster = "player", filter = "BUFF"},

			-- Rings
			-- Spell Blasting (Spell Power, Proc) [Wrath of Cenarius]
			{spellID = 25906, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Blast Wave r1
			{spellID = 11113, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Blast Wave r2
			{spellID = 13018, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Blast Wave r3
			{spellID = 13019, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Blast Wave r4
			{spellID = 13020, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Blast Wave r5
			{spellID = 13021, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Blizzard
			-- {spellID = 10, unitID = "target", caster = "player", filter = "DEBUFF"},
			--[[
			-- Chilled r1 (Blizzard)
			{spellID = 12484, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Chilled r2 (Blizzard)
			{spellID = 12485, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Chilled r3 (Blizzard)
			{spellID = 12486, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			--]]
			-- Chilled (Frost Armor)
			{spellID = 6136, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Chilled (Ice Armor)
			{spellID = 7321, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Cone of Cold r1
			{spellID = 120, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Cone of Cold r2
			{spellID = 8492, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Cone of Cold r3
			{spellID = 10159, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Cone of Cold r4
			{spellID = 10160, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Cone of Cold r5
			{spellID = 10161, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Counterspell - Silenced
			{spellID = 18469, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Fireball r1
			{spellID = 133, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r2
			{spellID = 143, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r3
			{spellID = 145, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r4
			{spellID = 3140, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r5
			{spellID = 8400, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r6
			{spellID = 8401, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r7
			{spellID = 8402, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r8
			{spellID = 10148, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r9
			{spellID = 10149, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r10
			{spellID = 10150, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r11
			{spellID = 10151, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fireball r12
			{spellID = 25306, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Fire Vulnerability (Improved Scorch)
			{spellID = 22959, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Flamestrike
			-- {spellID = 2120, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frost Nova
			{spellID = 122, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 865, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 6131, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 10230, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbite
			{spellID = 12494, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Frostbolt r1
			{spellID = 116, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r2
			{spellID = 205, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r3
			{spellID = 837, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r4
			{spellID = 7322, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r5
			{spellID = 8406, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r6
			{spellID = 8407, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r7
			{spellID = 8408, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r8
			{spellID = 10179, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r9
			{spellID = 10180, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r10
			{spellID = 10181, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbolt r11
			{spellID = 25304, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostfire Bolt [Season of Discovery]
			{spellID = 401502, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Ignite
			{spellID = 12654, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Impact
			{spellID = 12355, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Living Bomb [Season of Discovery]
			{spellID = 400613, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Living Flame [Season of Discovery]
			-- {spellID = 401558, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Pyroblast
			{spellID = 11366, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 12505, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 12522, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 12523, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 12524, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 12525, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 12526, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 18809, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Spellfrost Bolt [Season of Discovery]
			{spellID = 412532, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Winter's Chill
			{spellID = 12579, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Item Sets
			-- Elemental Vulnerability (Special, Proc) [Frostfire Regalia]
			{spellID = 28772, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Freeze (Special, Proc) [Magister's Regalia / Sorcerer's Regalia]
			{spellID = 27868, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- Trinket Effects
		},
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},

			-- Chronostatic Preservation [Season of Discovery]
			{spellID = 436516, unitID = "target", caster = "player", filter = "BUFF"},
			-- Mass Regeneration [Season of Discovery]
			{spellID = 412510, unitID = "target", caster = "player", filter = "BUFF"},
			-- Rapid Regeneration [Season of Discovery]
			{spellID = 401460, unitID = "target", caster = "player", filter = "BUFF"},
			-- Regeneration [Season of Discovery]
			{spellID = 401417, unitID = "target", caster = "player", filter = "BUFF"},
			-- Temporal Anomaly [Season of Discovery]
			{spellID = 428895, unitID = "target", caster = "player", filter = "BUFF"},
			-- Temporal Beacon [Season of Discovery]
			{spellID = 400735, unitID = "target", caster = "player", filter = "BUFF"},
		},
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},

			-- Polymorph r1
			{spellID = 118, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph r2
			{spellID = 12824, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph r3
			{spellID = 12825, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph r4
			{spellID = 12826, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph: Pig
			{spellID = 28272, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph: Turtle
			{spellID = 28271, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
		},
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Arcane Power
			{spellID = 12042, filter = "CD"},
			-- Arcane Surge [Season of Discovery]
			{spellID = 425124, filter = "CD"},
			-- Blast Wave
			{spellID = 11113, filter = "CD"},
			-- Blink
			{spellID = 1953, filter = "CD"},
			-- Cold Snap
			{spellID = 12472, filter = "CD"},
			-- Combustion
			{spellID = 11129, filter = "CD"},
			-- Cone of Cold
			{spellID = 120, filter = "CD"},
			-- Counterspell
			{spellID = 2139, filter = "CD"},
			-- Displacement [Season of Discovery]
			{spellID = 428861, filter = "CD"},
			-- Fire Blast
			{spellID = 2136, filter = "CD"},
			-- Fire Ward
			{spellID = 543, filter = "CD"},
			-- Frost Nova
			{spellID = 122, filter = "CD"},
			-- Frost Ward
			{spellID = 6143, filter = "CD"},
			-- Frozen Orb [Season of Discovery]
			{spellID = 440802, filter = "CD"},
			-- Ice Barrier
			{spellID = 11426, filter = "CD"},
			-- Ice Block
			{spellID = 11958, filter = "CD"},
			-- Icy Veins [Season of Discovery]
			{spellID = 429125, filter = "CD"},
			-- Living Flame [Season of Discovery]
			{spellID = 401556, filter = "CD"},
			-- Presence of Mind
			{spellID = 12043, filter = "CD"},
			-- Rewind Time [Season of Discovery]
			{spellID = 401462, filter = "CD"},
			-- Temporal Anomaly [Season of Discovery]
			{spellID = 428885, filter = "CD"},

			-- Racial
			-- Berserking (Mana)
			{spellID = 20554, filter = "CD", absID = true},
			-- Cannibalize (Forsaken)
			{spellID = 20577, filter = "CD"},
			-- Escape Artist (Gnome)
			{spellID = 20589, filter = "CD"},
			-- Perception (Human)
			{spellID = 20600, filter = "CD"},
			-- Will of the Forsaken (Forsaken)
			{spellID = 7744, filter = "CD"},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["PALADIN"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Concentration Aura
			-- {spellID = 19746, unitID = "player", caster = "player", filter = "BUFF"},
			-- Devotion Aura
			-- {spellID = 465, unitID = "player", caster = "player", filter = "BUFF"},
			-- Divine Favor
			{spellID = 20216, unitID = "player", caster = "player", filter = "BUFF"},
			-- Divine Protection r1
			{spellID = 498, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Divine Protection r2
			{spellID = 5573, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Divine Shield
			{spellID = 642, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 1020, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Resistance Aura
			-- {spellID = 19891, unitID = "player", caster = "player", filter = "BUFF"},
			-- Forbearance
			{spellID = 25771, unitID = "player", caster = "player", filter = "DEBUFF"},
			-- Frost Resistance Aura
			-- {spellID = 19888, unitID = "player", caster = "player", filter = "BUFF"},
			-- Guarded by the Light [Season of Discovery]
			{spellID = 415058, unitID = "player", caster = "player", filter = "BUFF"},
			-- Holy Shield r1
			{spellID = 20925, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Holy Shield r2
			{spellID = 20927, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Holy Shield r3
			{spellID = 20928, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Horn of Lordaeron [Season of Discovery]
			{spellID = 425600, unitID = "player", caster = "all", filter = "BUFF"},
			-- Inspiration Exemplar [Season of Discovery]
			-- {spellID = 407880, unitID = "player", caster = "all", filter = "BUFF"},
			-- Light's Grace [Season of Discovery]
			{spellID = 428909, unitID = "player", caster = "player", filter = "BUFF"},
			-- Retribution Aura
			-- {spellID = 7294, unitID = "player", caster = "player", filter = "BUFF"},
			-- Sacrifice Redeemed [Season of Discovery]
			{spellID = 407805, unitID = "player", caster = "player", filter = "BUFF"},
			-- Sanctity Aura
			-- {spellID = 20218, unitID = "player", caster = "player", filter = "BUFF"},
			-- Seal of Command
			{spellID = 20375, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20915, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20918, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20919, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20920, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Seal of Justice
			{spellID = 20164, unitID = "player", caster = "player", filter = "BUFF"},
			-- Seal of Light
			{spellID = 20165, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20347, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20348, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20349, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Seal of Martyrdom [Season of Discovery]
			{spellID = 407798, unitID = "player", caster = "player", filter = "BUFF"},
			-- Seal of Righteousness
			{spellID = 21084, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20287, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20288, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20289, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20290, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20291, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20292, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20293, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Seal of Wisdom
			{spellID = 20166, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20356, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20357, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Seal of the Crusader
			{spellID = 21082, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20162, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20305, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20306, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20307, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20308, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Shadow Resistance Aura
			-- {spellID = 19876, unitID = "player", caster = "player", filter = "BUFF"},
			-- Sheath of Light [Season of Discovery]
			{spellID = 426159, unitID = "player", caster = "player", filter = "BUFF"},
			-- Vengeance r1
			{spellID = 20050, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Vengeance r2
			{spellID = 20052, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Vengeance r3
			{spellID = 20053, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Vengeance r4
			{spellID = 20054, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Vengeance r5
			{spellID = 20055, unitID = "player", caster = "player", filter = "BUFF", absID = true},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Aegis [Season of Discovery]
			{spellID = 425585, unitID = "player", caster = "player", filter = "BUFF"},
			-- Reckoning
			{spellID = 20178, unitID = "player", caster = "player", filter = "BUFF"},
			-- Redoubt
			{spellID = 20128, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20131, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20132, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20133, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 20134, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- The Art of War [Season of Discovery]
			{spellID = 53489, unitID = "player", caster = "player", filter = "BUFF"},

			-- Item Sets
			-- Crusader's Wrath (Spell Power, Proc) [Lightforge Armor / Soulforge Armor]
			{spellID = 27499, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Blinding Light (Haste, Use) [Tome of Fiery Redemption]
			{spellID = 23733, unitID = "player", caster = "player", filter = "BUFF"},
			-- Brilliant Light (Spell Critical Strike, Use) [Gri'lek's Charm of Valor]
			{spellID = 24498, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Tanking
			-- Brittle Armor (Special, Use) [Zandalarian Hero Badge]
			{spellID = 24575, unitID = "player", caster = "player", filter = "BUFF"},
			-- Force of Will (Special, Proc) [Force of Will]
			{spellID = 15595, unitID = "player", caster = "player", filter = "BUFF"},
			-- Glyph of Deflection (Block Value, Use) [Glyph of Deflection]
			{spellID = 28773, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Physical]
			-- Earthstrike (Attack Power, Use) [Earthstrike]
			{spellID = 25891, unitID = "player", caster = "player", filter = "BUFF"},
			-- Insight of the Qiraji (Armor Penetration, Use) [Badge of the Swarmguard]
			{spellID = 26481, unitID = "player", caster = "player", filter = "BUFF"},
			-- Jom Gabbar (Attack Power, Use) [Jom Gabbar]
			{spellID = 29604, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Kiss of the Spider (Physical Haste, Use) [Kiss of the Spider]
			{spellID = 28866, unitID = "player", caster = "player", filter = "BUFF"},
			-- Restless Strength (Special, Use) [Zandalarian Hero Medallion]
			{spellID = 24662, unitID = "player", caster = "player", filter = "BUFF"},
			-- Slayer's Crest (Attack Power, Use) [Slayer's Crest]
			{spellID = 28777, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Magic]
			-- Ascendance (Spell Power, Use) [Talisman of Ascendance]
			{spellID = 28204, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ephemeral Power (Spell Power, Use) [Talisman of Ephemeral Power]
			{spellID = 23271, unitID = "player", caster = "player", filter = "BUFF"},
			-- Essence of Sapphiron (Spell Power, Use) [The Restrained Essence of Sapphiron]
			{spellID = 28779, unitID = "player", caster = "player", filter = "BUFF"},
			-- Obsidian Insight (Spell Power, Special, Use) [Eye of Moam]
			{spellID = 26166, unitID = "player", caster = "player", filter = "BUFF"},
			-- Pagle's Broken Reel (Spell Hit, Use) [Nat Pagle's Broken Reel]
			{spellID = 24610, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Eye of Diminution (Special, Use) [Eye of Diminution]
			{spellID = 28862, unitID = "player", caster = "player", filter = "BUFF"},
			-- Unstable Power (Spell Power, Use) [Zandalarian Hero Charm]
			{spellID = 24659, unitID = "player", caster = "player", filter = "BUFF"},

			-- Healing
			-- Chromatic Infusion (Healing Power, Use) [Draconic Infused Emblem]
			{spellID = 27675, unitID = "player", caster = "player", filter = "BUFF"},
			-- Healing of the Ages (Healing Power, Use) [Hibernation Crystal]
			{spellID = 24998, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mar'li's Brain Boost (Mp5, Use) [Mar'li's Eye]
			{spellID = 24268, unitID = "player", caster = "player", filter = "BUFF"},
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26467, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- The Eye of the Dead (Special, Use) [Eye of the Dead]
			{spellID = 28780, unitID = "player", caster = "player", filter = "BUFF"},

			-- Rings
			-- Spell Blasting (Spell Power, Proc) [Wrath of Cenarius]
			{spellID = 25906, unitID = "player", caster = "player", filter = "BUFF"},

			-- Weapons
			-- Haste (Physical Haste, Proc) [Manual Crowd Pummeler]
			{spellID = 13494, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Haste (Physical Haste, Proc) [Empyrean Demolisher]
			{spellID = 21165, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Parasomnia (Special, Proc) [Parasomnia] [Season of Discovery]
			{spellID = 446707, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Strength of the Champion (Strength, Proc) [Arcanite Champion]
			{spellID = 16916, unitID = "player", caster = "player", filter = "BUFF"},

			-- Enchants
			-- Holy Strength (Strength) [Enchant Weapon - Crusader]
			{spellID = 20007, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Avenger's Shield [Season of Discovery]
			{spellID = 407669, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Consecration
			{spellID = 26573, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20116, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20922, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20923, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20924, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Hammer of Justice
			{spellID = 853, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 5588, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 5589, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10308, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Hand of Reckoning [Season of Discovery]
			{spellID = 407631, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Holy Wrath [Season of Discovery]
			{spellID = 2812, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10318, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Judgement of Justice
			{spellID = 20184, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Judgement of Light
			{spellID = 20185, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20344, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20345, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20346, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Judgement of Wisdom
			{spellID = 20186, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20354, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20355, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Judgement of the Crusader
			{spellID = 21183, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20188, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20300, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20301, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20302, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20303, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Repentance
			{spellID = 20066, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Seal of Justice (Stun)
			{spellID = 20170, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Vindication
			{spellID = 67, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 26017, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 26018, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},

			-- Trinket Effects

			-- Enchants
			-- Chilled [Enchant Weapon - Icy Chill]
			{spellID = 20005, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Smite Demon [Enchant Weapon - Demonslaying]
			{spellID = 13907, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Unholy Curse [Enchant Weapon - Unholy Weapon]
			{spellID = 20006, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Venomhide Poison
			{spellID = 14795, unitID = "target", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},

			-- Beacon of Light [Season of Discovery]
			{spellID = 407613, unitID = "target", caster = "player", filter = "BUFF"},
			-- Sacred Shield [Season of Discovery]
			{spellID = 412019, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Sheath of Light [Season of Discovery]
			{spellID = 426162, unitID = "target", caster = "player", filter = "BUFF"},
		},
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},

			-- Turn Undead r1
			{spellID = 2878, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Turn Undead r2
			{spellID = 5627, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
			-- Turn Undead r3
			{spellID = 10326, unitID = "focus", caster = "all", filter = "DEBUFF", absID = true},
		},
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Avenger's Shield [Season of Discovery]
			{spellID = 407669, filter = "CD"},
			-- Blessing of Freedom
			{spellID = 1044, filter = "CD"},
			-- Blessing of Protection
			{spellID = 1022, filter = "CD"},
			-- Blessing of Sacrifice
			{spellID = 6940, filter = "CD"},
			-- Consecration
			{spellID = 26573, filter = "CD"},
			-- Crusader Strike [Season of Discovery]
			{spellID = 407676, filter = "CD"},
			-- Divine Favor
			{spellID = 20216, filter = "CD"},
			-- Divine Intervention
			{spellID = 19752, filter = "CD"},
			-- Divine Protection
			{spellID = 498, filter = "CD", absID = true},
			-- Divine Sacrifice [Season of Discovery]
			{spellID = 407804, filter = "CD"},
			-- Divine Shield
			{spellID = 642, filter = "CD"},
			-- Divine Storm [Season of Discovery]
			{spellID = 407778, filter = "CD"},
			-- Exorcism
			{spellID = 879, filter = "CD"},
			-- Exorcism [Season of Discovery]
			-- {spellID = 415068, filter = "CD"},
			-- Hammer of Justice
			{spellID = 853, filter = "CD"},
			-- Hammer of the Righteous [Season of Discovery]
			{spellID = 407632, filter = "CD"},
			-- Hammer of Wrath
			{spellID = 24275, filter = "CD"},
			-- Hand of Reckoning [Season of Discovery]
			{spellID = 407631, filter = "CD"},
			-- Holy Shield
			{spellID = 20925, filter = "CD", absID = true},
			-- Holy Shock
			{spellID = 20473, filter = "CD"},
			-- Holy Wrath
			{spellID = 2812, filter = "CD"},
			-- Horn of Lordaeron [Season of Discovery]
			{spellID = 425600, filter = "CD"},
			-- Judgement
			{spellID = 20271, filter = "CD", absID = true},
			-- Lay on Hands
			{spellID = 633, filter = "CD"},
			-- Rebuke [Season of Discovery]
			{spellID = 425609, filter = "CD"},
			-- Repentance
			{spellID = 20066, filter = "CD"},
			-- Turn Evil
			{spellID = 10326, filter = "CD"},
			-- Turn Undead
			{spellID = 2878, filter = "CD"},

			-- Racial
			-- Perception (Human)
			{spellID = 20600, filter = "CD"},
			-- Stoneform (Dwarf)
			{spellID = 20594, filter = "CD"},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["PRIEST"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Dispersion [Season of Discovery]
			{spellID = 425294, unitID = "player", caster = "player", filter = "BUFF"},
			-- Elune's Grace
			{spellID = 2651, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19289, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19291, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19292, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19293, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fade r1
			{spellID = 586, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fade r2
			{spellID = 9578, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fade r3
			{spellID = 9579, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fade r4
			{spellID = 9592, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fade r5
			{spellID = 10941, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fade r6
			{spellID = 10942, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Feedback
			{spellID = 13896, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19271, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19273, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19274, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19275, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Inner Fire
			{spellID = 588, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 7128, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 602, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 1006, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10951, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10952, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Inner Focus
			{spellID = 14751, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mind Spike [Season of Discovery]
			{spellID = 431655, unitID = "player", caster = "player", filter = "BUFF"},
			-- Serendipity [Season of Discovery]
			{spellID = 413247, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shadowform
			{spellID = 15473, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shadowguard
			{spellID = 18137, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19308, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19309, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19310, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19311, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19312, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Spirit of Redemption
			{spellID = 27827, unitID = "player", caster = "player", filter = "BUFF"},
			-- Touch of Weakness
			{spellID = 2652, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19261, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19262, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19264, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19265, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19266, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Vampiric Embrace
			-- {spellID = 15290, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Blessed Recovery
			{spellID = 27813, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 27817, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 27818, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Focused Casting [Martyrdom]
			{spellID = 14743, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 27828, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Spirit Tap
			{spellID = 15271, unitID = "player", caster = "player", filter = "BUFF"},
			-- Surge of Light [Season of Discovery]
			{spellID = 431666, unitID = "player", caster = "player", filter = "BUFF"},

			-- Item Sets
			-- Divine Protection (Absorb, Proc) [Vestments of the Devout / Vestments of the Virtuous]
			{spellID = 27779, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Epiphany (Mp5, Proc) [Vestments of Faith]
			{spellID = 28804, unitID = "player", caster = "player", filter = "BUFF"},
			-- Reactive Fade (Special, Proc) [Vestments of Transcendence]
			{spellID = 21976, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Aegis of Preservation (Special, Use) [Aegis of Preservation]
			{spellID = 23780, unitID = "player", caster = "player", filter = "BUFF"},
			-- Rapid Healing (Special, Use) [Hazza'rah's Charm of Healing]
			{spellID = 24546, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Magic]
			-- Ascendance (Spell Power, Use) [Talisman of Ascendance]
			{spellID = 28204, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ephemeral Power (Spell Power, Use) [Talisman of Ephemeral Power]
			{spellID = 23271, unitID = "player", caster = "player", filter = "BUFF"},
			-- Essence of Sapphiron (Spell Power, Use) [The Restrained Essence of Sapphiron]
			{spellID = 28779, unitID = "player", caster = "player", filter = "BUFF"},
			-- Obsidian Insight (Spell Power, Special, Use) [Eye of Moam]
			{spellID = 26166, unitID = "player", caster = "player", filter = "BUFF"},
			-- Pagle's Broken Reel (Spell Hit, Use) [Nat Pagle's Broken Reel]
			{spellID = 24610, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Eye of Diminution (Special, Use) [Eye of Diminution]
			{spellID = 28862, unitID = "player", caster = "player", filter = "BUFF"},
			-- Unstable Power (Spell Power, Use) [Zandalarian Hero Charm]
			{spellID = 24659, unitID = "player", caster = "player", filter = "BUFF"},

			-- Healing
			-- Chromatic Infusion (Healing Power, Use) [Draconic Infused Emblem]
			{spellID = 27675, unitID = "player", caster = "player", filter = "BUFF"},
			-- Healing of the Ages (Healing Power, Use) [Hibernation Crystal]
			{spellID = 24998, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mar'li's Brain Boost (Mp5, Use) [Mar'li's Eye]
			{spellID = 24268, unitID = "player", caster = "player", filter = "BUFF"},
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26467, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- The Eye of the Dead (Special, Use) [Eye of the Dead]
			{spellID = 28780, unitID = "player", caster = "player", filter = "BUFF"},

			-- Rings
			-- Spell Blasting (Spell Power, Proc) [Wrath of Cenarius]
			{spellID = 25906, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Blackout
			{spellID = 15269, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Cripple (Homunculi) [Season of Discovery]
			{spellID = 402808, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of the Elements (Eye of the Void) [Season of Discovery]
			{spellID = 402792, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Shadow (Eye of the Void) [Season of Discovery]
			{spellID = 402791, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Tongues (Eye of the Void) [Season of Discovery]
			{spellID = 402794, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Degrade (Homunculi) [Season of Discovery]
			{spellID = 402818, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Demoralize (Homunculi) [Season of Discovery]
			{spellID = 402811, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Devouring Plague
			{spellID = 2944, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19276, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19277, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19278, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19279, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19280, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Hex of Weakness
			{spellID = 9035, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19281, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19282, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19283, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19284, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19285, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Holy Fire
			{spellID = 14914, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 15262, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 15263, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 15264, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 15265, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 15266, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 15267, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 15261, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Control
			{spellID = 605, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10911, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10912, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Flay r1
			{spellID = 15407, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Flay r2
			{spellID = 17311, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Flay r3
			{spellID = 17312, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Flay r4
			{spellID = 17313, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Flay r5
			{spellID = 17314, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Flay r6
			{spellID = 18807, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Sear (Primary) [Season of Discovery]
			{spellID = 413259, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Sear (Secondary) [Season of Discovery]
			{spellID = 413260, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Soothe
			{spellID = 453, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8192, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10953, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mind Vision
			{spellID = 2096, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10909, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Psychic Scream
			{spellID = 8122, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8124, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10888, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10890, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Shadow Vulnerability (Shadow Weaving)
			{spellID = 15258, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Shadow Word: Pain
			{spellID = 589, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 594, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 970, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 992, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 2767, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10892, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10893, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10894, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Silence
			{spellID = 15487, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Starshards
			{spellID = 10797, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19296, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19299, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19302, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19303, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19304, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 19305, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Touch of Weakness
			{spellID = 2943, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19249, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19251, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19252, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19253, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 19254, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Vampiric Embrace
			{spellID = 15286, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Void Plague [Season of Discovery]
			{spellID = 425204, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Void Zone [Season of Discovery]
			{spellID = 431681, unitID = "target", caster = "player", filter = "DEBUFF"},

			-- Trinket Effects
		},
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},

			-- Abolish Disease
			{spellID = 552, unitID = "target", caster = "player", filter = "BUFF"},
			-- Armor of Faith (Absorb, Proc) [Vestments of Faith]
			{spellID = 28810, unitID = "target", caster = "player", filter = "BUFF"},
			-- Divine Aegis [Season of Discovery]
			{spellID = 431624, unitID = "target", caster = "player", filter = "BUFF"},
			-- Greater Heal (HoT, Proc) [Vestments of Transcendence]
			{spellID = 22009, unitID = "target", caster = "player", filter = "BUFF"},
			-- Inspiration
			{spellID = 14893, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 15357, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 15359, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Lightwell Renew
			{spellID = 7001, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 27873, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 27874, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Power Word: Shield
			{spellID = 17, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 592, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 600, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 3747, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6065, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6066, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10898, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10899, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10900, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10901, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Prayer of Mending [Season of Discovery]
			{spellID = 401859, unitID = "target", caster = "player", filter = "BUFF"},
			-- Renew
			{spellID = 139, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6074, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6075, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6076, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6077, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6078, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10927, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10928, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 10929, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25315, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Weakened Soul
			{spellID = 6788, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Trinket Effects
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26470, unitID = "target", caster = "player", filter = "BUFF", absID = true},
		},
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},

			-- Shackle Undead
			{spellID = 9484, unitID = "focus", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Circle of Healing [Season of Discovery]
			{spellID = 401946, filter = "CD"},
			-- Desperate Prayer
			{spellID = 13908, filter = "CD"},
			-- Devouring Plague
			{spellID = 2944, filter = "CD"},
			-- Dispersion [Season of Discovery]
			{spellID = 425294, filter = "CD"},
			-- Elune's Grace
			{spellID = 2651, filter = "CD"},
			-- Eye of the Void [Season of Discovery]
			{spellID = 402789, filter = "CD"},
			-- Fade
			{spellID = 586, filter = "CD", absID = true},
			-- Fear Ward
			{spellID = 6346, filter = "CD"},
			-- Feedback
			{spellID = 13896, filter = "CD"},
			-- Homunculi [Season of Discovery]
			{spellID = 402799, filter = "CD"},
			-- Inner Focus
			{spellID = 14751, filter = "CD"},
			-- Lightwell
			{spellID = 724, filter = "CD"},
			-- Mind Blast
			{spellID = 8092, filter = "CD"},
			-- Penance [Season of Discovery]
			{spellID = 402174, filter = "CD"},
			-- Power Infusion
			{spellID = 10060, filter = "CD"},
			-- Power Word: Barrier [Season of Discovery]
			{spellID = 425207, filter = "CD"},
			-- Power Word: Shield
			{spellID = 17, filter = "CD"},
			-- Prayer of Mending [Season of Discovery]
			{spellID = 401859, filter = "CD"},
			-- Psychic Scream
			{spellID = 8122, filter = "CD"},
			-- Shadow Word: Death [Season of Discovery]
			{spellID = 401955, filter = "CD"},
			-- Spirit of the Redeemer [Season of Discovery]
			{spellID = 425284, filter = "CD"},
			-- Silence
			{spellID = 15487, filter = "CD", absID = true},
			-- Starshards
			{spellID = 10797, filter = "CD"},
			-- Vampiric Embrace
			{spellID = 15286, filter = "CD"},
			-- Void Plague [Season of Discovery]
			{spellID = 425204, filter = "CD"},
			-- Void Zone [Season of Discovery]
			{spellID = 431681, filter = "CD"},

			-- Racial
			-- Berserking (Mana)
			{spellID = 20554, filter = "CD", absID = true},
			-- Cannibalize (Forsaken)
			{spellID = 20577, filter = "CD"},
			-- Perception (Human)
			{spellID = 20600, filter = "CD"},
			-- Shadowmeld (Night Elf)
			{spellID = 20580, filter = "CD"},
			-- Stoneform (Dwarf)
			{spellID = 20594, filter = "CD"},
			-- Will of the Forsaken (Forsaken)
			{spellID = 7744, filter = "CD"},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["ROGUE"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Adrenaline Rush
			{spellID = 13750, unitID = "player", caster = "player", filter = "BUFF"},
			-- Blade Dance [Season of Discovery]
			{spellID = 400012, unitID = "player", caster = "player", filter = "BUFF"},
			-- Blade Flurry
			{spellID = 13877, unitID = "player", caster = "player", filter = "BUFF"},
			-- Cold Blood
			{spellID = 14177, unitID = "player", caster = "player", filter = "BUFF"},
			-- Evasion
			{spellID = 5277, unitID = "player", caster = "player", filter = "BUFF"},
			-- Envenom [Season of Discovery]
			{spellID = 399963, unitID = "player", caster = "player", filter = "BUFF"},
			-- Ghostly Strike
			{spellID = 14278, unitID = "player", caster = "player", filter = "BUFF"},
			-- Main Gauche [Season of Discovery]
			{spellID = 424919, unitID = "player", caster = "player", filter = "BUFF"},
			-- Master of Subtlety [Season of Discovery]
			{spellID = 425098, unitID = "player", caster = "player", filter = "BUFF"},
			-- Rolling with the Punches [Season of Discovery]
			{spellID = 400015, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shadowstep [Season of Discovery]
			{spellID = 406722, unitID = "player", caster = "player", filter = "BUFF"},
			-- Slice and Dice
			{spellID = 5171, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 6774, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Sprint
			{spellID = 2983, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 8696, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 11305, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Stealth
			-- {spellID = 1784, unitID = "player", caster = "player", filter = "BUFF", absID = true},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Remorseless Attacks
			{spellID = 14143, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 14149, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Item Sets
			-- Bloodfang (HoT, Proc) [Bloodfang Armor]
			{spellID = 23580, unitID = "player", caster = "player", filter = "BUFF"},
			-- Revealed Flaw (Special, Proc) [Bonescythe Armor]
			{spellID = 28815, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Venomous Totem (Special, Use) [Venomous Totem]
			{spellID = 23726, unitID = "player", caster = "player", filter = "BUFF"},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Physical]
			-- Earthstrike (Attack Power, Use) [Earthstrike]
			{spellID = 25891, unitID = "player", caster = "player", filter = "BUFF"},
			-- Insight of the Qiraji (Armor Penetration, Use) [Badge of the Swarmguard]
			{spellID = 26481, unitID = "player", caster = "player", filter = "BUFF"},
			-- Jom Gabbar (Attack Power, Use) [Jom Gabbar]
			{spellID = 29604, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Kiss of the Spider (Physical Haste, Use) [Kiss of the Spider]
			{spellID = 28866, unitID = "player", caster = "player", filter = "BUFF"},
			-- Restless Strength (Special, Use) [Zandalarian Hero Medallion]
			{spellID = 24662, unitID = "player", caster = "player", filter = "BUFF"},
			-- Slayer's Crest (Attack Power, Use) [Slayer's Crest]
			{spellID = 28777, unitID = "player", caster = "player", filter = "BUFF"},

			-- Weapons
			-- Haste (Physical Haste, Proc) [Manual Crowd Pummeler]
			{spellID = 13494, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Haste (Physical Haste, Proc) [Empyrean Demolisher]
			{spellID = 21165, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Enchants
			-- Holy Strength (Strength) [Enchant Weapon - Crusader]
			{spellID = 20007, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Atrophic Poison [Season of Discovery]
			{spellID = 439473, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Between the Eyes [Season of Discovery]
			{spellID = 400009, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Cheap Shot
			{spellID = 1833, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Crippling Poison r1
			{spellID = 3409, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Crippling Poison r2
			{spellID = 11201, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Deadly Poison
			{spellID = 2818, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 2819, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11353, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11354, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 25349, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Expose Armor
			{spellID = 8647, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 8649, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 8650, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11197, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11198, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Garrote
			{spellID = 703, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8631, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8632, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8633, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11289, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11290, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Gouge
			{spellID = 1776, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 1777, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8629, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11285, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11286, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Hemorrhage
			{spellID = 16511, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 17347, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 17348, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Kick - Silenced
			{spellID = 18425, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Kidney Shot
			{spellID = 408, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 8643, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind-numbing Poison
			{spellID = 5760, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 8692, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11398, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Numbing Poison [Season of Discovery]
			{spellID = 439472, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Quick Draw [Season of Discovery]
			{spellID = 398196, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Riposte
			{spellID = 14251, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Rupture
			{spellID = 1943, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8639, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8640, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11273, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11274, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11275, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Saber Lash [Season of Discovery]
			{spellID = 424785, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Sap
			{spellID = 6770, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 2070, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11297, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Sebacious Poison [Season of Discovery]
			{spellID = 439471, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Waylay [Season of Discovery]
			{spellID = 415725, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Wound Poison
			{spellID = 13218, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 13222, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 13223, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 13224, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},

			-- Mace Specialization
			-- Mace Stun Effect
			{spellID = 5530, unitID = "target", caster = "player", filter = "DEBUFF"},

			-- Trinket Effects

			-- Enchants
			-- Chilled [Enchant Weapon - Icy Chill]
			{spellID = 20005, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Smite Demon [Enchant Weapon - Demonslaying]
			{spellID = 13907, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Unholy Curse [Enchant Weapon - Unholy Weapon]
			{spellID = 20006, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Venomhide Poison
			{spellID = 14795, unitID = "target", caster = "player", filter = "DEBUFF"},
		},
		--[[
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},
		},
		--]]
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},

			-- Blind
			{spellID = 2094, unitID = "focus", caster = "player", filter = "DEBUFF"},
			-- Sap
			{spellID = 6770, unitID = "focus", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Adrenaline Rush
			{spellID = 13750, filter = "CD"},
			-- Between the Eyes [Season of Discovery]
			{spellID = 400009, filter = "CD"},
			-- Blade Flurry
			{spellID = 13877, filter = "CD"},
			-- Blind
			{spellID = 2094, filter = "CD"},
			-- Cold Blood
			{spellID = 14177, filter = "CD"},
			-- Distract
			{spellID = 1725, filter = "CD"},
			-- Evasion
			{spellID = 5277, filter = "CD"},
			-- Feint
			{spellID = 1966, filter = "CD"},
			-- Ghostly Strike
			{spellID = 14278, filter = "CD"},
			-- Gouge
			{spellID = 1776, filter = "CD"},
			-- Kick
			{spellID = 1766, filter = "CD"},
			-- Kidney Shot
			{spellID = 408, filter = "CD"},
			-- Main Gauche [Season of Discovery]
			{spellID = 424919, filter = "CD"},
			-- Poisoned Knife [Season of Discovery]
			{spellID = 425012, filter = "CD"},
			-- Premeditation
			{spellID = 14183, filter = "CD"},
			-- Preparation
			{spellID = 14185, filter = "CD"},
			-- Riposte
			{spellID = 14251, filter = "CD"},
			-- Shadowstep [Season of Discovery]
			{spellID = 400029, filter = "CD"},
			-- Sprint
			{spellID = 2983, filter = "CD"},
			-- Stealth
			{spellID = 1784, filter = "CD"},
			-- Tease [Season of Discovery]
			{spellID = 410412, filter = "CD"},
			-- Vanish
			{spellID = 1856, filter = "CD"},

			-- Racial
			-- Berserking (Energy)
			{spellID = 26297, filter = "CD", absID = true},
			-- Blood Fury
			{spellID = 23234, filter = "CD", absID = true},
			-- Cannibalize (Forsaken)
			{spellID = 20577, filter = "CD"},
			-- Escape Artist (Gnome)
			{spellID = 20589, filter = "CD"},
			-- Perception (Human)
			{spellID = 20600, filter = "CD"},
			-- Shadowmeld (Night Elf)
			{spellID = 20580, filter = "CD"},
			-- Stoneform (Dwarf)
			{spellID = 20594, filter = "CD"},
			-- Will of the Forsaken (Forsaken)
			{spellID = 7744, filter = "CD"},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["SHAMAN"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Ancestral Guidance [Season of Discovery]
			{spellID = 409324, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decoy Totem (Redirect) [Season of Discovery]
			{spellID = 425876, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Decoy Totem (Immunity) [Season of Discovery]
			-- {spellID = 436391, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Elemental Devastation
			{spellID = 30165, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 29177, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 29178, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Elemental Mastery
			{spellID = 16166, unitID = "player", caster = "player", filter = "BUFF"},
			-- Far Sight
			-- {spellID = 6196, unitID = "player", caster = "player", filter = "BUFF"},
			--[[
			-- Fire Resistance Totem r1
			{spellID = 8185, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Resistance Totem r2
			{spellID = 10534, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Fire Resistance Totem r3
			{spellID = 10535, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			--]]
			-- Flurry
			{spellID = 16257, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16277, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16278, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16279, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16280, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			--[[
			-- Frost Resistance Totem r1
			{spellID = 8182, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Resistance Totem r2
			{spellID = 10476, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Frost Resistance Totem r3
			{spellID = 10477, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			--]]
			-- Ghost Wolf
			-- {spellID = 2645, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Grace of Air
			-- {spellID = 8836, unitID = "player", caster = "player", filter = "BUFF"},
			-- Grounding Totem Effect
			-- {spellID = 8178, unitID = "player", caster = "player", filter = "BUFF"},
			-- Healing Stream
			-- {spellID = 5672, unitID = "player", caster = "player", filter = "BUFF"},
			-- Lightning Shield r1
			{spellID = 324, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Lightning Shield r2
			{spellID = 325, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Lightning Shield r3
			{spellID = 905, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Lightning Shield r4
			{spellID = 945, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Lightning Shield r5
			{spellID = 8134, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Lightning Shield r6
			{spellID = 10431, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Lightning Shield r7
			{spellID = 10432, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			--[[
			-- Mana Spring Totem r1
			{spellID = 5677, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Spring Totem r2
			{spellID = 10491, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Spring Totem r3
			{spellID = 10493, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Mana Spring Totem r4
			{spellID = 10494, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			--]]
			-- Mental Dexterity [Season of Discovery]
			-- {spellID = 415144, unitID = "player", caster = "player", filter = "BUFF"},
			-- Nature's Swiftness
			{spellID = 16188, unitID = "player", caster = "player", filter = "BUFF"},
			--[[
			-- Nature Resistance Totem r1
			{spellID = 10596, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Nature Resistance Totem r2
			{spellID = 10598, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Nature Resistance Totem r3
			{spellID = 10599, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			--]]
			-- Sentry Totem
			-- {spellID = 6495, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shamanistic Rage [Season of Discovery]
			{spellID = 425336, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Stoneskin Totem
			-- {spellID = 8072, unitID = "player", caster = "player", filter = "BUFF"},
			-- Strength of Earth
			-- {spellID = 8076, unitID = "player", caster = "player", filter = "BUFF"},
			-- Two-Handed Mastery [Season of Discovery]
			-- {spellID = 436365, unitID = "player", caster = "player", filter = "BUFF"},
			-- Water Shield [Season of Discovery]
			{spellID = 408510, unitID = "player", caster = "player", filter = "BUFF"},
			-- Windwall Totem
			-- {spellID = 15108, unitID = "player", caster = "player", filter = "BUFF"},
			-- Wrath of Air Totem
			-- {spellID = 2895, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Clearcasting (Elemental Focus)
			{spellID = 16246, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Focused Casting (Eye of the Storm)
			{spellID = 29063, unitID = "player", caster = "player", filter = "BUFF"},
			-- Maelstrom Weapon [Season of Discovery]
			{spellID = 409946, unitID = "player", caster = "player", filter = "BUFF"},
			-- Power Surge [Season of Discovery]
			{spellID = 415105, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shield Mastery [Season of Discovery]
			{spellID = 408524, unitID = "player", caster = "player", filter = "BUFF"},
			-- Tidal Waves [Season of Discovery]
			{spellID = 432041, unitID = "player", caster = "player", filter = "BUFF"},

			-- Item Sets
			-- Lightning Shield (Mp5, Proc) [The Earthshatterer]
			-- {spellID = 28820, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Stormcaller's Wrath (Spell Power, Proc) [Stormcaller's Garb]
			{spellID = 26121, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Furious Storm (Spell Power, Proc) [The Elements / The Five Thunders]
			{spellID = 27775, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Energized Shield (Special, Use) [Wushoolay's Charm of Spirits]
			{spellID = 24499, unitID = "player", caster = "player", filter = "BUFF"},
			-- Nature Aligned (Spell Power, Use) [Natural Alignment Crystal]
			{spellID = 23734, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Physical]
			-- Earthstrike (Attack Power, Use) [Earthstrike]
			{spellID = 25891, unitID = "player", caster = "player", filter = "BUFF"},
			-- Insight of the Qiraji (Armor Penetration, Use) [Badge of the Swarmguard]
			{spellID = 26481, unitID = "player", caster = "player", filter = "BUFF"},
			-- Jom Gabbar (Attack Power, Use) [Jom Gabbar]
			{spellID = 29604, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Kiss of the Spider (Physical Haste, Use) [Kiss of the Spider]
			{spellID = 28866, unitID = "player", caster = "player", filter = "BUFF"},
			-- Restless Strength (Special, Use) [Zandalarian Hero Medallion]
			{spellID = 24662, unitID = "player", caster = "player", filter = "BUFF"},
			-- Slayer's Crest (Attack Power, Use) [Slayer's Crest]
			{spellID = 28777, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Magic]
			-- Ascendance (Spell Power, Use) [Talisman of Ascendance]
			{spellID = 28204, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ephemeral Power (Spell Power, Use) [Talisman of Ephemeral Power]
			{spellID = 23271, unitID = "player", caster = "player", filter = "BUFF"},
			-- Essence of Sapphiron (Spell Power, Use) [The Restrained Essence of Sapphiron]
			{spellID = 28779, unitID = "player", caster = "player", filter = "BUFF"},
			-- Obsidian Insight (Spell Power, Special, Use) [Eye of Moam]
			{spellID = 26166, unitID = "player", caster = "player", filter = "BUFF"},
			-- Pagle's Broken Reel (Spell Hit, Use) [Nat Pagle's Broken Reel]
			{spellID = 24610, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Eye of Diminution (Special, Use) [Eye of Diminution]
			{spellID = 28862, unitID = "player", caster = "player", filter = "BUFF"},
			-- Unstable Power (Spell Power, Use) [Zandalarian Hero Charm]
			{spellID = 24659, unitID = "player", caster = "player", filter = "BUFF"},

			-- Healing
			-- Chromatic Infusion (Healing Power, Use) [Draconic Infused Emblem]
			{spellID = 27675, unitID = "player", caster = "player", filter = "BUFF"},
			-- Healing of the Ages (Healing Power, Use) [Hibernation Crystal]
			{spellID = 24998, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mar'li's Brain Boost (Mp5, Use) [Mar'li's Eye]
			{spellID = 24268, unitID = "player", caster = "player", filter = "BUFF"},
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26467, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- The Eye of the Dead (Special, Use) [Eye of the Dead]
			{spellID = 28780, unitID = "player", caster = "player", filter = "BUFF"},

			-- Rings
			-- Spell Blasting (Spell Power, Proc) [Wrath of Cenarius]
			{spellID = 25906, unitID = "player", caster = "player", filter = "BUFF"},

			-- Weapons
			-- Haste (Physical Haste, Proc) [Manual Crowd Pummeler]
			{spellID = 13494, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Haste (Physical Haste, Proc) [Empyrean Demolisher]
			{spellID = 21165, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Stun (Special, Proc) [Bloodstorm War Totem / Corrupted Smashbringer] [Season of Discovery]
			{spellID = 446707, unitID = "target", caster = "player", filter = "DEBUFF"},

			-- Enchants
			-- Holy Strength (Strength) [Enchant Weapon - Crusader]
			{spellID = 20007, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Earthbind
			{spellID = 3600, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Flame Shock
			{spellID = 8050, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8052, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8053, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10447, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10448, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 29228, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frost Shock r1
			{spellID = 8056, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frost Shock r2
			{spellID = 8058, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frost Shock r3
			{spellID = 10472, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frost Shock r4
			{spellID = 10473, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Frostbrand Attack
			{spellID = 8034, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8037, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 10458, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 16352, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 16353, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Stormstrike
			{spellID = 17364, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Trinket Effects

			-- Enchants
			-- Chilled [Enchant Weapon - Icy Chill]
			{spellID = 20005, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Smite Demon [Enchant Weapon - Demonslaying]
			{spellID = 13907, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Unholy Curse [Enchant Weapon - Unholy Weapon]
			{spellID = 20006, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Venomhide Poison
			{spellID = 14795, unitID = "target", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},

			-- Ancestral Fortitude
			{spellID = 16177, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16236, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16237, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Earth Shield [Season of Discovery]
			{spellID = 974, unitID = "target", caster = "player", filter = "BUFF"},
			-- Earth Shock (Way of Earth) [Season of Discovery]
			{spellID = 408681, unitID = "target", caster = "player", filter = "BUFF"},
			-- Healing Way
			{spellID = 29203, unitID = "target", caster = "player", filter = "BUFF"},
			-- Lightning Shield (Special, Proc) [The Ten Storms]
			-- {spellID = 23552, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Riptide [Season of Discovery]
			{spellID = 408521, unitID = "target", caster = "player", filter = "BUFF"},
			-- Spirit of the Alpha [Season of Discovery]
			{spellID = 408696, unitID = "target", caster = "player", filter = "BUFF"},
			-- Totemic Power (Armor, Proc) [The Earthshatterer]
			{spellID = 28827, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Totemic Power (Attack Power, Proc) [The Earthshatterer]
			{spellID = 28826, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Totemic Power (Mp5, Proc) [The Earthshatterer]
			{spellID = 28824, unitID = "target", caster = "player", filter = "BUFF", absID = true},
			-- Totemic Power (Spell Power, Proc) [The Earthshatterer]
			{spellID = 28825, unitID = "target", caster = "player", filter = "BUFF", absID = true},

			-- Trinket Effects
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26470, unitID = "target", caster = "player", filter = "BUFF", absID = true},
		},
		--[[
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},
		},
		--]]
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Ancestral Guidance [Season of Discovery]
			{spellID = 409324, filter = "CD"},
			-- Chain Lightning
			{spellID = 421, filter = "CD"},
			-- Decoy Totem [Season of Discovery]
			{spellID = 425874, filter = "CD"},
			-- Earth Shock
			{spellID = 8042, filter = "CD"},
			-- Earth Shock (Way of Earth) [Season of Discovery]
			-- {spellID = 408681, filter = "CD"},
			-- Earthbind Totem
			{spellID = 2484, filter = "CD"},
			-- Elemental Mastery
			{spellID = 16166, filter = "CD"},
			-- Fire Nova [Season of Discovery]
			{spellID = 408341, filter = "CD"},
			-- Fire Nova Totem
			{spellID = 1535, filter = "CD"},
			-- Flame Shock
			{spellID = 8050, filter = "CD"},
			-- Frost Shock
			{spellID = 8056, filter = "CD"},
			-- Grounding Totem
			{spellID = 8177, filter = "CD"},
			-- Healing Rain [Season of Discovery]
			{spellID = 415236, filter = "CD"},
			-- Lava Burst [Season of Discovery]
			{spellID = 408490, filter = "CD"},
			-- Lava Lash [Season of Discovery]
			{spellID = 408507, filter = "CD"},
			-- Mana Tide Totem
			{spellID = 16190, filter = "CD"},
			-- Molten Blast [Season of Discovery]
			{spellID = 425339, filter = "CD"},
			-- Nature's Swiftness
			{spellID = 16188, filter = "CD"},
			-- Reincarnation
			{spellID = 20608, filter = "CD"},
			-- Riptide [Season of Discovery]
			{spellID = 408521, filter = "CD"},
			-- Shamanistic Rage [Season of Discovery]
			{spellID = 425336, filter = "CD", absID = true},
			-- Stoneclaw Totem
			{spellID = 5730, filter = "CD"},
			-- Stormstrike
			{spellID = 17364, filter = "CD"},

			-- Racial
			-- Berserking (Mana)
			{spellID = 20554, filter = "CD", absID = true},
			-- Blood Fury
			{spellID = 23234, filter = "CD", absID = true},
			-- War Stomp (Tauren)
			{spellID = 20549, filter = "CD", absID = true},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["WARLOCK"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Amplify Curse
			{spellID = 18288, unitID = "player", caster = "player", filter = "BUFF"},
			-- Backdraft [Season of Discovery]
			{spellID = 427713, unitID = "player", caster = "player", filter = "BUFF"},
			-- Blood Pact (Imp)
			-- {spellID = 6307, unitID = "player", caster = "all", filter = "BUFF"},
			-- Consume Shadows (Voidwalker)
			-- {spellID = 17767, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Demonic Grace [Season of Discovery]
			{spellID = 425463, unitID = "player", caster = "player", filter = "BUFF"},
			-- Demonic Pact [Season of Discovery]
			-- {spellID = 425467, unitID = "player", caster = "player", filter = "BUFF"},
			-- Eye of Kilrogg
			-- {spellID = 126, unitID = "player", caster = "player", filter = "BUFF"},
			--[[
			-- Fire Shield r1 (Imp)
			{spellID = 2947, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Fire Shield r2 (Imp)
			{spellID = 8316, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Fire Shield r3 (Imp)
			{spellID = 8317, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Fire Shield r4 (Imp)
			{spellID = 11770, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Fire Shield r5 (Imp)
			{spellID = 11771, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			--]]
			-- Health Funnel
			-- {spellID = 755, unitID = "player", caster = "player", filter = "BUFF"},
			-- Hellfire
			-- {spellID = 1949, unitID = "player", caster = "player", filter = "BUFF"},
			-- Immolation Aura [Season of Discovery]
			{spellID = 427726, unitID = "player", caster = "player", filter = "BUFF"},
			-- Incinerate [Season of Discovery]
			{spellID = 412758, unitID = "player", caster = "player", filter = "BUFF"},
			--[[
			-- Master Demonologist (Imp - Reduced Threat)
			{spellID = 23759, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Master Demonologist (Voidwalker - Reduced Physical Taken)
			{spellID = 23760, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Master Demonologist (Succubus - Increased Damage)
			{spellID = 23761, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Master Demonologist (Felhunter - Increased Resistance)
			{spellID = 23762, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			--]]
			-- Paranoia (Felhunter)
			-- {spellID = 19480, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Phase Shift (Imp)
			-- {spellID = 4511, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Sacrifice (Voidwalker)
			{spellID = 7812, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19438, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19440, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19441, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19442, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 19443, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Shadow Ward
			{spellID = 6229, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 11739, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 11740, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 28610, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Soul Link
			-- {spellID = 25228, unitID = "player", caster = "player", filter = "BUFF"},
			-- Tainted Blood (Felhunter)
			-- {spellID = 19478, unitID = "pet", caster = "all", filter = "BUFF"},
			-- Vengeance [Season of Discovery]
			{spellID = 426195, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Dance of the Wicked [Season of Discovery]
			{spellID = 412800, unitID = "player", caster = "player", filter = "BUFF"},
			-- Demonic Knowledge [Season of Discovery]
			-- {spellID = 412735, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shadow and Flame [Season of Discovery]
			{spellID = 426311, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shadow Trance
			{spellID = 17941, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Blessing of the Black Book (Special, Use) [The Black Book]
			{spellID = 23720, unitID = "pet", caster = "player", filter = "BUFF"},
			-- Massive Destruction (Spell Critical Strike, Use) [Hazza'rah's Charm of Destruction]
			{spellID = 24543, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Magic]
			-- Ascendance (Spell Power, Use) [Talisman of Ascendance]
			{spellID = 28204, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Ephemeral Power (Spell Power, Use) [Talisman of Ephemeral Power]
			{spellID = 23271, unitID = "player", caster = "player", filter = "BUFF"},
			-- Essence of Sapphiron (Spell Power, Use) [The Restrained Essence of Sapphiron]
			{spellID = 28779, unitID = "player", caster = "player", filter = "BUFF"},
			-- Obsidian Insight (Spell Power, Special, Use) [Eye of Moam]
			{spellID = 26166, unitID = "player", caster = "player", filter = "BUFF"},
			-- Pagle's Broken Reel (Spell Hit, Use) [Nat Pagle's Broken Reel]
			{spellID = 24610, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Eye of Diminution (Special, Use) [Eye of Diminution]
			{spellID = 28862, unitID = "player", caster = "player", filter = "BUFF"},
			-- Unstable Power (Spell Power, Use) [Zandalarian Hero Charm]
			{spellID = 24659, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Aftermath
			{spellID = 18118, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Charge Stun (Metamorphosis) [Season of Discover]
			{spellID = 7922, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Corruption r1
			{spellID = 172, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Corruption r2
			{spellID = 6222, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Corruption r3
			{spellID = 6223, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Corruption r4
			{spellID = 7648, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Corruption r5
			{spellID = 11671, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Corruption r6
			{spellID = 11672, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Corruption r7
			{spellID = 25311, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Cripple (Doomguard)
			{spellID = 20812, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Agony
			{spellID = 980, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 1014, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 6217, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11711, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11712, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11713, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Curse of Doom
			{spellID = 603, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Curse of Exhaustion
			{spellID = 18223, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Curse of Idiocy
			{spellID = 1010, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Curse of Recklessness
			{spellID = 704, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 7658, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 7659, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11717, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Shadow
			{spellID = 17862, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 17937, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Tongues
			{spellID = 1714, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11719, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Weakness r1
			{spellID = 702, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Weakness r2
			{spellID = 1108, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Weakness r3
			{spellID = 6205, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Weakness r4
			{spellID = 7646, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Weakness r5
			{spellID = 11707, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Weakness r6
			{spellID = 11708, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of the Elements
			{spellID = 1490, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11721, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11722, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Death Coil
			{spellID = 6789, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 17925, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 17926, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Demonic Howl (Metamorphosis) [Season of Discovery]
			{spellID = 412789, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Drain Life
			{spellID = 689, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 699, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 709, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 7651, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11699, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11700, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Drain Mana
			{spellID = 5138, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 6226, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11703, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11704, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Drain Soul
			{spellID = 1120, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8288, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 8289, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11675, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Enslave Demon
			{spellID = 1098, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11725, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11726, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Haunt [Season of Discovery]
			{spellID = 403501, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Howl of Terror
			{spellID = 5484, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 17928, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Immolate
			{spellID = 348, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 707, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 1094, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 2941, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11665, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11667, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 11668, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 25309, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Lake of Fire [Season of Discovery]
			-- {spellID = 403650, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Menace (Metamorphosis) [Season of Discovery]
			{spellID = 403828, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Pyroclasm
			{spellID = 18093, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Rain of Fire
			-- {spellID = 5740, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Seduction (Succubus)
			{spellID = 6358, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Shadowflame [Season of Discovery]
			{spellID = 426325, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Shadow Vulnerability r1 (Improved Shadow Bolt)
			{spellID = 17794, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Shadow Vulnerability r2 (Improved Shadow Bolt)
			{spellID = 17798, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Shadow Vulnerability r3 (Improved Shadow Bolt)
			{spellID = 17797, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Shadow Vulnerability r4 (Improved Shadow Bolt)
			{spellID = 17799, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Shadow Vulnerability r5 (Improved Shadow Bolt)
			{spellID = 17800, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Siphon Life
			{spellID = 18265, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 18879, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 18880, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 18881, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Spell Lock (Felhunter)
			{spellID = 24259, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Rend (Doomguard)
			{spellID = 21949, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Tainted Blood Effect (Felhunter)
			{spellID = 19479, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Unstable Affliction [Season of Discovery]
			{spellID = 427717, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Unstable Affliction (Silence) [Season of Discovery]
			{spellID = 427719, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- Trinket Effects
		},
		--[[
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},
		},
		--]]
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},

			-- Banish
			{spellID = 710, unitID = "focus", caster = "player", filter = "DEBUFF"},
			-- Fear
			{spellID = 5782, unitID = "focus", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Amplify Curse
			{spellID = 18288, filter = "CD"},
			-- Chaos Bolt [Season of Discovery]
			{spellID = 403629, filter = "CD"},
			-- Conflagrate
			{spellID = 17962, filter = "CD"},
			-- Curse of Doom
			{spellID = 603, filter = "CD"},
			-- Death Coil
			{spellID = 6789, filter = "CD"},
			-- Demon Charge (Metamorphosis) [Season of Discovery]
			{spellID = 412788, filter = "CD"},
			-- Demonic Grace (Metamorphosis) [Season of Discovery]
			{spellID = 425463, filter = "CD"},
			-- Demonic Howl (Metamorphosis) [Season of Discovery]
			{spellID = 412789, filter = "CD"},
			-- Drain Life [Season of Discovery]
			{spellID = 403677, filter = "CD", absID = true},
			-- Fel Domination
			{spellID = 18708, filter = "CD"},
			-- Haunt [Season of Discovery]
			{spellID = 403501, filter = "CD"},
			-- Howl of Terror
			{spellID = 5484, filter = "CD"},
			-- Inferno
			{spellID = 1122, filter = "CD", absID = true},
			-- Menace (Metamorphosis) [Season of Discovery]
			{spellID = 403828, filter = "CD"},
			-- Ritual of Doom
			{spellID = 18540, filter = "CD"},
			-- Shadow Cleave (Metamorphosis) [Season of Discovery]
			{spellID = 403835, filter = "CD"},
			-- Shadowflame [Season of Discovery]
			{spellID = 426320, filter = "CD"},
			-- Shadow Ward
			{spellID = 6229, filter = "CD"},
			-- Shadowburn
			{spellID = 17877, filter = "CD"},
			-- Soul Fire
			{spellID = 6353, filter = "CD"},
			-- Vengeance [Season of Discovery]
			{spellID = 426195, filter = "CD"},

			-- Pets
			-- Rain of Fire (Doomguard)
			{spellID = 4629, filter = "CD", absID = true},
			-- Spell Lock (Felhunter)
			{spellID = 19244, filter = "CD"},
			-- Suffering (Voidwalker)
			{spellID = 17735, filter = "CD"},

			-- Racial
			-- Blood Fury
			{spellID = 23234, filter = "CD", absID = true},
			-- Cannibalize (Forsaken)
			{spellID = 20577, filter = "CD"},
			-- Escape Artist (Gnome)
			{spellID = 20589, filter = "CD"},
			-- Perception (Human)
			{spellID = 20600, filter = "CD"},
			-- Will of the Forsaken (Forsaken)
			{spellID = 7744, filter = "CD"},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["WARRIOR"] = {
		{
			Name = "P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_BUFF_ICON_Anchor},

			-- Battle Shout
			{spellID = 6673, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 5242, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 6192, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 11549, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 11550, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 11551, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 25289, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Berserker Rage
			{spellID = 18499, unitID = "player", caster = "player", filter = "BUFF"},
			-- Bloodrage
			{spellID = 29131, unitID = "player", caster = "player", filter = "BUFF"},
			-- Bloodthirst
			{spellID = 23885, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23886, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23887, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23888, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Commanding Shout [Season of Discovery]
			{spellID = 403215, unitID = "player", caster = "all", filter = "BUFF"},
			-- Death Wish
			{spellID = 12328, unitID = "player", caster = "player", filter = "BUFF"},
			-- Enrage (Wrecking Crew) [Season of Discovery]
			{spellID = 427066, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Enraged Regeneration [Season of Discovery]
			{spellID = 402913, unitID = "player", caster = "player", filter = "BUFF"},
			-- Flagellation [Season of Discovery]
			{spellID = 402906, unitID = "player", caster = "player", filter = "BUFF"},
			-- Flurry
			{spellID = 12966, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 12967, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 12968, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 12969, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 12970, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Last Stand
			{spellID = 12975, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 12976, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Rampage [Season of Discovery]
			--FIXME {spellID = 426942, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Recklessness
			{spellID = 1719, unitID = "player", caster = "player", filter = "BUFF"},
			-- Retaliation
			{spellID = 20230, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shield Wall
			{spellID = 871, unitID = "player", caster = "player", filter = "BUFF"},
			-- Sweeping Strikes
			{spellID = 12292, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "P_PROC_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", P_PROC_ICON_Anchor},

			-- Buffs
			-- Blood Craze
			{spellID = 16488, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16490, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 16491, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Blood Surge [Season of Discovery]
			{spellID = 413399, unitID = "player", caster = "player", filter = "BUFF"},
			-- Enrage
			{spellID = 12880, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 14201, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 14202, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 14203, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 14204, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Enrage (Consumed By Rage) [Season of Discovery]
			{spellID = 425415, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Taste for Blood [Season of Discovery]
			{spellID = 426969, unitID = "player", caster = "player", filter = "BUFF"},

			-- Item Sets
			-- Cheat Death (Special, Proc) [Dreadnaught's Battlegear]
			{spellID = 28846, unitID = "player", caster = "player", filter = "BUFF"},
			-- Parry (Parry, Proc) [Battlegear of Wrath]
			{spellID = 23547, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Warrior's Wrath (Special, Proc) [Battlegear of Wrath]
			{spellID = 21887, unitID = "player", caster = "player", filter = "BUFF"},

			-- Trinkets
			-- Class
			-- Gift of Life (Health, Use) [Lifegiving Gem]
			{spellID = 23725, unitID = "player", caster = "player", filter = "BUFF"},

			-- Darkmoon Cards
			-- Aura of the Blue Dragon (Special, Proc) [Darkmoon Card: Blue Dragon]
			{spellID = 23684, unitID = "player", caster = "player", filter = "BUFF"},
			-- Decay (Special, Proc) [Darkmoon Card: Decay] [Season of Discovery]
			{spellID = 446393, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Overgrowth (Special, Proc) [Darkmoon Card: Overgrowth] [Season of Discovery]
			{spellID = 446394, unitID = "player", caster = "player", filter = "BUFF"},
			-- Torment (Special, Proc) [Darkmoon Card: Torment] [Season of Discovery]
			{spellID = 446391, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},

			-- PvP Trinkets
			-- Aura of Protection (Absorb, Use) [Arena Grand Master]
			{spellID = 23506, unitID = "player", caster = "player", filter = "BUFF"},
			-- Damage Absorb (Absorb, Use) [Arathi Basin Trinket]
			{spellID = 25750, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25747, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 25746, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			{spellID = 23991, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Universal
			-- Arcane Shroud (Threat Reduction, Use) [Fetish of the Sand Reaver]
			{spellID = 26400, unitID = "player", caster = "player", filter = "BUFF"},
			-- Chitinous Spikes (Special, Use) [Fetish of Chitinous Spikes]
			{spellID = 26168, unitID = "player", caster = "player", filter = "BUFF"},
			-- Heart of the Scale (Special, Use) [Heart of the Scale]
			{spellID = 17275, unitID = "player", caster = "player", filter = "BUFF"},
			-- Loatheb's Reflection (Magic Resistance, Use) [Loatheb's Reflection]
			{spellID = 28778, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mercurial Shield (Magic Resistance, Use) [Petrified Scarab]
			{spellID = 26464, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Burrower's Shell (Absorb, Use) [The Burrower's Shell]
			{spellID = 29506, unitID = "player", caster = "player", filter = "BUFF"},
			-- The Lion Horn of Stormwind (Special, Proc) [The Lion Horn of Stormwind]
			{spellID = 18946, unitID = "player", caster = "player", filter = "BUFF"},

			-- Tanking
			-- Brittle Armor (Special, Use) [Zandalarian Hero Badge]
			{spellID = 24575, unitID = "player", caster = "player", filter = "BUFF"},
			-- Force of Will (Special, Proc) [Force of Will]
			{spellID = 15595, unitID = "player", caster = "player", filter = "BUFF"},
			-- Glyph of Deflection (Block Value, Use) [Glyph of Deflection]
			{spellID = 28773, unitID = "player", caster = "player", filter = "BUFF"},

			-- Damage [Physical]
			-- Earthstrike (Attack Power, Use) [Earthstrike]
			{spellID = 25891, unitID = "player", caster = "player", filter = "BUFF"},
			-- Insight of the Qiraji (Armor Penetration, Use) [Badge of the Swarmguard]
			{spellID = 26481, unitID = "player", caster = "player", filter = "BUFF"},
			-- Jom Gabbar (Attack Power, Use) [Jom Gabbar]
			{spellID = 29604, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Kiss of the Spider (Physical Haste, Use) [Kiss of the Spider]
			{spellID = 28866, unitID = "player", caster = "player", filter = "BUFF"},
			-- Restless Strength (Special, Use) [Zandalarian Hero Medallion]
			{spellID = 24662, unitID = "player", caster = "player", filter = "BUFF"},
			-- Slayer's Crest (Attack Power, Use) [Slayer's Crest]
			{spellID = 28777, unitID = "player", caster = "player", filter = "BUFF"},

			-- Weapons
			-- Haste (Physical Haste, Proc) [Manual Crowd Pummeler]
			{spellID = 13494, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Haste (Physical Haste, Proc) [Empyrean Demolisher]
			{spellID = 21165, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Parasomnia (Special, Proc) [Parasomnia] [Season of Discovery]
			{spellID = 446707, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Strength of the Champion (Strength, Proc) [Arcanite Champion]
			{spellID = 16916, unitID = "player", caster = "player", filter = "BUFF"},

			-- Enchants
			-- Holy Strength (Strength) [Enchant Weapon - Crusader]
			{spellID = 20007, unitID = "player", caster = "player", filter = "BUFF"},
		},
		{
			Name = "T_DEBUFF_ICON",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", T_DEBUFF_ICON_Anchor},

			-- Challenging Shout
			{spellID = 1161, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Charge Stun
			{spellID = 7922, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Concussion Blow
			{spellID = 12809, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Demoralizing Shout
			{spellID = 1160, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 6190, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11554, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11555, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11556, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Disarm
			{spellID = 676, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Hamstring r1
			{spellID = 1715, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Hamstring r2
			{spellID = 7372, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Hamstring r3
			{spellID = 7373, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Improved Hamstring
			{spellID = 23694, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Intercept Stun
			{spellID = 20253, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20614, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20615, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Intimidating Shout (Cower)
			{spellID = 20511, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Intimidating Shout (Fear)
			{spellID = 5246, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Mocking Blow
			{spellID = 694, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 7400, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 7402, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20559, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			{spellID = 20560, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Mortal Strike
			{spellID = 12294, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 21551, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 21552, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 21553, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Piercing Howl
			{spellID = 12323, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Rend r1
			{spellID = 772, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rend r2
			{spellID = 6546, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rend r3
			{spellID = 6547, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rend r4
			{spellID = 6548, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rend r5
			{spellID = 11572, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rend r6
			{spellID = 11573, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Rend r7
			{spellID = 11574, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Revenge Stun
			{spellID = 12798, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Shield Bash - Silenced
			{spellID = 18498, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Sunder Armor
			{spellID = 7386, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 7405, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 8380, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11596, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			{spellID = 11597, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Thunder Clap r1
			{spellID = 6343, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Thunder Clap r2
			{spellID = 8198, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Thunder Clap r3
			{spellID = 8204, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Thunder Clap r4
			{spellID = 8205, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Thunder Clap r5
			{spellID = 11580, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Thunder Clap r6
			{spellID = 11581, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},

			-- Mace Specialization
			-- Mace Stun Effect
			{spellID = 5530, unitID = "target", caster = "player", filter = "DEBUFF"},

			-- Trinket Effects

			-- Enchants
			-- Chilled [Enchant Weapon - Icy Chill]
			{spellID = 20005, unitID = "target", caster = "player", filter = "DEBUFF", absID = true},
			-- Smite Demon [Enchant Weapon - Demonslaying]
			{spellID = 13907, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Unholy Curse [Enchant Weapon - Unholy Weapon]
			{spellID = 20006, unitID = "target", caster = "player", filter = "DEBUFF"},
			-- Venomhide Poison
			{spellID = 14795, unitID = "target", caster = "player", filter = "DEBUFF"},
		},
		{
			Name = "T_DE/BUFF_BAR",
			Direction = "UP",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 186,
			Position = {"LEFT", T_DE_BUFF_BAR_Anchor},

			-- Intervene [Season of Discovery]
			{spellID = 403338, unitID = "target", caster = "player", filter = "BUFF"},
		},
		--[[
		{
			Name = "PVE/PVP_CC",
			Direction = "DOWN",
			IconSide = "LEFT",
			Mode = "BAR",
			Interval = 3,
			Alpha = 1,
			IconSize = 25,
			BarWidth = 189,
			Position = {"LEFT", PVE_PVP_CC_Anchor},
		},
		--]]
		{
			Name = "COOLDOWN",
			Direction = "RIGHT",
			Mode = "ICON",
			Interval = C.filger.cooldown_space,
			Alpha = 1,
			IconSize = C.filger.cooldown_size,
			Position = {"TOP", COOLDOWN_Anchor},

			-- Self
			-- Berserker Rage
			{spellID = 18499, filter = "CD"},
			-- Bloodrage
			{spellID = 2687, filter = "CD"},
			-- Bloodthirst
			{spellID = 23881, filter = "CD"},
			-- Challenging Shout
			{spellID = 1161, filter = "CD"},
			-- Charge
			{spellID = 100, filter = "CD"},
			-- Concussion Blow
			{spellID = 12809, filter = "CD"},
			-- Death Wish
			{spellID = 12328, filter = "CD"},
			-- Disarm
			{spellID = 676, filter = "CD", absID = true},
			-- Enraged Regeneration [Season of Discovery]
			{spellID = 402913, filter = "CD"},
			-- Heroic Strike
			{spellID = 78, filter = "CD"},
			-- Intercept
			{spellID = 20252, filter = "CD"},
			-- Intervene [Season of Discovery]
			{spellID = 403338, filter = "CD"},
			-- Intimidating Shout
			{spellID = 5246, filter = "CD"},
			-- Last Stand
			{spellID = 12975, filter = "CD"},
			-- Mocking Blow
			{spellID = 694, filter = "CD"},
			-- Mortal Strike
			{spellID = 12294, filter = "CD"},
			-- Overpower
			{spellID = 7384, filter = "CD"},
			-- Pummel
			{spellID = 6552, filter = "CD", absID = true},
			-- Raging Blow [Season of Discovery]
			{spellID = 402911, filter = "CD"},
			-- Rallying Cry [Season of Discovery]
			{spellID = 426490, filter = "CD"},
			-- Recklessness
			{spellID = 1719, filter = "CD"},
			-- Retaliation
			{spellID = 20230, filter = "CD"},
			-- Revenge
			{spellID = 6572, filter = "CD"},
			-- Shield Bash
			{spellID = 72, filter = "CD"},
			-- Shield Block
			{spellID = 2565, filter = "CD"},
			-- Shield Slam
			{spellID = 23922, filter = "CD"},
			-- Shield Wall
			{spellID = 871, filter = "CD"},
			-- Slam [Season of Discovery]
			{spellID = 1464, filter = "CD"},
			-- Sweeping Strikes
			{spellID = 12292, filter = "CD"},
			-- Taunt
			{spellID = 355, filter = "CD"},
			-- Thunder Clap
			{spellID = 6343, filter = "CD", absID = true},
			-- Victory Rush [Season of Discovery]
			{spellID = 402927, filter = "CD"},
			-- Whirlwind
			{spellID = 1680, filter = "CD", absID = true},

			-- Racial
			-- Berserking (Rage)
			{spellID = 26296, filter = "CD", absID = true},
			-- Blood Fury
			{spellID = 23234, filter = "CD", absID = true},
			-- Cannibalize (Forsaken)
			{spellID = 20577, filter = "CD"},
			-- Escape Artist (Gnome)
			{spellID = 20589, filter = "CD"},
			-- Perception (Human)
			{spellID = 20600, filter = "CD"},
			-- Shadowmeld (Night Elf)
			{spellID = 20580, filter = "CD"},
			-- Stoneform (Dwarf)
			{spellID = 20594, filter = "CD"},
			-- War Stomp (Tauren)
			{spellID = 20549, filter = "CD", absID = true},
			-- Will of the Forsaken (Forsaken)
			{spellID = 7744, filter = "CD"},

			-- Items
			-- Back
			{slotID = 15, filter = "CD"},
			-- Belt
			{slotID = 6, filter = "CD"},
			-- Gloves
			{slotID = 10, filter = "CD"},
			-- Neck
			{slotID = 2, filter = "CD"},
			-- Rings
			{slotID = 11, filter = "CD"},
			{slotID = 12, filter = "CD"},
			-- Trinkets
			{slotID = 13, filter = "CD"},
			{slotID = 14, filter = "CD"},
		},
	},
	["ALL"] = {
		{
			Name = "SPECIAL_P_BUFF_ICON",
			Direction = "LEFT",
			Mode = "ICON",
			Interval = C.filger.buffs_space,
			Alpha = 1,
			IconSize = C.filger.buffs_size,
			Position = {"TOP", SPECIAL_P_BUFF_ICON_Anchor},

			-- Potions: Classic
			-- Greater Stoneshield Potion
			{spellID = 17540, unitID = "player", caster = "player", filter = "BUFF"},
			-- Mighty Rage Potion
			{spellID = 17528, unitID = "player", caster = "player", filter = "BUFF"},
			-- Magic Resistance Potion
			{spellID = 11364, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Greater Arcane Protection Potion
			{spellID = 17549, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Greater Fire Protection Potion
			{spellID = 17543, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Greater Frost Protection Potion
			{spellID = 17544, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Greater Nature Protection Potion
			{spellID = 17546, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Greater Shadow Protection Potion
			{spellID = 17548, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Greater Holy Protection Potion
			{spellID = 17545, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Potions: Miscellaneous
			-- Swiftness Potion
			{spellID = 2379, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Lesser Invisibility Potion
			{spellID = 3680, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Invisibility Potion
			{spellID = 11392, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Free Action Potion
			{spellID = 6615, unitID = "player", caster = "player", filter = "BUFF"},
			-- Living Action Potion
			{spellID = 24364, unitID = "player", caster = "player", filter = "BUFF"},
			-- Swim Speed Potion
			{spellID = 7840, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Restorative Potion
			{spellID = 11359, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Miscellaneous
			-- Oil of Immolation
			{spellID = 11350, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Professions
			-- Goblin Rocket Boots
			{spellID = 8892, unitID = "player", caster = "player", filter = "BUFF"},
			-- Gnomish Rocket Boots
			{spellID = 13141, unitID = "player", caster = "player", filter = "BUFF"},
			-- Parachute
			{spellID = 12438, unitID = "player", caster = "player", filter = "BUFF", absID = true},

			-- Racial
			-- Berserking (Mana)
			{spellID = 20554, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Berserking (Rage)
			{spellID = 26296, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Berserking (Energy)
			{spellID = 26297, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Berserking (buff)
			{spellID = 26635, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Blood Fury
			{spellID = 23234, unitID = "player", caster = "player", filter = "BUFF", absID = true},
			-- Perception (Human)
			{spellID = 20600, unitID = "player", caster = "player", filter = "BUFF"},
			-- Shadowmeld (Night Elf)
			{spellID = 20580, unitID = "player", caster = "player", filter = "BUFF"},
			-- Stoneform (Dwarf)
			{spellID = 20594, unitID = "player", caster = "player", filter = "BUFF"},
			-- Will of the Forsaken (Forsaken)
			{spellID = 7744, unitID = "player", caster = "player", filter = "BUFF"},

			-- Zone Buffs
			-- Speed (Battlegrounds)
			{spellID = 23451, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Alliance Battle Standard
			{spellID = 23034, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Horde Battle Standard
			{spellID = 23035, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Stormpike Battle Standard
			{spellID = 23539, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Frostwolf Battle Standard
			{spellID = 23538, unitID = "player", caster = "all", filter = "BUFF", absID = true},

			-- Damage Reduction
			-- Barkskin [Season of Discovery]
			{spellID = 22812, unitID = "player", caster = "all", filter = "BUFF"},
			-- Blessing of Protection
			{spellID = 1022, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 5599, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 10278, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Blessing of Sacrifice
			{spellID = 6940, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 20729, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Divine Sacrifice [Season of Discovery]
			{spellID = 407804, unitID = "player", caster = "all", filter = "BUFF"},
			-- Lay on Hands (Armor Bonus)
			{spellID = 20233, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 20236, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Pain Suppression [Season of Discovery]
			{spellID = 402004, unitID = "player", caster = "all", filter = "BUFF"},
			-- Power Word: Barrier [Season of Discovery]
			{spellID = 425205, unitID = "player", caster = "all", filter = "BUFF"},
			-- Shamanistic Rage [Season of Discovery]
			{spellID = 433255, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Rallying Cry [Season of Discovery]
			{spellID = 426490, unitID = "player", caster = "all", filter = "BUFF"},

			-- Other
			-- Innervate
			{spellID = 29166, unitID = "player", caster = "all", filter = "BUFF"},
			-- Mana Tide
			{spellID = 16191, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 17355, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			{spellID = 17360, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Beacon of Light [Season of Discovery]
			{spellID = 407613, unitID = "player", caster = "all", filter = "BUFF"},
			-- Sacred Shield [Season of Discovery]
			{spellID = 412019, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Blessing of Freedom
			{spellID = 1044, unitID = "player", caster = "all", filter = "BUFF"},
			-- Fear Ward
			{spellID = 6346, unitID = "player", caster = "all", filter = "BUFF"},
			-- Grounding Totem Effect
			{spellID = 8178, unitID = "player", caster = "all", filter = "BUFF"},
			-- Divine Intervention
			{spellID = 19752, unitID = "player", caster = "all", filter = "BUFF"},
			-- Slow Fall
			{spellID = 130, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Levitate
			{spellID = 1706, unitID = "player", caster = "all", filter = "BUFF", absID = true},
			-- Power Infusion
			{spellID = 10060, unitID = "player", caster = "all", filter = "BUFF"},
			-- Earth Shield [Season of Discovery]
			{spellID = 974, unitID = "player", caster = "all", filter = "BUFF"},
			-- Spirit of the Alpha [Season of Discovery]
			{spellID = 408696, unitID = "player", caster = "all", filter = "BUFF"},
			-- Soulstone Resurrection
			-- {spellID = 20707, unitID = "player", caster = "all", filter = "BUFF"},
			-- Intervene [Season of Discovery]
			{spellID = 403338, unitID = "player", caster = "all", filter = "BUFF"},

			-- Trinket Effects
			-- Persistent Shield (Absorb, Use) [Scarab Brooch]
			{spellID = 26470, unitID = "player", caster = "all", filter = "BUFF", absID = true},

			-- Raids: Classic
			-- TODO: Populate this

			-- Season of Discovery
			-- Riptide Bubbles [Baron Aquanis]
			{spellID = 405688, unitID = "player", caster = "all", filter = "BUFF"},
		},
		{
			Name = "PVE/PVP_DEBUFF",
			Direction = "UP",
			Mode = "ICON",
			Interval = C.filger.pvp_space,
			Alpha = 1,
			IconSize = C.filger.pvp_size,
			Position = {"TOP", PVE_PVP_DEBUFF_Anchor},

			-- Crowd Controls
			-- Druid
			-- Bash r1
			{spellID = 5211, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Bash r2
			{spellID = 6798, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Bash r3
			{spellID = 8983, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Celestial Focus (Starfire Stun)
			{spellID = 16922, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Hibernate
			{spellID = 2637, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Pounce r1
			{spellID = 9005, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Pounce r2
			{spellID = 9823, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Pounce r3
			{spellID = 9827, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Hunter
			-- Charge (Boar)
			{spellID = 25999, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Chimera Shot - Scorpid [Season of Discovery]
			{spellID = 409495, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Freezing Trap Effect
			{spellID = 3355, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Improved Concussive Shot
			{spellID = 19410, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Intimidation
			{spellID = 24394, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Scatter Shot
			{spellID = 19503, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Mage
			-- Impact
			{spellID = 12355, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Polymorph r1
			{spellID = 118, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph r2
			{spellID = 12824, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph r3
			{spellID = 12825, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph r4
			{spellID = 12826, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph: Pig
			{spellID = 28272, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Polymorph: Turtle
			{spellID = 28271, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Paladin
			-- Hammer of Justice r1
			{spellID = 853, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Hammer of Justice r2
			{spellID = 5588, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Hammer of Justice r3
			{spellID = 5589, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Hammer of Justice r4
			{spellID = 10308, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Repentance
			{spellID = 20066, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Seal of Justice (Stun)
			{spellID = 20170, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Turn Undead r1
			{spellID = 2878, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Turn Undead r2
			{spellID = 5627, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Turn Undead r3
			{spellID = 10326, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Priest
			-- Blackout
			{spellID = 15269, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Mind Control r1
			{spellID = 605, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind Control r2
			{spellID = 10911, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind Control r3
			{spellID = 10912, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Psychic Scream r1
			{spellID = 8122, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Psychic Scream r2
			{spellID = 8124, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Psychic Scream r3
			{spellID = 10888, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Psychic Scream r4
			{spellID = 10890, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Shackle Undead
			{spellID = 9484, unitID = "player", caster = "all", filter = "DEBUFF"},

			-- Rogue
			-- Between the Eyes [Season of Discovery]
			{spellID = 400009, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Blind
			{spellID = 2094, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Cheap Shot
			{spellID = 1833, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Gouge r1
			{spellID = 1776, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Gouge r2
			{spellID = 1777, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Gouge r3
			{spellID = 8629, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Gouge r4
			{spellID = 11285, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Gouge r5
			{spellID = 11286, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Kidney Shot r1
			{spellID = 408, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Kidney Shot r2
			{spellID = 8643, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Riposte
			{spellID = 14251, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Sap
			{spellID = 6770, unitID = "player", caster = "all", filter = "DEBUFF"},

			-- Shaman

			-- Warlock
			-- Banish r1
			{spellID = 710, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Banish r2
			{spellID = 18647, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Death Coil r1
			{spellID = 6789, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Death Coil r2
			{spellID = 17925, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Death Coil r3
			{spellID = 17926, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Fear r1
			{spellID = 5782, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Fear r2
			{spellID = 6213, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Fear r3
			{spellID = 6215, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Howl of Terror
			{spellID = 5484, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Pyroclasm
			{spellID = 18093, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Seduction (Succubus)
			{spellID = 6358, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Warrior
			-- Charge Stun
			{spellID = 7922, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Concussion Blow
			{spellID = 12809, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Disarm
			{spellID = 676, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Intercept Stun r1
			{spellID = 20253, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Intercept Stun r2
			{spellID = 20614, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Intercept Stun r3
			{spellID = 20615, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Intimidating Shout (Cower)
			{spellID = 20511, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Intimidating Shout (Fear)
			{spellID = 5246, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Revenge Stun
			{spellID = 12798, unitID = "player", caster = "all", filter = "DEBUFF"},

			-- Mace Specialization
			-- Mace Stun Effect
			{spellID = 5530, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Racial
			-- War Stomp
			{spellID = 20549, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Silences
			-- Counterspell - Silenced
			{spellID = 18469, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Silence
			{spellID = 15487, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Kick - Silenced
			{spellID = 18425, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Spell Lock (Felhunter)
			{spellID = 24259, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Shield Bash - Silenced
			{spellID = 18498, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Unstable Affliction (Silence) [Season of Discovery]
			{spellID = 427719, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Roots
			-- Entangling Roots r1
			{spellID = 339, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r2
			{spellID = 1062, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r3
			{spellID = 5195, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r4
			{spellID = 5196, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r5
			{spellID = 9852, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r6
			{spellID = 9853, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r1 (Nature's Grasp)
			{spellID = 19975, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r2 (Nature's Grasp)
			{spellID = 19974, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r3 (Nature's Grasp)
			{spellID = 19973, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r4 (Nature's Grasp)
			{spellID = 19972, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r5 (Nature's Grasp)
			{spellID = 19971, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Entangling Roots r6 (Nature's Grasp)
			{spellID = 19970, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Feral Charge Effect
			{spellID = 19675, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Counterattack
			{spellID = 19306, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Entrapment
			{spellID = 19185, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Improved Wing Clip
			{spellID = 19229, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Nova r1
			{spellID = 122, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Nova r2
			{spellID = 865, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Nova r3
			{spellID = 6131, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Nova r4
			{spellID = 10230, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbite
			{spellID = 12494, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Improved Hamstring
			{spellID = 23694, unitID = "player", caster = "all", filter = "DEBUFF"},

			-- Slows
			-- Concussive Shot
			{spellID = 5116, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Frost Trap Aura
			{spellID = 13810, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Wing Clip r1
			{spellID = 2974, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Wing Clip r2
			{spellID = 14267, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Wing Clip r3
			{spellID = 14268, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Blast Wave r1
			{spellID = 11113, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Blast Wave r2
			{spellID = 13018, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Blast Wave r3
			{spellID = 13019, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Blast Wave r4
			{spellID = 13020, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Blast Wave r5
			{spellID = 13021, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			--[[
			-- Chilled r1 (Blizzard)
			{spellID = 12484, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Chilled r2 (Blizzard)
			{spellID = 12485, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Chilled r3 (Blizzard)
			{spellID = 12486, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			--]]
			-- Chilled (Frost Armor)
			-- {spellID = 6136, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Chilled (Ice Armor)
			-- {spellID = 7321, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Cone of Cold r1
			{spellID = 120, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Cone of Cold r2
			{spellID = 8492, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Cone of Cold r3
			{spellID = 10159, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Cone of Cold r4
			{spellID = 10160, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Cone of Cold r5
			{spellID = 10161, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r1
			{spellID = 116, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r2
			{spellID = 205, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r3
			{spellID = 837, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r4
			{spellID = 7322, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r5
			{spellID = 8406, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r6
			{spellID = 8407, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r7
			{spellID = 8408, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r8
			{spellID = 10179, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r9
			{spellID = 10180, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r10
			{spellID = 10181, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbolt r11
			{spellID = 25304, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostfire Bolt [Season of Discovery]
			{spellID = 401502, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Spellfrost Bolt [Season of Discovery]
			{spellID = 412532, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Avenger's Shield [Season of Discovery]
			{spellID = 407669, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Mind Flay r1
			{spellID = 15407, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind Flay r2
			{spellID = 17311, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind Flay r3
			{spellID = 17312, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind Flay r4
			{spellID = 17313, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind Flay r5
			{spellID = 17314, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Mind Flay r6
			{spellID = 18807, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Crippling Poison r1
			{spellID = 3409, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Crippling Poison r2
			{spellID = 11201, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Earthbind
			{spellID = 3600, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Frost Shock r1
			{spellID = 8056, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Shock r2
			{spellID = 8058, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Shock r3
			{spellID = 10472, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frost Shock r4
			{spellID = 10473, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Frostbrand Attack
			{spellID = 8034, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Aftermath
			{spellID = 18118, unitID = "player", caster = "all", filter = "DEBUFF"},
			-- Cripple (Doomguard)
			{spellID = 20812, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Curse of Exhaustion
			{spellID = 18223, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Hamstring r1
			{spellID = 1715, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Hamstring r2
			{spellID = 7372, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Hamstring r3
			{spellID = 7373, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},
			-- Piercing Howl
			{spellID = 12323, unitID = "player", caster = "all", filter = "DEBUFF", absID = true},

			-- Raids: Classic

		},
		--[[
		{
			Name = "T_BUFF",
			Direction = "UP",
			Mode = "ICON",
			Interval = C.filger.pvp_space,
			Alpha = 1,
			IconSize = C.filger.pvp_size,
			Position = {"TOP", T_BUFF_Anchor},

			-- Druid
			-- Barkskin
			{spellID = 22812, unitID = "target", caster = "all", filter = "BUFF"},
			-- Barkskin
			{spellID = 22812, unitID = "target", caster = "all", filter = "BUFF"},
			-- Ironbark
			{spellID = 102342, unitID = "target", caster = "all", filter = "BUFF"},
			-- Nature's Grasp
			{spellID = 170856, unitID = "target", caster = "all", filter = "BUFF"},
			-- Stampeding Roar
			{spellID = 77764, unitID = "target", caster = "all", filter = "BUFF"},
			-- Incarnation: Tree of Life
			{spellID = 117679, unitID = "target", caster = "all", filter = "BUFF"},
			-- Berserk
			{spellID = 106951, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Cyclone
			{spellID = 33786, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Mighty Bash
			{spellID = 5211, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Rake
			{spellID = 163505, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Maim
			{spellID = 22570, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Incapacitating Roar
			{spellID = 99, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Solar Beam
			{spellID = 78675, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Entangling Roots
			{spellID = 339, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Hunter
			-- Aspect of the Turtle
			{spellID = 186265, unitID = "target", caster = "all", filter = "BUFF"},
			-- Feign Death
			{spellID = 5384, unitID = "target", caster = "all", filter = "BUFF"},
			-- Posthaste
			{spellID = 118922, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Freezing Trap
			{spellID = 3355, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Wyvern Sting
			{spellID = 19386, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Binding Shot
			{spellID = 117526, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Intimidation
			{spellID = 24394, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Mage
			-- Ice Block
			{spellID = 45438, unitID = "target", caster = "all", filter = "BUFF"},
			-- Invisibility
			{spellID = 66, unitID = "target", caster = "all", filter = "BUFF"},
			-- Greater Invisibility
			{spellID = 113862, unitID = "target", caster = "all", filter = "BUFF"},
			-- Temporal Shield
			{spellID = 198111, unitID = "target", caster = "all", filter = "BUFF"},
			-- Evanesce
			{spellID = 157913, unitID = "target", caster = "all", filter = "BUFF"},
			-- Evocation
			{spellID = 12051, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Cauterize
			{spellID = 87023, unitID = "target", caster = "target", filter = "DEBUFF"},
			-- Polymorph
			{spellID = 118, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Ring of Frost
			{spellID = 82691, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Dragon's Breath
			{spellID = 31661, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Paladin
			-- Divine Shield
			{spellID = 642, unitID = "target", caster = "all", filter = "BUFF"},
			-- Guardian of Ancient Kings
			{spellID = 86659, unitID = "target", caster = "all", filter = "BUFF"},
			-- Blessing of Protection
			{spellID = 1022, unitID = "target", caster = "all", filter = "BUFF"},
			-- Divine Protection
			{spellID = 498, unitID = "target", caster = "all", filter = "BUFF"},
			-- Ardent Defender
			{spellID = 31850, unitID = "target", caster = "all", filter = "BUFF"},
			-- Aura Mastery
			{spellID = 31821, unitID = "target", caster = "all", filter = "BUFF"},
			-- Blessing of Spellwarding
			{spellID = 204018, unitID = "target", caster = "all", filter = "BUFF"},
			-- Blessing of Sacrifice
			{spellID = 6940, unitID = "target", caster = "all", filter = "BUFF"},
			-- Blessing of Freedom
			{spellID = 1044, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Repentance
			{spellID = 20066, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Hammer of Justice
			{spellID = 853, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Blinding Light
			{spellID = 105421, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Avenger's Shield
			{spellID = 31935, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Priest
			-- Dispersion
			{spellID = 47585, unitID = "target", caster = "all", filter = "BUFF"},
			-- Pain Suppression
			{spellID = 33206, unitID = "target", caster = "all", filter = "BUFF"},
			-- Guardian Spirit
			{spellID = 47788, unitID = "target", caster = "all", filter = "BUFF"},
			-- Spectral Guise
			{spellID = 119030, unitID = "target", caster = "all", filter = "BUFF"},
			-- Phantasm
			{spellID = 114239, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Dominate Mind
			{spellID = 605, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Psychic Horror
			{spellID = 64044, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Psychic Scream
			{spellID = 8122, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Silence
			{spellID = 15487, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Rogue
			-- Cloak of Shadows
			{spellID = 31224, unitID = "target", caster = "all", filter = "BUFF"},
			-- Cheating Death
			{spellID = 45182, unitID = "target", caster = "all", filter = "BUFF"},
			-- Evasion
			{spellID = 5277, unitID = "target", caster = "all", filter = "BUFF"},
			-- Combat Insight
			{spellID = 74002, unitID = "target", caster = "all", filter = "BUFF"},
			-- Shadow Dance
			{spellID = 185313, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Sap
			{spellID = 6770, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Blind
			{spellID = 2094, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Cheap Shot
			{spellID = 1833, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Kidney Shot
			{spellID = 408, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Between the Eyes
			{spellID = 199804, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Garrote
			{spellID = 1330, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Smoke Bomb
			{spellID = 76577, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Shaman
			-- Grounding Totem Effect
			{spellID = 8178, unitID = "target", caster = "all", filter = "BUFF"},
			-- Spiritwalker's Grace
			{spellID = 79206, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Hex
			{spellID = 51514, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Static Charge
			{spellID = 118905, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Pulverize (Earth Elemental)
			{spellID = 118345, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Warlock
			-- Soulstone
			{spellID = 20707, unitID = "target", caster = "all", filter = "BUFF"},
			-- Unending Resolve
			{spellID = 104773, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Banish
			{spellID = 710, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Axe Toss (Felguard)
			{spellID = 89766, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Fear
			{spellID = 118699, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Seduction (Succubus)
			{spellID = 6358, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Mesmerize (Shivarra)
			{spellID = 115268, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Howl of Terror
			{spellID = 5484, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Mortal Coil
			{spellID = 6789, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Shadowfury
			{spellID = 30283, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Meteor Strike (Abyssal)
			{spellID = 171156, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Debilitate (Terrorguard)
			{spellID = 170996, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Unstable Affliction
			{spellID = 31117, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},

			-- Warrior
			-- Bladestorm
			{spellID = 46924, unitID = "target", caster = "all", filter = "BUFF"},
			-- Spell Reflection
			{spellID = 23920, unitID = "target", caster = "all", filter = "BUFF"},
			-- Mass Spell Reflection
			{spellID = 114028, unitID = "target", caster = "all", filter = "BUFF"},
			-- Shield Wall
			{spellID = 871, unitID = "target", caster = "all", filter = "BUFF"},
			-- Die by the Sword
			{spellID = 118038, unitID = "target", caster = "all", filter = "BUFF"},
			-- Last Stand
			{spellID = 12975, unitID = "target", caster = "all", filter = "BUFF"},
			-- Berserker Rage
			{spellID = 18499, unitID = "target", caster = "all", filter = "BUFF"},
			-- Debuffs
			-- Intimidating Shout
			{spellID = 5246, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Storm Bolt
			{spellID = 132169, unitID = "target", caster = "all", filter = "DEBUFF", absID = true},
			-- Shockwave
			{spellID = 132168, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Racial
			-- Arcane Torrent
			{spellID = 28730, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Quaking Palm
			{spellID = 107079, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- War Stomp
			{spellID = 20549, unitID = "target", caster = "all", filter = "DEBUFF"},

			-- Professions
			-- Shieldtronic Shield
			{spellID = 173260, unitID = "target", caster = "all", filter = "BUFF"},

			-- Player vs. Player
			-- Ashran
			-- Ancient Artifact
			{spellID = 168506, unitID = "target", caster = "all", filter = "BUFF"},
			-- Boulder Shield
			{spellID = 169373, unitID = "target", caster = "all", filter = "BUFF"},
			-- Scroll of Protection
			{spellID = 171249, unitID = "target", caster = "all", filter = "BUFF"},
			-- Star Root Tuber
			{spellID = 161495, unitID = "target", caster = "all", filter = "BUFF"},
			-- Battlegrounds
			-- Netherstorm Flag
			{spellID = 34976, unitID = "target", caster = "all", filter = "BUFF"},
			-- Orb of Power
			{spellID = 121175, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Warsong Flag
			{spellID = 23333, unitID = "target", caster = "all", filter = "BUFF"},
			{spellID = 23335, unitID = "target", caster = "all", filter = "BUFF"},
			-- Seaforium Bombs
			{spellID = 66271, unitID = "target", caster = "all", filter = "DEBUFF"},
			-- Drinking in Arena
			-- Ba'ruun's Bountiful Bloom
			{spellID = 167268, unitID = "target", caster = "all", filter = "BUFF"},
			-- Drinking
			{spellID = 80167, unitID = "target", caster = "all", filter = "BUFF"},
			-- Mage Food
			{spellID = 167152, unitID = "target", caster = "all", filter = "BUFF"},
		},
		--]]
	},
}

-- Common colldowns for all classes
T.CustomFilgerSpell = T.CustomFilgerSpell or {}
T.FilgerIgnoreSpell = T.FilgerIgnoreSpell or {}
do
	-- Racial
	local _, race = UnitRace("player")
	if race == "Human" then
		-- Will to Survive
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 59752, filter = "CD"}})
	elseif race == "Orc" then
		-- Blood Fury
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 20572, filter = "CD"}})
	elseif race == "Dwarf" then
		-- Stoneform
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 20594, filter = "CD"}})
	elseif race == "NightElf" then
		-- Shadowmeld
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 58984, filter = "CD"}})
	elseif race == "Scourge" then
		-- Will of the Forsaken
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 7744, filter = "CD"}})
		-- Cannibalize
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 20577, filter = "CD"}})
	elseif race == "Tauren" then
		-- War Stomp
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 20549, filter = "CD"}})
	elseif race == "Gnome" then
		-- Escape Artist
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 20589, filter = "CD"}})
	elseif race == "Troll" then
		-- Berserking
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 26297, filter = "CD", absID = true}})
	elseif race == "Goblin" then
		-- Rocket Jump
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 69070, filter = "CD"}})
	elseif race == "BloodElf" then
		-- Arcane Torrent
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 69179, filter = "CD"}})
	elseif race == "Draenei" then
		-- Gift of the Naaru
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 28880, filter = "CD"}})
	elseif race == "Worgen" then
		-- Darkflight
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 68992, filter = "CD"}})
	elseif race == "Pandaren" then
		-- Quaking Palm
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 107079, filter = "CD"}})
	elseif race == "DarkIronDwarf" then
		-- Fireblood
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 265221, filter = "CD"}})
	elseif race == "KulTiran" then
		-- Haymaker
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 287712, filter = "CD"}})
	elseif race == "HighmountainTauren" then
		-- Bull Rush
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 255654, filter = "CD"}})
	elseif race == "Vulpera" then
		-- Bag of Tricks
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 312411, filter = "CD"}})
	elseif race == "LightforgedDraenei" then
		-- Light's Judgment
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 255647, filter = "CD"}})
	elseif race == "ZandalariTroll" then
		-- Regeneratin'
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 291944, filter = "CD"}})
	elseif race == "MagharOrc" then
		-- Ancestral Call
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 274738, filter = "CD"}})
	elseif race == "Dracthyr" then
		-- Tail Swipe
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 368970, filter = "CD"}})
		-- Wing Buffet
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 357214, filter = "CD"}})
	elseif race == "EarthenDwarf" then
		-- Azerite Surge
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = 436344, filter = "CD"}})
	end

	-- Items
	-- Back
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 15, filter = "CD"}})
	-- Belt
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 6, filter = "CD"}})
	-- Gloves
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 10, filter = "CD"}})
	-- Neck
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 2, filter = "CD"}})
	-- Rings
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 11, filter = "CD"}})
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 12, filter = "CD"}})
	-- Trinkets
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 13, filter = "CD"}})
	tinsert(T.CustomFilgerSpell, {"COOLDOWN", {slotID = 14, filter = "CD"}})

	local isTank = {["DEATHKNIGHT"] = true, ["DEMONHUNTER"] = true, ["DRUID"] = true, ["MONK"] = true, ["PALADIN"] = true, ["WARRIOR"] = true}
	local isHealer = {["DRUID"] = true, ["EVOKER"] = true, ["MONK"] = true, ["PALADIN"] = true, ["PRIEST"] = true, ["SHAMAN"] = true}
	local strengthClass = {["DEATHKNIGHT"] = true, ["PALADIN"] = true, ["WARRIOR"] = true}
	local agilityClass = {["DEMONHUNTER"] = true, ["DRUID"] = true, ["HUNTER"] = true, ["MONK"] = true, ["ROGUE"] = true, ["SHAMAN"] = true}
	local intellectClass = {["DRUID"] = true, ["EVOKER"] = true, ["MAGE"] = true, ["MONK"] = true, ["PALADIN"] = true, ["PRIEST"] = true, ["SHAMAN"] = true, ["WARLOCK"] = true}

	-- Trinkets
	if strengthClass[T.class] then
		-- Mark of Khardros
		tinsert(T.CustomFilgerSpell, {"P_PROC_ICON", {spellID = 91374, unitID = "player", caster = "all", filter = "BUFF", absID = true}})
	end

	if agilityClass[T.class] then
		-- Empowering Crystal of Anub'ikkaj
		tinsert(T.CustomFilgerSpell, {"P_PROC_ICON", {spellID = 449275, unitID = "player", caster = "all", filter = "BUFF", absID = true}})
		-- Skardyn's Grace
		tinsert(T.CustomFilgerSpell, {"P_PROC_ICON", {spellID = 92099, unitID = "player", caster = "all", filter = "BUFF", absID = true}})
	end

	if agilityClass[T.class] or strengthClass[T.class] then
		-- for future
	end

	if intellectClass[T.class] then
		-- Empowering Crystal of Anub'ikkaj
		tinsert(T.CustomFilgerSpell, {"P_PROC_ICON", {spellID = 449275, unitID = "player", caster = "all", filter = "BUFF", absID = true}})
	end

	if isHealer[T.class] then
		-- for future
	end

	if isTank[T.class] then
		-- for future
	end

	-- Remove Serpent Sting if Serpentstalker's Trickery is pick up
	if C_SpellBook.IsSpellKnown(378888) then
		T.FilgerIgnoreSpell[GetSpellInfo(271788)] = true
	end
end

-- Build spell list for Aura container system

local SpellGroups = {}

T.Filger_P_BUFF = {}
T.Filger_P_PROC = {}
T.Filger_T_DEBUFF = {}
T.Filger_T_BAR = {}
T.Filger_S_P_BUFF = {}

if C["filger_spells"] and C["filger_spells"]["ALL"] then
	if not C["filger_spells"][T.class] then
		C["filger_spells"][T.class] = {}
	end

	for i = 1, #C["filger_spells"]["ALL"], 1 do
		local merge = false
		local spellListAll = C["filger_spells"]["ALL"][i]
		local spellListClass = nil
		for j = 1, #C["filger_spells"][T.class], 1 do
			spellListClass = C["filger_spells"][T.class][j]
			local mergeAll = spellListAll.Merge or false
			local mergeClass = spellListClass.Merge or false
			if spellListClass.Name == spellListAll.Name and (mergeAll or mergeClass) then
				merge = true
				break
			end
		end
		if not merge or not spellListClass then
			table.insert(C["filger_spells"][T.class], C["filger_spells"]["ALL"][i])
		else
			for j = 1, #spellListAll, 1 do
				table.insert(spellListClass, spellListAll[j])
			end
		end
	end
end

for _, spell in pairs(C.filger.buff_spells_list) do
	if spell[2] == T.class then
		tinsert(T.CustomFilgerSpell, {"P_BUFF_ICON", {spellID = spell[1], unitID = "player", caster = "player", filter = "BUFF", absID = true, custom = true}})
	end
end

for _, spell in pairs(C.filger.proc_spells_list) do
	if spell[2] == T.class then
		tinsert(T.CustomFilgerSpell, {"P_PROC_ICON", {spellID = spell[1], unitID = "player", caster = "player", filter = "BUFF", absID = true, custom = true}})
	end
end

for _, spell in pairs(C.filger.debuff_spells_list) do
	if spell[2] == T.class then
		tinsert(T.CustomFilgerSpell, {"T_DEBUFF_ICON", {spellID = spell[1], unitID = "target", caster = "player", filter = "DEBUFF", absID = true, custom = true}})
	end
end

for _, spell in pairs(C.filger.aura_bar_spells_list) do
	if spell[2] == T.class then
		tinsert(T.CustomFilgerSpell, {"T_DE/BUFF_BAR", {spellID = spell[1], unitID = "target", caster = "player", filter = "DEBUFF", absID = true, custom = true}})
	end
end

for _, spell in pairs(C.filger.aura_bar_player_spells_list) do
	if spell[2] == T.class then
		tinsert(T.CustomFilgerSpell, {"P_BUFF_BAR", {spellID = spell[1], unitID = "player", caster = "all", filter = "BUFF", absID = true, custom = true}})
	end
end

for _, spell in pairs(C.filger.cd_spells_list) do
	if spell[2] == T.class then
		tinsert(T.CustomFilgerSpell, {"COOLDOWN", {spellID = spell[1], filter = "CD", absID = true, custom = true}})
	end
end

for _, spell in pairs(C.filger.ignore_spells_list) do
	if spell[2] == T.class then
		T.FilgerIgnoreSpell[GetSpellInfo(spell[1])] = true
	end
end

if C["filger_spells"] and C["filger_spells"][T.class] then
	for class in pairs(C["filger_spells"]) do
		if class ~= T.class then
			C["filger_spells"][class] = nil
		end
	end

	local idx = {}
	for i = 1, #C["filger_spells"][T.class], 1 do
		local jdx = {}
		local data = C["filger_spells"][T.class][i]
		local group = {spells = {}}

		for _, import in pairs(T.CustomFilgerSpell) do
			if data.Name == import[1] then
				tinsert(data, import[2])
			end
		end

		for j = 1, #data, 1 do
			local name
			if data[j].spellID then
				name = GetSpellInfo(data[j].spellID)
			else
				local slotLink = GetInventoryItemLink("player", data[j].slotID)
				if slotLink then
					name = C_Item.GetItemInfo(slotLink)
				end
			end
			if name or data[j].slotID then
				if T.FilgerIgnoreSpell[name] and not data[j].custom then
					table.insert(jdx, j)
				else
					if data.Name == "P_BUFF_ICON" and data[j].spellID then T.Filger_P_BUFF[data[j].spellID] = true end
					if data.Name == "P_PROC_ICON" and data[j].spellID then T.Filger_P_PROC[data[j].spellID] = true end
					if data.Name == "T_DEBUFF_ICON" and data[j].spellID then T.Filger_T_DEBUFF[data[j].spellID] = true end
					if data.Name == "T_DE/BUFF_BAR" and data[j].spellID then T.Filger_T_BAR[data[j].spellID] = true end
					if data.Name == "SPECIAL_P_BUFF_ICON" and data[j].spellID then T.Filger_S_P_BUFF[data[j].spellID] = true end

					local info = data[j].spellID and C_Spell.GetSpellInfo(data[j].spellID)
					local id = data[j].absID and data[j].spellID or (info and info.name) or data[j].slotID
					data[j].sort = j
					group.spells[id] = data[j]
				end
			end
			if not name and not data[j].slotID then
				-- print("|cffff0000ShestakUI: Filger spell ID ["..(data[j].spellID or data[j].slotID or "UNKNOWN").."] no longer exists!|r")
				table.insert(jdx, j)
			end
		end

		for _, v in ipairs(jdx) do
			table.remove(data, v)
		end

		group.data = data
		table.insert(SpellGroups, i, group)

		if #data == 0 then
			-- print("|cffff0000ShestakUI: Filger section ["..data.Name.."] is empty! Report this to Shestak.|r")
			table.insert(idx, i)
		end
	end

	for _, v in ipairs(idx) do
		table.remove(C["filger_spells"][T.class], v)
	end
end