local Compat = ImprovedRaidFrames_Compat
if ( not Compat.active ) then return end
setfenv(1, Compat.env)

--[[
	Raid frame settings.

	Compact Raid Frames kept its settings in its own "raid profiles", edited on a Blizzard-style options panel.
	Improved Raid Frames keeps them in its own profiles instead: each Improved Raid Frames profile has one set of raid
	frame settings (ImprovedRaidFrames.db.profile.raidFrames), switched together with the rest of the profile and by
	dual spec. They are edited in Improved Raid Frames' options (Frames). The functions below keep the names Compact
	Raid Frames' code calls, so the raid frame code itself needs no changes.
]]

local settings      -- The active profile's raid frame settings (ImprovedRaidFrames.db.profile.raidFrames)
local profileNames = {}

-- Every setting the raid frames apply (see CUFProfileActionTable below)
local ALL_OPTIONS = {
	"shown", "locked",
	"keepGroupsTogether", "horizontalGroups", "sortBy",
	"displayPowerBar", "displayAggroHighlight", "useClassColors", "displayPets", "displayMainTankAndAssist",
	"mainTankAndAssistPosition",
	"displayBorder", "displayNonBossDebuffs", "displayOnlyDispellableDebuffs", "healthText",
	"frameWidth", "frameHeight",
}

--- Point the raid frame code at a profile's raid frame settings (called by Improved Raid Frames on load and when the
--- profile changes)
function CompactUnitFrameProfiles_SetSettings(raidFrameSettings)
	settings = raidFrameSettings
end

-------------------------------------------------------------------------
------------------ Raid profile functions (CRF names) -------------------
-------------------------------------------------------------------------

--- The raid profiles the manager panel's dropdown lists: Improved Raid Frames' profiles
function GetNumRaidProfiles()
	local db = ImprovedRaidFrames and ImprovedRaidFrames.db
	if ( not db ) then
		return 0
	end
	wipe(profileNames)
	local _, count = db:GetProfiles(profileNames)
	table.sort(profileNames)
	return count or #profileNames
end

function GetRaidProfileName(index)
	return profileNames[index]
end

function GetActiveRaidProfile()
	local db = ImprovedRaidFrames and ImprovedRaidFrames.db
	return db and db:GetCurrentProfile()
end

--- Switch to another Improved Raid Frames profile (from the manager panel's dropdown)
function CompactUnitFrameProfiles_ActivateRaidProfile(profile)
	local db = ImprovedRaidFrames and ImprovedRaidFrames.db
	if ( not db or not profile or profile == db:GetCurrentProfile() ) then
		return
	end
	if ( InCombatLockdown() ) then
		DEFAULT_CHAT_FRAME:AddMessage(COMPACT_UNIT_FRAME_ERRCOMBAT)
		return
	end
	db:SetProfile(profile) -- Improved Raid Frames applies the new profile's settings when the profile changes
end

-- The profile argument is kept for Compact Raid Frames' code; it is always the active profile
function SetRaidProfileOption(profile, optionName, value)
	if ( settings and optionName ) then
		settings[optionName] = value
	end
end

function GetRaidProfileOption(profile, optionName)
	if ( settings and optionName ) then
		return settings[optionName]
	end
end

function GetRaidProfileFlattenedOptions(profile)
	if ( not settings ) then
		return
	end
	local flattened = {}
	for _, option in ipairs(ALL_OPTIONS) do
		flattened[option] = settings[option] or false
	end
	return flattened
end

function SetRaidProfileSavedPosition(profile, isDynamic, topPoint, topOffset, bottomPoint, bottomOffset, leftPoint, leftOffset)
	if ( not settings ) then
		return
	end
	settings.isDynamic = isDynamic and true or false
	settings.topPoint = topPoint
	settings.topOffset = topOffset
	settings.bottomPoint = bottomPoint
	settings.bottomOffset = bottomOffset
	settings.leftPoint = leftPoint
	settings.leftOffset = leftOffset
end

function GetRaidProfileSavedPosition(profile)
	-- No settings yet, or no saved position: the frames follow the manager panel
	if ( not settings or not settings.topPoint ) then
		return true
	end
	return settings.isDynamic, settings.topPoint, settings.topOffset, settings.bottomPoint, settings.bottomOffset,
			settings.leftPoint, settings.leftOffset
end

-- Raid-style party frames are not part of Improved Raid Frames (DragonUI or the default UI shows the party).
-- Other addons (such as DragonUI's party frames) ask this to know whether raid-style party frames are on.
CUF_CVar = {}
function CUF_CVar:GetValue(cvar)
	return nil
end
function CUF_CVar:SetValue(cvar, value)
end
function CUF_CVar:GetCVarBool(cvar)
	return false
end

-------------------------------------------------------------------------
------------------------- Applying the settings -------------------------
-------------------------------------------------------------------------

local function GenerateRaidManagerSetting(optionName)
	return function(value)
		CompactRaidFrameManager_SetSetting(optionName, value)
	end
end

local function GenerateOptionSetter(optionName, optionTarget)
	return function(value)
		if ( optionTarget == "normal" or optionTarget == "all" ) then
			DefaultCompactUnitFrameOptions[optionName] = value
		end
		if ( optionTarget == "mini" or optionTarget == "all" ) then
			DefaultCompactMiniFrameOptions[optionName] = value
		end
	end
end

local function GenerateSetUpOptionSetter(optionName, optionTarget)
	return function(value)
		if ( optionTarget == "normal" or optionTarget == "all" ) then
			DefaultCompactUnitFrameSetupOptions[optionName] = value
		end
		if ( optionTarget == "mini" or optionTarget == "all" ) then
			DefaultCompactMiniFrameSetUpOptions[optionName] = value
		end
	end
end

CUFProfileActionTable = {
	--Settings
	keepGroupsTogether = GenerateRaidManagerSetting("KeepGroupsTogether"),
	sortBy = GenerateRaidManagerSetting("SortMode"),
	displayPets = GenerateRaidManagerSetting("DisplayPets"),
	displayMainTankAndAssist = GenerateRaidManagerSetting("DisplayMainTankAndAssist"),
	mainTankAndAssistPosition = function(value)
		if ( CompactRaidFrameContainer ) then
			CompactRaidFrameContainer_SetFlaggedPosition(CompactRaidFrameContainer, value)
		end
	end,
	displayPowerBar = GenerateSetUpOptionSetter("displayPowerBar", "normal"),
	displayAggroHighlight = GenerateOptionSetter("displayAggroHighlight", "all"),
	displayNonBossDebuffs = GenerateOptionSetter("displayNonBossDebuffs", "normal"),
	displayOnlyDispellableDebuffs = GenerateOptionSetter("displayOnlyDispellableDebuffs", "normal"),
	useClassColors = GenerateOptionSetter("useClassColors", "normal"),
	horizontalGroups = GenerateRaidManagerSetting("HorizontalGroups"),
	healthText = GenerateOptionSetter("healthText", "normal"),
	frameWidth = GenerateSetUpOptionSetter("width", "all"),
	frameHeight = function(value)
		DefaultCompactUnitFrameSetupOptions.height = value
		DefaultCompactMiniFrameSetUpOptions.height = value / 2
	end,
	displayBorder = function(value)
		RAID_BORDERS_SHOWN = value
		DefaultCompactUnitFrameSetupOptions.displayBorder = value
		DefaultCompactMiniFrameSetUpOptions.displayBorder = value
		CompactRaidFrameManager_SetSetting("ShowBorders", value)
	end,

	--State
	locked = GenerateRaidManagerSetting("Locked"),
	shown = GenerateRaidManagerSetting("IsShown"),
}

--- Apply the active profile's raid frame settings to all raid frames (out of combat only)
function CompactUnitFrameProfiles_ApplyCurrentSettings()
	local flattened = GetRaidProfileFlattenedOptions()
	if ( not flattened ) then
		return
	end
	for settingName, value in pairs(flattened) do
		local func = CUFProfileActionTable[settingName]
		if ( func ) then
			func(value)
		end
	end

	--Show the active profile's name on the manager panel's dropdown.
	IRF_UIDropDownMenu_SetText(CompactRaidFrameManager.displayFrame.profileSelector, GetActiveRaidProfile() or "")

	--Refresh all frames to make sure the changes stick.
	CompactRaidFrameContainer_ApplyToFrames(CompactRaidFrameContainer, "normal", DefaultCompactUnitFrameSetup)
	CompactRaidFrameContainer_ApplyToFrames(CompactRaidFrameContainer, "normal", CompactUnitFrame_UpdateAll)
	CompactRaidFrameContainer_ApplyToFrames(CompactRaidFrameContainer, "mini", DefaultCompactMiniFrameSetup)
	CompactRaidFrameContainer_ApplyToFrames(CompactRaidFrameContainer, "mini", CompactUnitFrame_UpdateAll)

	--Update the borders on the group frames.
	CompactRaidFrameContainer_ApplyToFrames(CompactRaidFrameContainer, "group", CompactRaidGroup_UpdateBorder)

	--Update the position of the container.
	CompactRaidFrameManager_ResizeFrame_LoadPosition(CompactRaidFrameManager)

	--Update the container in case sizes and such changed.
	CompactRaidFrameContainer_TryUpdate(CompactRaidFrameContainer)
end
