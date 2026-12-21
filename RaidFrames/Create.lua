local Compat = ImprovedRaidFrames_Compat
if ( not Compat.active ) then return end
setfenv(1, Compat.env)

-- The raid frame container and the manager panel keep Compact Raid Frames' frame names, so other addons that look
-- for them by name (such as DragonUI's dark mode) keep working. They are created here rather than in XML so that
-- nothing is created while the original Compact Raid Frames is enabled.
CreateFrame("Frame", "CompactRaidFrameContainer", UIParent, "IRF_CompactRaidFrameContainerTemplate");
CreateFrame("Frame", "CompactRaidFrameManager", UIParent, "IRF_CompactRaidFrameManagerTemplate");
