--[[
	Improved Raid Frames: copy a character's Compact Raid Frames settings into Improved Raid Frames.

	Compact Raid Frames keeps its settings per character (CompactRaidFrameDB in that character's CompactRaidFrame.lua).
	The game only loads that file while Compact Raid Frames is enabled, so the copy happens in the session where both
	addons are enabled (Improved Raid Frames is otherwise inactive then): on each character's first login, or with
	"/irf import". The copy goes straight into Improved Raid Frames' saved variables, into the profile the character
	uses, and is marked as done for the character so it never runs twice on its own.
]]

local Compat = ImprovedRaidFrames_Compat

-- On/off options: Compact Raid Frames stores an option that is off as nothing at all
local BOOLEAN_OPTIONS = {
	"shown", "locked", "keepGroupsTogether", "horizontalGroups", "displayPets", "displayMainTankAndAssist",
	"useClassColors", "displayPowerBar", "displayBorder", "displayAggroHighlight", "displayNonBossDebuffs",
	"displayOnlyDispellableDebuffs",
}
-- Options with a value: kept at Improved Raid Frames' default when Compact Raid Frames has none
local VALUE_OPTIONS = { "sortBy", "healthText", "frameWidth", "frameHeight" }
-- Where the frames were moved to (only used when they don't follow the manager panel)
local POSITION_FIELDS = { "topPoint", "topOffset", "bottomPoint", "bottomOffset", "leftPoint", "leftOffset" }

--- Copy this character's Compact Raid Frames settings into Improved Raid Frames.
---@param force boolean @Copy even if this character's settings were copied before
---@return string @"imported", "alreadyImported", "nothingToImport" or "sharedProfile" (not copied automatically)
---@return string|nil @The Compact Raid Frames profile copied
---@return string|nil @The Improved Raid Frames profile it was copied into
function Compat.ImportCompactRaidFrameSettings(force)
	-- Improved Raid Frames' saved variables, laid out the way AceDB-3.0 keeps them
	ImprovedRaidFramesDB = ImprovedRaidFramesDB or {}
	local sv = ImprovedRaidFramesDB
	local charKey = UnitName("player") .. " - " .. GetRealmName()
	sv.char = sv.char or {}
	sv.char[charKey] = sv.char[charKey] or {}
	local charData = sv.char[charKey]
	if charData.crfImported and not force then
		return "alreadyImported"
	end

	local crf = CompactRaidFrameDB
	if type(crf) ~= "table" or #crf == 0 then
		charData.crfImported = true -- Nothing to copy for this character, so don't ask again
		return "nothingToImport"
	end

	-- The raid profile Compact Raid Frames was using
	local source
	for i = 1, #crf do
		if crf[i].name == crf.ACTIVE_CUF_PROFILE then
			source = crf[i]
			break
		end
	end
	source = source or crf[1]

	-- The profile this character uses in Improved Raid Frames (AceDB-3.0 default: one per character, named after it).
	-- The automatic copy only ever writes into that own profile: a character that already uses another (shared)
	-- profile is left alone, so it can't overwrite settings other characters use. "/irf import" copies into
	-- whichever profile the character uses.
	sv.profileKeys = sv.profileKeys or {}
	local profileName = sv.profileKeys[charKey] or charKey
	if profileName ~= charKey and not force then
		charData.crfImported = true
		return "sharedProfile", nil, profileName
	end
	sv.profileKeys[charKey] = profileName
	sv.profiles = sv.profiles or {}
	sv.profiles[profileName] = sv.profiles[profileName] or {}

	local raidFrames = {}
	for _, option in ipairs(BOOLEAN_OPTIONS) do
		raidFrames[option] = source[option] and true or false
	end
	for _, option in ipairs(VALUE_OPTIONS) do
		if source[option] ~= nil then
			raidFrames[option] = source[option]
		end
	end
	raidFrames.isDynamic = source.isDynamic and true or false
	for _, field in ipairs(POSITION_FIELDS) do
		raidFrames[field] = source[field]
	end
	sv.profiles[profileName].raidFrames = raidFrames

	charData.crfImported = true
	return "imported", source.name, profileName
end

--- Whether this character's Compact Raid Frames settings were copied (or there was nothing to copy)
function Compat.WasCompactRaidFrameSettingsImported()
	local sv = ImprovedRaidFramesDB
	local charKey = UnitName("player") .. " - " .. GetRealmName()
	return sv and sv.char and sv.char[charKey] and sv.char[charKey].crfImported
end
