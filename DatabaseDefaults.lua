-- Improved Raid Frames is a World of Warcraft® user interface addon, based on Enhanced Raid Frames.
-- Copyright (c) 2017-2023 Britt W. Yazel
-- This code is licensed under the MIT license (see LICENSE for details)

-- Stay inactive while the original Compact Raid Frames is enabled (see Compat\Compat.lua)
if not ImprovedRaidFrames_Compat.active then return end

-- Create a local handle to our addon table
---@type ImprovedRaidFrames
local ImprovedRaidFrames = _G.ImprovedRaidFrames

-- Latest Database Version (<major>.<minor>)
ImprovedRaidFrames.DATABASE_VERSION = 2.2

-------------------------------------------------------------------------
-------------------------------------------------------------------------

--- Create a table containing our default database values
function ImprovedRaidFrames:CreateDefaults()
	local defaults = {}

	defaults.profile = {
		--------------------------------
		------- General Settings -------
		--------------------------------
		-- Default Icon Visibility
		showBuffs = true,
		showDebuffs = true,
		showDispellableDebuffs = true,

		-- Visual Options
		powerBarOffset = true,
		frameScale = 1,
		backgroundAlpha = 1,
		indicatorFont = "Arial Narrow",
		mouseoverCastCompat = false,

		-- Out-of-Range Options
		customRangeCheck = false,
		customRange = 30,
		rangeAlpha = 0.55,

		--------------------------------
		---- Target Marker Settings ----
		--------------------------------
		-- General Options
		showTargetMarkers = true,
		markerPosition = 5,

		-- Visual Options
		markerSize = 20,
		markerAlpha = 1,

		-- Position Options
		markerVerticalOffset = 0,
		markerHorizontalOffset = 0,

		--------------------------------
		--- Heal Prediction Settings ---
		--------------------------------
		healPrediction = true, -- Incoming heals (LibHealComm-4.0)
		healPredictionHots = true, -- Include heal over time effects in incoming heals
		absorbs = true, -- Absorb shields (SpecializedAbsorbs-1.0)
		healAbsorbs = true, -- Heal absorb effects, e.g. Necrotic Strike
		botHeals = false, -- Playerbot heals sent by the mod-playerbot-heal-tracker server module

		--------------------------------
		------ Raid Frame Settings -----
		--------------------------------
		-- The settings of Compact Raid Frames' former raid profiles (see RaidFrames\Profiles.lua), with its defaults
		raidFrames = {
			-- State (set from the manager panel)
			shown = true,
			locked = true,
			isDynamic = true, -- Position follows the manager panel until the frames are moved

			-- Layout
			keepGroupsTogether = false,
			horizontalGroups = false,
			sortBy = "group",
			displayPets = false,
			displayMainTankAndAssist = true,
			mainTankAndAssistPosition = "left",

			-- Size
			frameWidth = 72,
			frameHeight = 36,

			-- Display
			useClassColors = false,
			displayPowerBar = false,
			displayBorder = true,
			displayAggroHighlight = true,
			healthText = "none",

			-- Debuffs
			displayNonBossDebuffs = true,
			displayOnlyDispellableDebuffs = false,
		},
	}

	defaults.global = {
		-- Whether we already offered to copy the settings from Enhanced Raid Frames
		erfImportOffered = false,
	}

	-----------------------------------
	---- Indicator Option Settings ----
	-----------------------------------
	for i = 1, 9 do
		defaults.profile["indicator-" .. i] = {
			-- Aura Strings
			auras = "",

			-- Visibility and Behavior
			mineOnly = false,
			meOnly = false,
			missingOnly = false,
			showTooltip = true,
			tooltipLocation = "ANCHOR_CURSOR",

			-- Icon and Color
			indicatorSize = 18,
			indicatorHorizontalOffset = 0,
			indicatorVerticalOffset = 0,
			showIcon = true,
			indicatorAlpha = 1,
			indicatorColor = { 0, 1, 0.59, 1 },
			colorIndicatorByDebuff = false,
			colorIndicatorByTime = false,
			colorIndicatorByTime_low = 2,
			colorIndicatorByTime_high = 5,

			-- Text and Color
			showCountdownText = false,
			showStackSize = true,
			stackSizeLocation = "BOTTOMRIGHT",
			textColor = { 1, 1, 1, 1 },
			colorTextByTime = false,
			colorTextByTime_low = 2,
			colorTextByTime_high = 5,
			colorTextByDebuff = false,
			textSize = 14,
			textAlpha = 1,

			-- Animations and Effects
			showCountdownSwipe = true,
			indicatorGlow = false,
			glowRemainingSecs = 3,
		}
	end

	return defaults
end