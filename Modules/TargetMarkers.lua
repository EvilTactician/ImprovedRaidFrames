-- Improved Raid Frames is a World of Warcraft® user interface addon, based on Enhanced Raid Frames.
-- Copyright (c) 2017-2023 Britt W. Yazel
-- This code is licensed under the MIT license (see LICENSE for details)

-- Stay inactive while the original Compact Raid Frames is enabled (see Compat\Compat.lua)
if not ImprovedRaidFrames_Compat.active then return end

-- Create a local handle to our addon table
---@type ImprovedRaidFrames
local ImprovedRaidFrames = _G.ImprovedRaidFrames

-------------------------------------------------------------------------
-------------------------------------------------------------------------

--- Create a target marker for a given frame
---@param frame table @The frame to create the target marker for
function ImprovedRaidFrames:CreateTargetMarker(frame)
	-- Create a texture for our target marker
	frame.IRF_targetMarkerFrame = frame.healthBar:CreateTexture(nil, "OVERLAY")
	self:SetTargetMarkerAppearance(frame)
end

--- Set the appearance for our target marker for a given frame
---@param frame table @The frame to set the appearance for
function ImprovedRaidFrames:SetTargetMarkerAppearance(frame)
	local targetMarker = frame.IRF_targetMarkerFrame

	local PAD = 3

	-- Markers sit on the middle row of the frame: Left, Center or Right. The offsets give full control from there.
	-- (Settings from the 9-position layout map to their column: Top-Left / Left / Bottom-Left are Left, and so on.)
	local column = self:GetTargetMarkerColumn()

	local markerVerticalOffset = self.db.profile.markerVerticalOffset * frame:GetHeight()
	local markerHorizontalOffset = self.db.profile.markerHorizontalOffset * frame:GetWidth()

	-- We probably don't want to overlap the power bar (rage, mana, energy, etc) so we need a compensation factor
	local powerBarVertOffset
	if self.db.profile.powerBarOffset and frame.powerBar:IsShown() then
		powerBarVertOffset = frame.powerBar:GetHeight() + 2 -- Add 2 to not overlap the powerBar border
	else
		powerBarVertOffset = 0
	end

	-- Set position relative to the whole frame, like the indicators. Enhanced Raid Frames anchored the marker to the
	-- health bar (its texture's parent), which already excludes the power bar, and then also shifted it up for the power
	-- bar, so the lower positions ended up above the upper ones.
	targetMarker:ClearAllPoints()
	if column == 1 then
		targetMarker:SetPoint("LEFT", frame, "LEFT", PAD + markerHorizontalOffset, markerVerticalOffset + powerBarVertOffset / 2)
	elseif column == 3 then
		targetMarker:SetPoint("RIGHT", frame, "RIGHT", -PAD + markerHorizontalOffset, markerVerticalOffset + powerBarVertOffset / 2)
	else
		targetMarker:SetPoint("CENTER", frame, "CENTER", markerHorizontalOffset, markerVerticalOffset + powerBarVertOffset / 2)
	end

	-- Set the marker size
	targetMarker:SetWidth(self.db.profile.markerSize)
	targetMarker:SetHeight(self.db.profile.markerSize)

	-- Clear the marker
	self:ClearTargetMarker(frame)
end

--- Update the appearance of our target marker for a given frame
---@param frame table @The frame to update the appearance for
---@param setAppearance boolean @Whether or not to set the appearance of the marker
function ImprovedRaidFrames:UpdateTargetMarker(frame, setAppearance)
	if self.erfLoaded or not self.ShouldContinue(frame) then
		return
	end

	-- If our target marker doesn't exist, create it
	if not frame.IRF_targetMarkerFrame then
		self:CreateTargetMarker(frame)
	else
		if setAppearance then
			self:SetTargetMarkerAppearance(frame)
		end
	end

	-- If they don't have target markers enabled, don't show anything
	if not self.db.profile.showTargetMarkers then
		self:ClearTargetMarker(frame)
		return
	end

	-- Get target marker on unit
	local index = GetRaidTargetIndex(frame.unit)

	if index and index >= 1 and index <= 8 then
		-- Get the full texture path for the marker
		local texture = "Interface\\TargetingFrame\\UI-RaidTargetingIcons"

		-- Get the texture coordinates for the marker
		local coords = self.RAID_MARKER_COORDS[index]

		-- Set the marker texture using trilinear filtering (reduces pixelation)
		frame.IRF_targetMarkerFrame:SetTexture(texture)

		-- Set the texture coordinates to the correct icon of the larger texture
		frame.IRF_targetMarkerFrame:SetTexCoord(coords[1], coords[2], coords[3], coords[4])

		-- Set the marker opacity
		frame.IRF_targetMarkerFrame:SetAlpha(self.db.profile.markerAlpha)

		-- Show the marker
		frame.IRF_targetMarkerFrame:Show()
	else
		self:ClearTargetMarker(frame)
	end
end

--- Update the appearance of our target markers for all frames
function ImprovedRaidFrames:UpdateAllTargetMarkers()
	self:ForEachFrame(function(frame)
		self:UpdateTargetMarker(frame)
	end)
end

--- The marker's column: 1 = Left, 2 = Center, 3 = Right
---@return number
function ImprovedRaidFrames:GetTargetMarkerColumn()
	local pos = tonumber(self.db.profile.markerPosition) or 5
	return ((pos - 1) % 3) + 1
end

--- Clear the target marker for a given frame
---@param frame table @The frame to clear the target marker for
function ImprovedRaidFrames:ClearTargetMarker(frame)
	local targetMarker = frame.IRF_targetMarkerFrame
	targetMarker:Hide()
	targetMarker:SetAlpha(1)
end