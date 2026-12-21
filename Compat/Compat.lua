--[[
	Improved Raid Frames: compatibility layer.

	Improved Raid Frames includes the raid frames of Compact Raid Frames (by Blizzard and Tsoukie) since 2.0.
	Those frames were written for !!!ClassicAPI, which emulates later WoW APIs on 3.3.5. This file provides the
	few functions and events they need instead, privately: nothing here changes other addons or the game's own
	functions, and !!!ClassicAPI can stay installed for other addons without clashing.

	The included raid frame files run with Compat.env as their environment: they find these functions first and
	everything else in _G, and the globals they define (the CompactUnitFrame_* functions and so on) still go to _G.
]]

local Compat = {}
ImprovedRaidFrames_Compat = Compat

-- When the original Compact Raid Frames is also enabled it loads first (OptionalDeps) and owns the raid frames, so
-- Improved Raid Frames stays inactive for that session and asks to disable it.
Compat.active = not IsAddOnLoaded("CompactRaidFrame")

-- Functions for the included raid frame code; anything not found here comes from _G
local API = setmetatable({}, { __index = _G })
Compat.API = API

-- Environment for the included raid frame files: reads look in API first, new globals go to _G
Compat.env = setmetatable({}, { __index = API, __newindex = _G })

local GetNumRaidMembers = GetNumRaidMembers
local GetNumPartyMembers = GetNumPartyMembers
local GetRaidRosterInfo = GetRaidRosterInfo
local UnitIsUnit = UnitIsUnit
local UnitExists = UnitExists
local UnitIsConnected = UnitIsConnected
local UnitIsPlayer = UnitIsPlayer
local UnitIsEnemy = UnitIsEnemy
local UnitClass = UnitClass
local UnitName = UnitName
local UnitInRange = UnitInRange
local IsItemInRange = IsItemInRange
local CheckInteractDistance = CheckInteractDistance
local floor = math.floor

-------------------------------------------------------------------------
------------------------------- Group -----------------------------------
-------------------------------------------------------------------------

function API.IsInRaid()
	return GetNumRaidMembers() > 0
end

function API.IsInGroup()
	return GetNumRaidMembers() > 0 or GetNumPartyMembers() > 0
end

function API.GetNumGroupMembers()
	local total = GetNumRaidMembers()
	if ( total > 0 ) then
		return total
	end
	total = GetNumPartyMembers()
	return (total > 0) and (total + 1) or 0
end

function API.GetNumSubgroupMembers()
	return GetNumPartyMembers()
end

function API.UnitIsGroupLeader(unit)
	local numRaid = GetNumRaidMembers()
	if ( unit == "player" ) then
		if ( numRaid > 0 ) then
			return IsRaidLeader() and true or false
		elseif ( GetNumPartyMembers() > 0 ) then
			return IsPartyLeader() and true or false
		end
		return false
	end

	if ( numRaid > 0 ) then
		for i = 1, numRaid do
			local _, rank = GetRaidRosterInfo(i)
			if ( rank == 2 and UnitIsUnit(unit, "raid"..i) ) then
				return true
			end
		end
	elseif ( GetNumPartyMembers() > 0 ) then
		return UnitIsPartyLeader(unit) and true or false
	end
	return false
end

function API.UnitIsGroupAssistant(unit)
	local numRaid = GetNumRaidMembers()
	for i = 1, numRaid do
		local _, rank = GetRaidRosterInfo(i)
		if ( rank == 1 and UnitIsUnit(unit, "raid"..i) ) then
			return true
		end
	end
	return false
end

-- "Everyone is assistant" does not exist on 3.3.5: promote or demote the raid one member at a time
local everyoneIsAssistant
local assistantFrame = CreateFrame("Frame")
assistantFrame:Hide()
assistantFrame:SetScript("OnUpdate", function(self, elapsed)
	self.elapsed = self.elapsed + elapsed
	if ( self.elapsed < 0.2 ) then
		return
	end
	self.elapsed = 0

	local index = self.index
	if ( index > GetNumRaidMembers() ) then
		self:Hide()
		return
	end
	self.index = index + 1

	local unit = "raid"..index
	if ( not UnitIsUnit(unit, "player") ) then
		local _, rank = GetRaidRosterInfo(index)
		if ( everyoneIsAssistant and rank == 0 ) then
			PromoteToAssistant(unit)
		elseif ( not everyoneIsAssistant and rank == 1 ) then
			DemoteAssistant(unit)
		end
	end
end)

function API.SetEveryoneIsAssistant(enable)
	if ( GetNumRaidMembers() <= 0 ) then
		return
	end
	everyoneIsAssistant = enable and true or nil
	assistantFrame.index = 1
	assistantFrame.elapsed = 0
	assistantFrame:Show()
end

function API.IsEveryoneAssistant()
	return everyoneIsAssistant
end

function API.CanBeRaidTarget(unit)
	if ( not unit or not UnitExists(unit) or not UnitIsConnected(unit) ) then
		return false
	end
	if ( UnitIsPlayer(unit) and UnitIsEnemy("player", unit) ) then
		return false
	end
	return true
end

-------------------------------------------------------------------------
-------------------------------- Units ----------------------------------
-------------------------------------------------------------------------

-- Not part of 3.3.5: answer the way the raid frames expect
function API.UnitInOtherParty() return false end
function API.UnitInPhase() return true end
function API.UnitShouldDisplayName() return true end

function API.UnitDistanceSquared(unit)
	if ( UnitIsConnected(unit) ) then
		local px, py = GetPlayerMapPosition("player")
		local ux, uy = GetPlayerMapPosition(unit)
		local dx, dy = ux - px, uy - py
		return (dx * dx + dy * dy) * 100000, true
	end
	return 0, false
end

-- Vial of the Sunwell: its range check answers "within 40 yards" (healing range) in one call
local RANGE_ITEM = 34471

--- Whether a unit is within healing range (40 yards); the second value says the check could be made.
--- One call in the usual case; falls back to the raid/party range check when the item check cannot answer
--- (the item not cached yet, or the unit out of sight).
function API.C_UnitInRange(unit)
	local inRange = IsItemInRange(RANGE_ITEM, unit)
	if ( inRange == nil ) then
		return (UnitInRange(unit) or CheckInteractDistance(unit, 4)) and true or false, true
	end
	return inRange == 1, true
end

--- The unit's role as TANK, HEALER, DAMAGER or NONE: the assigned role if there is one, otherwise the role
--- LibGroupTalents works out from talents (which is what gives playerbots a role)
local LibGroupTalents
function API.C_UnitGroupRolesAssigned(unit)
	local _, class = UnitClass(unit)
	if ( class == "HUNTER" or class == "ROGUE" or class == "MAGE" or class == "WARLOCK" ) then
		return "DAMAGER"
	end

	local isTank, isHealer, isDamage = UnitGroupRolesAssigned(unit)
	local role
	if ( not (isTank or isHealer or isDamage) ) then
		if ( LibGroupTalents == nil ) then
			LibGroupTalents = LibStub("LibGroupTalents-1.0", true) or false
		end
		role = LibGroupTalents and LibGroupTalents:GetUnitRole(unit)
	end

	if ( isTank or role == "tank" ) then
		return "TANK"
	elseif ( isHealer or role == "healer" ) then
		return "HEALER"
	elseif ( isDamage or role == "caster" or role == "melee" ) then
		return "DAMAGER"
	end
	return "NONE"
end

local LibResComm
function API.UnitHasIncomingResurrection(unit)
	if ( unit ) then
		if ( LibResComm == nil ) then
			LibResComm = LibStub("LibResComm-1.0", true) or false
		end
		return LibResComm and LibResComm:IsUnitBeingRessed(UnitName(unit))
	end
end

function API.GetTexCoordsForRoleSmallCircle(role)
	if ( role == "TANK" ) then
		return 0, 19/64, 22/64, 41/64
	elseif ( role == "HEALER" ) then
		return 20/64, 39/64, 1/64, 20/64
	else
		return 20/64, 39/64, 22/64, 41/64
	end
end

function API.C_GetInstanceInfo()
	local name, instanceType, difficultyIndex, difficultyName, maxPlayers, dynamicDifficulty, isDynamic = GetInstanceInfo()
	if ( instanceType == "pvp" ) then
		local map = GetMapInfo()
		if ( map == "AlteracValley" or map == "IsleofConquest" or map == "LakeWintergrasp" ) then
			maxPlayers = 40
		elseif ( map == "ArathiBasin" or map == "NetherstormArena" or map == "StrandoftheAncients" ) then
			maxPlayers = 15
		elseif ( map == "WarsongGulch" ) then
			maxPlayers = 10
		end
	end
	return name, instanceType, difficultyIndex, difficultyName, maxPlayers, dynamicDifficulty, isDynamic
end

-------------------------------------------------------------------------
------------------------------ Cooldowns --------------------------------
-------------------------------------------------------------------------

function API.CooldownFrame_Set(self, start, duration, enable, forceShowDrawEdge)
	if ( enable and enable ~= 0 and start > 0 and duration > 0 ) then
		self:SetCooldown(start, duration)
		self:Show()
	else
		self:Hide()
	end
end

function API.CooldownFrame_Clear(self)
	self:Hide()
end

-------------------------------------------------------------------------
-------------------------------- Colours --------------------------------
-------------------------------------------------------------------------

local ColorMixin = {}
ColorMixin.__index = ColorMixin

function ColorMixin:GetRGB()
	return self.r, self.g, self.b
end

function ColorMixin:GetRGBA()
	return self.r, self.g, self.b, self.a
end

function ColorMixin:GenerateHexColor()
	return ("ff%.2x%.2x%.2x"):format(floor(self.r * 255 + 0.5), floor(self.g * 255 + 0.5), floor(self.b * 255 + 0.5))
end

function ColorMixin:WrapTextInColorCode(text)
	return "|c" .. self:GenerateHexColor() .. text .. "|r"
end

--- A colour object with :GetRGB(), :GetRGBA() and :WrapTextInColorCode(text)
function API.CreateColor(r, g, b, a)
	return setmetatable({ r = r, g = g, b = b, a = a or 1 }, ColorMixin)
end

-------------------------------------------------------------------------
------------------------------- Tooltips --------------------------------
-------------------------------------------------------------------------
-- Aura icons on a raid frame show a tooltip but must not swallow clicks meant for the frame underneath. While the
-- tooltip shows, the icon stops taking the mouse so clicks reach the frame; it takes the mouse again when the cursor
-- leaves. With Clique, icons never take the mouse at all. (From !!!ClassicAPI by Tsoukie, Util\TooltipSupport.lua.)

local _, _, _, cliqueEnabled = GetAddOnInfo("Clique")
local IsMouseOver = UIParent.IsMouseOver
local tooltipObject

local function TooltipHandler(self, shown)
	if ( not shown or not IsMouseOver(tooltipObject) ) then
		self:EnableMouse(true)
		self:SetScript("OnUpdate", nil)
		self:SetScript("OnHide", nil)

		local onLeave = self:GetScript("OnLeave")
		if ( onLeave ) then
			securecall(onLeave, self)
		end

		local mouseFrame = GetMouseFocus()
		if ( mouseFrame ) then
			local onEnter = mouseFrame:GetScript("OnEnter")
			if ( onEnter ) then
				securecall(onEnter, mouseFrame)
			end
		end
		return
	end

	if ( self == tooltipObject and GameTooltip:GetOwner() ~= tooltipObject ) then
		securecall(tooltipObject:GetScript("OnEnter"), tooltipObject)
	end
end

local function TooltipOnEnter(self)
	tooltipObject = self
	self:EnableMouse(false)
	self:SetScript("OnUpdate", TooltipHandler)
	self:SetScript("OnHide", TooltipHandler)
end

--- Let clicks pass through a tooltip-showing icon to the frame underneath. Call from the icon's OnLoad.
function API.PropagateTooltipMouseClicks(self)
	if ( cliqueEnabled ) then
		self:EnableMouse(false)
		return
	end
	self:HookScript("OnEnter", TooltipOnEnter)
end

-------------------------------------------------------------------------
------------------------------- Events ----------------------------------
-------------------------------------------------------------------------
-- A few events the raid frames listen to do not exist on 3.3.5. Frames subscribe to them with IRF_RegisterEvent,
-- and they are delivered to the frame's OnEvent script like any other event:
--   GROUP_ROSTER_UPDATE         from RAID_ROSTER_UPDATE and PARTY_MEMBERS_CHANGED (the latter only outside a raid),
--                               once per burst of group changes (on the next rendered frame)
--   PLAYER_ROLES_ASSIGNED       when LibGroupTalents works out a new role for a unit (passed as the first argument)
--   INCOMING_RESURRECT_CHANGED  when LibResComm sees a resurrection start or end on a group member

local listeners = {}    -- event -> array of frames, in the order they subscribed
local dispatching = {}  -- event -> true while it is being delivered
local needsCompact = {} -- event -> true when frames unsubscribed during delivery

local function Deliver(event, ...)
	local list = listeners[event]
	if ( not list ) then
		return
	end
	dispatching[event] = true
	for i = 1, #list do
		local frame = list[i]
		if ( frame ) then
			local onEvent = frame:GetScript("OnEvent")
			if ( onEvent ) then
				onEvent(frame, event, ...)
			end
		end
	end
	dispatching[event] = nil

	-- Remove the frames that unsubscribed while the event was being delivered
	if ( needsCompact[event] ) then
		needsCompact[event] = nil
		local j = 1
		for i = 1, #list do
			local frame = list[i]
			list[i] = nil
			if ( frame ) then
				list[j] = frame
				j = j + 1
			end
		end
	end
end

-- Group changes come in bursts (several RAID_ROSTER_UPDATE events in a row when people join, leave, swap groups or
-- go offline). GROUP_ROSTER_UPDATE is delivered once, on the next rendered frame, for the whole burst.
local rosterFrame = CreateFrame("Frame")
rosterFrame:Hide()
rosterFrame:SetScript("OnUpdate", function(self)
	self:Hide()
	Deliver("GROUP_ROSTER_UPDATE")
end)

local sourceFrame = CreateFrame("Frame")
sourceFrame:SetScript("OnEvent", function(self, event)
	if ( event == "RAID_ROSTER_UPDATE" or (event == "PARTY_MEMBERS_CHANGED" and GetNumRaidMembers() == 0) ) then
		rosterFrame:Show()
	end
end)

local callbackOwner = {}
local sources = {
	GROUP_ROSTER_UPDATE = function()
		sourceFrame:RegisterEvent("RAID_ROSTER_UPDATE")
		sourceFrame:RegisterEvent("PARTY_MEMBERS_CHANGED")
	end,
	PLAYER_ROLES_ASSIGNED = function()
		local lib = LibStub("LibGroupTalents-1.0", true)
		if ( lib ) then
			lib.RegisterCallback(callbackOwner, "LibGroupTalents_RoleChange", function(_, _, unit)
				Deliver("PLAYER_ROLES_ASSIGNED", unit)
			end)
		end
	end,
	INCOMING_RESURRECT_CHANGED = function()
		local lib = LibStub("LibResComm-1.0", true)
		if ( lib ) then
			local function OnResChanged(caster, target)
				-- Tell the frames of the caster and the target
				if ( GetNumRaidMembers() > 0 ) then
					for i = 1, GetNumRaidMembers() do
						local unit = "raid"..i
						local name = UnitName(unit)
						if ( name == caster or name == target ) then
							Deliver("INCOMING_RESURRECT_CHANGED", unit)
						end
					end
				else
					local name = UnitName("player")
					if ( name == caster or name == target ) then
						Deliver("INCOMING_RESURRECT_CHANGED", "player")
					end
					for i = 1, GetNumPartyMembers() do
						local unit = "party"..i
						name = UnitName(unit)
						if ( name == caster or name == target ) then
							Deliver("INCOMING_RESURRECT_CHANGED", unit)
						end
					end
				end
			end
			lib.RegisterCallback(callbackOwner, "ResComm_ResStart", function(_, caster, _, target)
				OnResChanged(caster, target)
			end)
			lib.RegisterCallback(callbackOwner, "ResComm_ResEnd", function(_, caster, target)
				OnResChanged(caster, target)
			end)
		end
	end,
}
local sourceStarted = {}

--- Register an event on a frame; the events emulated above are delivered by Improved Raid Frames
function API.IRF_RegisterEvent(frame, event)
	if ( not sources[event] ) then
		frame:RegisterEvent(event)
		return
	end

	if ( not sourceStarted[event] ) then
		sourceStarted[event] = true
		sources[event]()
	end

	local list = listeners[event]
	if ( not list ) then
		list = {}
		listeners[event] = list
	end
	for i = 1, #list do
		if ( list[i] == frame ) then
			return
		end
	end
	list[#list + 1] = frame
end

--- Unregister an event from a frame (emulated or not)
function API.IRF_UnregisterEvent(frame, event)
	if ( not sources[event] ) then
		frame:UnregisterEvent(event)
		return
	end

	local list = listeners[event]
	if ( not list ) then
		return
	end
	for i = 1, #list do
		if ( list[i] == frame ) then
			if ( dispatching[event] ) then
				list[i] = false
				needsCompact[event] = true
			else
				table.remove(list, i)
			end
			return
		end
	end
end

-------------------------------------------------------------------------
--------------------------- Heal prediction -----------------------------
-------------------------------------------------------------------------
-- The raid frames ask these for incoming heals and absorbs. Improved Raid Frames' heal prediction module replaces
-- them with LibHealComm data; until it does (or when it is turned off) there is nothing to show.

if ( not UnitGetIncomingHeals ) then
	UnitGetIncomingHeals = function() return nil end
end
if ( not UnitGetTotalAbsorbs ) then
	UnitGetTotalAbsorbs = function() return 0 end
end
if ( not UnitGetTotalHealAbsorbs ) then
	UnitGetTotalHealAbsorbs = function() return 0 end
end
