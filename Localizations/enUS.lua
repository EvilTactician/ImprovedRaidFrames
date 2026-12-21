-- Improved Raid Frames is a World of Warcraft® user interface addon, based on Enhanced Raid Frames.
-- Copyright (c) 2017-2023 Britt W. Yazel
-- This code is licensed under the MIT license (see LICENSE for details)

local L = LibStub("AceLocale-3.0"):NewLocale("ImprovedRaidFrames", "enUS", true)

if not L then
	return
end

-------------------------------------------------------------------------
-------------------------------------------------------------------------

L["General"] = true

L["General Options"] = true
L["Indicator Options"] = true
L["Target Marker Options"] = true
L["Profiles"] = true

L["Vertical Offset"] = true
L["verticalOffset_desc"] = "The vertical offset percentage relative to the starting position and the width of the frame"

L["Horizontal Offset"] = true
L["horizontalOffset_desc"] = "The horizontal offset percentage relative to the starting position and the height of the frame"

L["Example"] = true
L["Wildcards"] = true
L["Color"] = true

L["Color By Debuff Type"] = true
L["colorByDebuff_desc"] = "Color is determined by the type of debuff"

L["Color By Remaining Time"] = true
L["colorByTime_desc"] = "Color is determined based on the remaining time"

L["colorOverride_desc"] = "this will override the normal coloring"
L["zeroMeansIgnored_desc"] = "A value of '0' means this setting is ignored"

L["Time #1"] = true
L["colorByTime_low_desc"] = "The time (in seconds) for the lower boundary"

L["Time #2"] = true
L["colorByTime_high_desc"] = "The time (in seconds) for the upper boundary"

L["Poison"] = true
L["Curse"] = true
L["Disease"] = true
L["Magic"] = true

L["Top-Left"] = true
L["Top"] = true
L["Top-Right"] = true
L["Left"] = true
L["Center"] = true
L["Right"] = true
L["Bottom-Left"] = true
L["Bottom"] = true
L["Bottom-Right"] = true

L["Melee"] = true
L["10 yards"] = true
L["15 yards"] = true
L["20 yards"] = true
L["25 yards"] = true
L["30 yards"] = true
L["35 yards"] = true
L["40 yards"] = true

----------------------------------------------------
------------------- General Panel ------------------
----------------------------------------------------

L["generalOptions_desc"] = "Below you will find general configuration options. Please expand the 'Improved Raid Frames' menu item in the left-hand column to configure aura indicators, target markers, and more"

L["Raid Frame Settings"] = true
L["raidFrameSettingsButton_desc"] = "Open the raid frame settings: layout, size and what the frames show."

L["Default Icon Visibility"] = true

L["Stock Buff Icons"] = true
L["showBuffs_desc"] = "Show the standard raid frame buff icons"

L["Stock Debuff Icons"] = true
L["showDebuffs_desc"] = "Show the standard raid frame debuff icons"

L["Stock Dispellable Icons"] = true
L["showDispellableDebuffs_desc"] = "Show the standard raid frame dispellable icons"

L["Power Bar Vertical Offset"] = true
L["powerBarOffset_desc"] = "Apply a vertical offset to icons and indicators to keep them from overlapping the power bar (mana/rage/energy)"

L["Raidframe Scale"] = true
L["frameScale_desc"] = "The the scale of the raidframe relative to the normal size"

L["Background Opacity"] = true
L["backgroundAlpha_desc"] = "The opacity percentage of the raid frame background"

L["Indicator Font"] = true
L["indicatorFont_desc"] = "The the font used for the indicators"

L["Mouseover Cast Compatibility"] = true
L["mouseoverCast_desc"] = "Enable compatibility with mouseover casting functionality. Consequently, this option will disable tooltips when hovering over indicators."

L["Out-of-Range"] = true

L["Override Default Distance"] = true
L["customRange_desc"] = "Overrides the default out-of-range indicator distance (default 40 yards)"

L["Select a Custom Distance"] = true
L["customRangeCheck_desc"] = "Changes the default 40 yard out-of-range distance to the specified distance"

L["Out-of-Range Opacity"] = true
L["rangeAlpha_desc"] = "The opacity percentage of the raid frame when out-of-range"

----------------------------------------------------
---------------- Target Marker Panel ---------------
----------------------------------------------------

L["markerOptions_desc"] = "Configure how the target marker icon should appear on the raid frames"

L["Show Target Markers"] = true
L["showTargetMarkers_desc"] = "Show the target marker icon on the raid frames"

L["Target Marker Size"] = true
L["markerSize_desc"] = "The size of the target marker in pixels"

L["Target Marker Opacity"] = true
L["markerAlpha_desc"] = "The opacity percentage of the target marker"

L["Position"] = true

L["Marker Position"] = true
L["markerPosition_desc"] = "Position of the target marker relative to the frame"

----------------------------------------------------
------------------ Indicator Panel -----------------
----------------------------------------------------

L["indicatorOptions_desc"] = "Please select an indicator position from the dropdown menu below"

L["instructions_desc1"] = "The box to the right contains the list of auras to watch at the selected position"

L["Aura Watch List"] = true
L["auras_desc"] = "The list of buffs, debuffs, and/or wildcards to watch in this position"
L["auras_usage"] = "Enter the names or spell IDs of each aura, each on a separate line"

L["wildcards_intro"] = "Instead of a name, you can also enter one of these words to watch for a type of debuff"
L["dispelWildcard_desc"] = "debuffs you can remove yourself (only on classes that can dispel: priest, paladin, shaman, druid, mage, warlock with a Felhunter)"
L["poisonWildcard_desc"] = "any poison debuffs"
L["curseWildcard_desc"] = "any curse debuffs"
L["diseaseWildcard_desc"] = "any disease debuffs"
L["magicWildcard_desc"] = "any magic debuffs"

L["Visibility and Behavior"] = true

L["Mine Only"] = true
L["mineOnly_desc"] = "Only show buffs and debuffs cast by me"

L["Show On Me Only"] = true
L["meOnly_desc"] = "Only only show this indicator on myself"

L["Show Only if Missing"] = true
L["missingOnly_desc"] = "Show only when the buff or debuff is missing"

L["Tooltips"] = true

L["Show Tooltip"] = true
L["showTooltip_desc"] = "Show the tooltip on mouseover"

L["Tooltip Location"] = true
L["tooltipLocation_desc"] = "The specified location where the tooltip should appear"
L["Attached to Cursor"] = true
L["Blizzard Default"] = true

L["Icon and Visuals"] = true

L["Indicator Size"] = true
L["indicatorSize_desc"] = "The size of the indicator in pixels"

L["Icon"] = true

L["Show Icon"] = true
L["showIcon_desc1"] = "Show an icon if the buff or debuff is currently on the unit"
L["showIcon_desc2"] = "if unchecked, a solid indicator color will be used"

L["Icon Opacity"] = true
L["indicatorAlpha_desc"] = "The opacity percentage of the indicator icon"

L["Indicator Color"] = true
L["indicatorColor_desc1"] = "The solid color used for the indicator when not showing the buff or debuff icon"
L["indicatorColor_desc2"] = "unless augmented by other color options"

L["Text"] = true

L["Show Countdown Text"] = true
L["showCountdownText_desc"] = "Display the time remaining on the buff or debuff"

L["Show Stack Size"] = true
L["showStackSize_desc"] = "Display the stack size of the buff or debuff"

L["Countdown Text Size"] = true
L["countdownTextSize_desc"] = "The size of the countdown text (in pixels)"

L["Stack Size Location"] = true
L["stackSizeLocation_desc"] = "The location of the stack size text within the indicator"

L["Text Color"] = true
L["textColor_desc1"] = "The color used for the countdown text"
L["textColor_desc2"] = "unless augmented by other text color options"

L["Animations"] = true

L["Show Countdown Swipe"] = true
L["showCountdownSwipe_desc"] = "Show the clockwise swipe animation indicating the time left on the buff or debuff"

L["Indicator Glow Effect"] = true
L["indicatorGlow_desc"] = "Display a glow animation effect on the indicator to make it easier to spot"

L["Glow At Countdown Time"] = true
L["glowRemainingSecs_desc1"] = "The amount of time (in seconds) remaining on the buff or debuff countdown before the glowing starts"
L["glowRemainingSecs_desc2"] = "A value of '0' means it will always glow"

----------------------------------------------------
-------------------- Utilities ---------------------
----------------------------------------------------

L["The database is being migrated to version:"] = true
L["Database migration successful."] = true

L["Profile"] = true
L["Import"] = true
L["Export"] = true
L["Import or Export the current profile:"] = true
L["ImportExport_Desc"] = [[

Below you will find a text representation of your Improved Raid Frames profile. Profiles exported from Enhanced Raid Frames can be imported here too.

To export this profile, select and copy all of the text below and paste it somewhere safe.

To import a profile, replace all of the text below and press accept.

]]
L["ImportExport_WarningDesc"] = [[

Copying and pasting profile data can be a time consuming experience. It may stall your game for multiple seconds.

WARNING: This will overwrite the current profile, and any changes you have made will be lost.
]]
L["ImportWarning"] = "Are you absolutely certain you wish to import this profile? The current profile will be overwritten."
L["No data to import."] = true
L["Decoding failed."] = true
L["Decompression failed."] = true
L["Data import Failed."] = true
L["Aborting."] = true

L["Experimental"] = true
L["Experimental Options"] = true
L["Experimental_Options_Warning"] = [[

Warning:

Here you will fill find experimental and potentially dangerous options.

Use at your own risk.

]]

----------------------------------------------------
------------- Improved Raid Frames -----------------
----------------------------------------------------

-- Startup messages
L["crfImported"] = "Copied your Compact Raid Frames settings (raid profile \"%s\") into your Improved Raid Frames profile \"%s\"."
L["crfSharedProfile"] = "Didn't copy your Compact Raid Frames settings, because this character uses the shared Improved Raid Frames profile \"%s\". Type /irf import to copy them into that profile anyway."
L["crfNothingToImport"] = "This character has no Compact Raid Frames settings to copy."
L["crfImportNeedsCRF"] = "Copying Compact Raid Frames settings only works while Compact Raid Frames is enabled: enable it, log in, and type /irf import (or just log in: each character's settings are copied on its first login)."
L["crfNotImportedNotice"] = "This character's Compact Raid Frames settings haven't been copied. To copy them: enable Compact Raid Frames, log in with this character, then disable it again. Type /irf import to copy again later."
L["crfLoadedNotice"] = "Improved Raid Frames now includes the raid frames, so it stays off while Compact Raid Frames is enabled. Disable Compact Raid Frames (and !!!ClassicAPI, unless another addon needs it) and reload."
L["missingFeatures"] = "These features could not be enabled:"
L["erfLoadedNotice"] = "Enhanced Raid Frames is still enabled, so its features (indicators, stock icon options, range fade, scale, background, target markers) are left to it. Copy its settings with the button on the Improved Raid Frames options page, then disable Enhanced Raid Frames."
L["healExLoadedNotice"] = "Compact Raid Frames: Heal Extension is still enabled, so heal prediction is left to it and the Heal Prediction options have no effect. Disable it to use Improved Raid Frames' heal prediction."

-- Enhanced Raid Frames settings copy
L["Enhanced Raid Frames"] = true
L["erfImport_desc"] = "Improved Raid Frames replaces Enhanced Raid Frames and uses the same settings. While Enhanced Raid Frames is still enabled, you can copy all of its profiles here in one go. Afterwards, disable Enhanced Raid Frames."
L["Copy Enhanced Raid Frames Settings"] = true
L["erfImportButton_desc"] = "Copy all Enhanced Raid Frames profiles (and which profile each character uses) into Improved Raid Frames. Profiles with the same name are overwritten. Needs Enhanced Raid Frames to be enabled, and reloads the UI."
L["erfImportPrompt"] = "Improved Raid Frames found your Enhanced Raid Frames settings.\n\nCopy them into Improved Raid Frames? Profiles with the same name are overwritten, and the UI is reloaded.\n\nYou can also do this later from the Improved Raid Frames options."
L["erfImportDone"] = "Your Enhanced Raid Frames settings have been copied.\n\nReload the UI now to apply them? Remember to disable Enhanced Raid Frames afterwards."
L["erfImportUnavailable"] = "Enhanced Raid Frames settings were not found. Enable Enhanced Raid Frames, reload the UI, and try again."

-- Focus and menu
L["Version"] = true
L["Focus and Menu"] = true
L["focusOptions_desc"] = "Ctrl-left-click a raid frame to set your focus to that unit, in or out of combat.\n\nThe right-click menu is Improved Raid Frames' own, so it no longer causes \"action blocked\" errors elsewhere in the UI. Its \"Set Focus\" line works out of combat; in combat the game doesn't allow it, so use Ctrl-left-click. In a raid, the leader and assistants can set Main Tank and Main Assist from the menu (out of combat). Raid target icons are on the raid manager panel (the tab on the left edge of the screen)."
L["secureHint"] = "That action couldn't be done from the menu. Close the menu and try again, or Ctrl-left-click a raid frame to set your focus."
L["(out of combat)"] = true
L["(Ctrl-click)"] = true
L["Set Focus"] = true
L["Clear Focus"] = true
L["Whisper"] = true
L["Inspect"] = true
L["Achievements"] = true
L["Trade"] = true
L["Follow"] = true
L["Promote to Leader"] = true
L["Promote to Assistant"] = true
L["Demote Assistant"] = true
L["Main Tank"] = true
L["Main Assist"] = true
L["Make Master Looter"] = true
L["Remove from Raid"] = true
L["Uninvite"] = true
L["Loot Method"] = true
L["Loot Threshold"] = true
L["Convert to Raid"] = true
L["Convert to Party"] = true
L["Leave Party"] = true
L["Leave Vehicle"] = true

-- Heal prediction
L["Heal Prediction"] = true
L["healPredictionOptions_desc"] = "Shows incoming heals, absorb shields and heal absorbs on the raid frames. These are the features of Compact Raid Frames: Heal Extension, which Improved Raid Frames replaces."
L["Incoming Heals"] = true
L["healPrediction_desc"] = "Show heals that are being cast on a unit. Other players' heals only show if they run an addon that shares them (LibHealComm-4.0)."
L["Include Heals over Time"] = true
L["healPredictionHots_desc"] = "Include the next few seconds of heal over time effects (Renew, Rejuvenation, ...) in the incoming heals."
L["Absorb Shields"] = true
L["absorbs_desc"] = "Show absorb shields (Power Word: Shield, Sacred Shield, ...) on the health bar. Shield sizes from other players are estimates."
L["Heal Absorbs"] = true
L["healAbsorbs_desc"] = "Show effects that absorb healing, such as Necrotic Strike and Incinerate Flesh."

-- Playerbot heals
L["Playerbot Heals"] = true
L["Show Playerbot Heals"] = true
L["botHeals_desc"] = "Ask the server to send the heals cast by playerbots. Requires the mod-playerbot-heal-tracker module on the server. If another addon (such as DragonUI) also asks for them, they keep showing until you log out, even with this option off."
L["botHeals_longdesc"] = "Playerbots don't run addons, so normally their heals never show as incoming heals. The AzerothCore server module |cffffd100mod-playerbot-heal-tracker|r sends them for the bots. This option only works on servers that run mod-playerbots together with that module; on any other server, leave it off.\n\nThe heals arrive like any other incoming heal, so every addon that shows incoming heals displays them. If another addon (such as DragonUI) also asks for them, they keep showing until you log out, even with this option off."
L["Server module:"] = true
L["botHealsStatusOff"] = "not requested (option is off)"
L["botHealsStatusWaiting"] = "waiting for the server to answer..."
L["botHealsStatusDetected"] = "mod-playerbot-heal-tracker detected (version %s)"
L["botHealsStatusNotDetected"] = "not detected. This server doesn't run mod-playerbot-heal-tracker, so playerbot heals can't be shown."
L["botHealsNotDetected"] = "Show Playerbot Heals is on, but the server doesn't run mod-playerbot-heal-tracker, so playerbot heals can't be shown."

-- Raid frame settings (Frames)
L["Frames"] = true
L["framesOptions_desc"] = "The raid frames' layout, size and what they show. These settings belong to the active profile. The raid frames can't change in combat, so these options are greyed out until combat ends."
L["Layout"] = true
L["Size"] = true
L["Display"] = true
L["Debuffs"] = true
L["keepGroupsTogether_desc"] = "Show each raid group as its own block. When off, all members are shown in one block, in the sort order below."
L["horizontalGroups_desc"] = "Lay out each group's members side by side instead of one under the other."
L["sortBy_desc"] = "The order of the members when groups are not kept together."
L["displayPets_desc"] = "Show the raid's pets (hunter, warlock and death knight pets) after the players."
L["displayMainTankAndAssist_desc"] = "Show the members set as Main Tank or Main Assist in their own section, with their target and their target's target."
L["Main Tank and Assist position"] = true
L["mainTankAndAssistPosition_desc"] = "Where the Main Tank and Main Assist section is shown: in a column to the left of the raid frames, or in a row above them."
L["Left of the raid frames"] = true
L["Above the raid frames"] = true
L["useClassColors_desc"] = "Colour the health bars by class instead of green."
L["displayPowerBar_desc"] = "Show a mana, rage, energy or runic power bar under the health bar."
L["displayBorder_desc"] = "Show a border around the groups and the frames."
L["displayAggroHighlight_desc"] = "Highlight the frame of a member who has the attention of an enemy."
L["displayNonBossDebuffs_desc"] = "Show debuffs from normal enemies too, not only from bosses."
L["displayOnlyDispellableDebuffs_desc"] = "Only show debuffs you can remove."
