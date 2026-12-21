-- Improved Raid Frames is a World of Warcraft® user interface addon.
-- This file is part of Improved Raid Frames and is licensed under the MIT license (see LICENSE for details)

-- The raid frame settings (the options of Compact Raid Frames' former Raid Profiles screen). They are stored in the
-- active profile (db.profile.raidFrames) and applied through RaidFrames\Profiles.lua. The option names reuse Compact
-- Raid Frames' own localized strings.

-- Stay inactive while the original Compact Raid Frames is enabled (see Compat\Compat.lua)
if not ImprovedRaidFrames_Compat.active then return end

-- Create a local handle to our addon table
---@type ImprovedRaidFrames
local ImprovedRaidFrames = _G.ImprovedRaidFrames

-- Import libraries
local L = LibStub("AceLocale-3.0"):GetLocale("ImprovedRaidFrames")

-- Constants
local THIRD_WIDTH = 1.25

-------------------------------------------------------------------------
-------------------------------------------------------------------------

--- Read a raid frame setting from the active profile
local function Get(info)
	return ImprovedRaidFrames.db.profile.raidFrames[info[#info]]
end

--- Change a raid frame setting and apply it (the raid frames can only change out of combat)
local function Set(info, value)
	ImprovedRaidFrames.db.profile.raidFrames[info[#info]] = value
	ImprovedRaidFrames:ApplyRaidFrameSettings()
end

--- Settings can't change the raid frames in combat
local function InCombat()
	return InCombatLockdown()
end

--- Populate our "Frames" options table for our Blizzard interface options
function ImprovedRaidFrames:CreateFramesOptions()
	local framesOptions = {
		type = "group",
		childGroups = "tree",
		name = L["Frames"],
		get = Get,
		set = Set,
		disabled = InCombat,
		args = {
			instructions = {
				type = "description",
				name = L["framesOptions_desc"],
				fontSize = "medium",
				order = 1,
			},
			-------------------------------------------------
			layoutHeader = {
				type = "header",
				name = L["Layout"],
				order = 10,
			},
			keepGroupsTogether = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_KEEPGROUPSTOGETHER,
				desc = L["keepGroupsTogether_desc"],
				width = THIRD_WIDTH,
				order = 11,
			},
			horizontalGroups = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_HORIZONTALGROUPS,
				desc = L["horizontalGroups_desc"],
				hidden = function() return not ImprovedRaidFrames.db.profile.raidFrames.keepGroupsTogether end,
				width = THIRD_WIDTH,
				order = 12,
			},
			sortBy = {
				type = "select",
				name = COMPACT_UNIT_FRAME_PROFILE_SORTBY,
				desc = L["sortBy_desc"],
				values = {
					group = COMPACT_UNIT_FRAME_PROFILE_SORTBY_GROUP,
					role = COMPACT_UNIT_FRAME_PROFILE_SORTBY_ROLE,
					alphabetical = COMPACT_UNIT_FRAME_PROFILE_SORTBY_ALPHABETICAL,
				},
				sorting = { "group", "role", "alphabetical" },
				hidden = function() return ImprovedRaidFrames.db.profile.raidFrames.keepGroupsTogether end,
				width = THIRD_WIDTH,
				order = 13,
			},
			displayPets = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_DISPLAYPETS,
				desc = L["displayPets_desc"],
				width = THIRD_WIDTH,
				order = 14,
			},
			displayMainTankAndAssist = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_DISPLAYMAINTANKANDASSIST,
				desc = L["displayMainTankAndAssist_desc"],
				width = THIRD_WIDTH * 1.5,
				order = 15,
			},
			mainTankAndAssistPosition = {
				type = "select",
				name = L["Main Tank and Assist position"],
				desc = L["mainTankAndAssistPosition_desc"],
				values = {
					left = L["Left of the raid frames"],
					above = L["Above the raid frames"],
				},
				sorting = { "left", "above" },
				hidden = function() return not ImprovedRaidFrames.db.profile.raidFrames.displayMainTankAndAssist end,
				width = THIRD_WIDTH,
				order = 16,
			},
			-------------------------------------------------
			sizeHeader = {
				type = "header",
				name = L["Size"],
				order = 20,
			},
			frameWidth = {
				type = "range",
				name = COMPACT_UNIT_FRAME_PROFILE_FRAMEWIDTH,
				min = 72,
				max = 186,
				step = 2,
				width = THIRD_WIDTH,
				order = 21,
			},
			frameHeight = {
				type = "range",
				name = COMPACT_UNIT_FRAME_PROFILE_FRAMEHEIGHT,
				min = 36,
				max = 96,
				step = 2,
				width = THIRD_WIDTH,
				order = 22,
			},
			-------------------------------------------------
			displayHeader = {
				type = "header",
				name = L["Display"],
				order = 30,
			},
			useClassColors = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_USECLASSCOLORS,
				desc = L["useClassColors_desc"],
				width = THIRD_WIDTH,
				order = 31,
			},
			displayPowerBar = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_DISPLAYPOWERBAR,
				desc = L["displayPowerBar_desc"],
				width = THIRD_WIDTH,
				order = 32,
			},
			displayBorder = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_DISPLAYBORDER,
				desc = L["displayBorder_desc"],
				width = THIRD_WIDTH,
				order = 33,
			},
			displayAggroHighlight = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_DISPLAYAGGROHIGHLIGHT,
				desc = L["displayAggroHighlight_desc"],
				width = THIRD_WIDTH,
				order = 34,
			},
			healthText = {
				type = "select",
				name = COMPACT_UNIT_FRAME_PROFILE_HEALTHTEXT,
				values = {
					none = COMPACT_UNIT_FRAME_PROFILE_HEALTHTEXT_NONE,
					health = COMPACT_UNIT_FRAME_PROFILE_HEALTHTEXT_HEALTH,
					losthealth = COMPACT_UNIT_FRAME_PROFILE_HEALTHTEXT_LOSTHEALTH,
					perc = COMPACT_UNIT_FRAME_PROFILE_HEALTHTEXT_PERC,
				},
				sorting = { "none", "health", "losthealth", "perc" },
				width = THIRD_WIDTH,
				order = 35,
			},
			-------------------------------------------------
			debuffHeader = {
				type = "header",
				name = L["Debuffs"],
				order = 40,
			},
			displayNonBossDebuffs = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_DISPLAYNONBOSSDEBUFFS,
				desc = L["displayNonBossDebuffs_desc"],
				width = THIRD_WIDTH,
				order = 41,
			},
			displayOnlyDispellableDebuffs = {
				type = "toggle",
				name = COMPACT_UNIT_FRAME_PROFILE_DISPLAYONLYDISPELLABLEDEBUFFS,
				desc = L["displayOnlyDispellableDebuffs_desc"],
				width = THIRD_WIDTH * 1.5,
				order = 42,
			},
		},
	}

	return framesOptions
end
