--[[
	Improved Raid Frames: the spell-alert glow that indicators can show when an aura is about to expire.
	From !!!ClassicAPI by Tsoukie (Util\ActionButton.lua), renamed so it never clashes with it. The functions are
	global because the glow template's scripts (OverlayGlow.xml) call them by name.
]]

local Compat = ImprovedRaidFrames_Compat
if ( not Compat.active ) then return end
local API = Compat.API

local floor = math.floor

local unusedOverlayGlows = {}
local numOverlays = 0

--- Step a texture through the frames of a flipbook texture (as UIParent's AnimateTexCoords)
local function AnimateTexCoords(self, width, height, frameWidth, frameHeight, numFrames, elapsed, throttle)
	throttle = (not throttle or throttle < 0.1) and 0.1 or throttle

	if ( not self.frame ) then
		self.frame = 1
		self.numColumns = floor(width / frameWidth)
		self.columnWidth = frameWidth / width
		self.rowHeight = frameHeight / height
	end

	local accumulated = self.throttle
	if ( not accumulated or accumulated > throttle ) then
		local framesToAdvance = accumulated and floor(accumulated / throttle) or 0
		self.frame = ((self.frame - 1 + framesToAdvance) % numFrames) + 1
		self.throttle = 0

		local zeroIndex = self.frame - 1
		local column = zeroIndex % self.numColumns
		local row = floor(zeroIndex / self.numColumns)
		local left = column * self.columnWidth
		local top = row * self.rowHeight
		self:SetTexCoord(left, left + self.columnWidth, top, top + self.rowHeight)
	else
		self.throttle = accumulated + elapsed
	end
end

local function GetOverlayGlow()
	local overlay = unusedOverlayGlows[#unusedOverlayGlows]
	if ( overlay ) then
		unusedOverlayGlows[#unusedOverlayGlows] = nil
	else
		numOverlays = numOverlays + 1
		overlay = CreateFrame("Frame", "ImprovedRaidFramesOverlayGlow"..numOverlays, UIParent, "IRF_OverlayGlowTemplate")
	end
	return overlay
end

function IRF_OverlayGlow_AnimOutFinished(animGroup)
	local overlay = animGroup:GetParent()
	local owner = overlay:GetParent()
	unusedOverlayGlows[#unusedOverlayGlows + 1] = overlay
	owner.overlay = nil
	overlay:Hide()
end

function IRF_OverlayGlow_OnUpdate(self, elapsed)
	AnimateTexCoords(self.ants, 256, 256, 48, 48, 22, elapsed, 0.01)
end

function IRF_OverlayGlow_AnimInFinished(self)
	local frame = self:GetParent()
	local frameWidth, frameHeight = frame:GetSize()
	frame.innerGlow:SetSize(frameWidth, frameHeight)
	frame.outerGlow:SetSize(frameWidth, frameHeight)
	frame.outerGlowOver:SetSize(frameWidth, frameHeight)

	frame.spark.animIn:Stop()
	frame.innerGlow.animIn:Stop()
	frame.innerGlowOver.animIn:Stop()
	frame.outerGlow.animIn:Stop()
	frame.outerGlowOver.animIn:Stop()
	frame.ants.animIn:Stop()
end

--- Show the glow around a frame
function API.ShowOverlayGlow(self)
	if ( self.overlay ) then
		if ( self.overlay.animOut:IsPlaying() ) then
			self.overlay.animOut:Stop()
			self.overlay.animIn:Play()
		end
	else
		self.overlay = GetOverlayGlow()
		local frameWidth, frameHeight = self:GetSize()
		self.overlay:SetParent(self)
		self.overlay:ClearAllPoints()
		self.overlay:SetSize(frameWidth * 1.4, frameHeight * 1.4)
		self.overlay:SetPoint("TOPLEFT", self, "TOPLEFT", -frameWidth * 0.2, frameHeight * 0.2)
		self.overlay:SetPoint("BOTTOMRIGHT", self, "BOTTOMRIGHT", frameWidth * 0.2, -frameHeight * 0.2)
		self.overlay.animIn:Play()
	end
end

--- Hide the glow around a frame
function API.HideOverlayGlow(self)
	if ( self.overlay ) then
		if ( self.overlay.animIn:IsPlaying() ) then
			self.overlay.animIn:Stop()
		end
		if ( self:IsVisible() ) then
			self.overlay.animOut:Play()
		else
			IRF_OverlayGlow_AnimOutFinished(self.overlay.animOut) -- Not shown anyway, so hide it straight away
		end
	end
end
