# ImprovedRaidFrames

<div align="center">

![Interface Version](https://img.shields.io/badge/Interface-30300-blue)
![WoW Version](https://img.shields.io/badge/WoW-3.3.5a-orange)
[![Version](https://img.shields.io/badge/Version-2.0.1-green)](https://github.com/EvilTactician/ImprovedRaidFrames)
[![License](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)

</div>

WoW 3.3.5a addon which replaces and improves upon **Compact Raid Frames**, **Enhanced Raid Frames** and **Compact Raid Frames: Heal Extension** (CompactRaidFrame_HealEx).

Improved Raid Frames includes the **Compact Raid Frames** backport of the retail raid frames, so it needs no other addons. It adds configurable aura indicators, heal prediction and absorb shields, a right-click menu that no longer causes "action blocked" errors, Ctrl-click focus, and a set of performance improvements that matter most in 25 and 40-player raids.

> **Version 2.0.0** includes the raid frames themselves: Compact Raid Frames and !!!ClassicAPI are no longer needed. Coming from an earlier version? Follow the [installation steps](#installation) to keep your raid frame settings. Version 1.0.3, which still uses them, stays available on the [`v1.0.3` branch](https://github.com/EvilTactician/ImprovedRaidFrames/tree/v1.0.3).

## Screenshots

<img width="775" height="474" alt="Raid frames with the main tank and assist row above them, and the manager panel open" src=".github/screenshots/raid-frames-manager-panel.png" />
<details>
<summary>Click for more screenshots</summary>
  <img width="500" height="390" alt="Raid frames with the manager panel closed and an incoming heal" src=".github/screenshots/raid-frames-incoming-heal.png" />

</details>

## Requirements

- World of Warcraft 3.3.5a (Wrath of the Lich King) client
- Optional: the [mod-playerbot-heal-tracker](https://github.com/EvilTactician/mod-playerbot-heal-tracker) AzerothCore server module, to show the heals of playerbots (only for servers running mod-playerbots)

## Installation

1. Download the repository (green **Code** button → **Download ZIP**).
2. Extract it into `World of Warcraft\Interface\AddOns\`.
3. Rename the folder to exactly **`ImprovedRaidFrames`** (GitHub adds `-main` to the name). The folder name must match `ImprovedRaidFrames.toc`.
4. Log in **with Compact Raid Frames still enabled**. Improved Raid Frames stays off in that session and copies the character's Compact Raid Frames settings (layout, sort order, size, what the frames show, and where you moved them) into its own profile. Do this once on every character whose raid frame setup you want to keep.
5. Disable **Compact Raid Frames** and reload. **!!!ClassicAPI** is no longer needed either; disable it too unless another addon needs it.

To copy a character's Compact Raid Frames settings again later, enable Compact Raid Frames, log in with that character and type **`/irf import`**.

### Moving over from Enhanced Raid Frames and Heal Extension

Improved Raid Frames uses the same settings layout as Enhanced Raid Frames, so your indicator setup carries over:

1. Install Improved Raid Frames and log in **with Enhanced Raid Frames still enabled**.
2. Improved Raid Frames offers to copy all your Enhanced Raid Frames profiles (including which character uses which profile and your dual-spec profile settings). Accept, and reload the UI when asked. You can also do this later with the **Copy Enhanced Raid Frames Settings** button on the Improved Raid Frames options page.
3. Disable **Enhanced Raid Frames** and **Compact Raid Frames: Heal Extension**, and reload.

Profile strings exported from Enhanced Raid Frames (Profile Import/Export) can also be imported directly.

While either of those addons is still enabled, Improved Raid Frames leaves their features to them so nothing runs twice, and tells you so at login.

Settings are saved per account in `WTF\Account\<ACCOUNT>\SavedVariables\ImprovedRaidFrames.lua`, not in the addon folder.

## Features

### Right-click menu and focus

Compact Raid Frames opened Blizzard's shared unit menu from addon code. That taints Blizzard's menu code, so after the raid frames had been shown, **Set Focus** could be blocked anywhere in the UI ("CompactRaidFrame has been blocked from an action only available to the Blizzard UI"). Improved Raid Frames gives the raid frames their own menu, built on its own copy of the dropdown code, so Blizzard's menus are never touched.

- **Ctrl-left-click** a raid frame to set your focus to that unit, in or out of combat.
- The menu's **Set Focus** line works out of combat. In combat the game doesn't allow addons to show secure buttons, so the line is greyed out with a reminder to use Ctrl-click.
- **Main Tank** and **Main Assist** can be set from the menu, for anyone including yourself (raids only, for the leader and assistants, out of combat). Compact Raid Frames used Blizzard's raid member menu, which doesn't have them. Setting them is also Blizzard-only, so these lines run Blizzard's own `/maintank` and `/mainassist` commands through a secure button.
- The menu also has: whisper, inspect, achievements, trade, follow, promote to leader/assistant, demote, master looter, uninvite/remove from raid, and for yourself loot method, loot threshold, convert to raid/party and leave party. Raid target icons are on the raid manager panel (the tab on the left edge of the screen).
- Raid frames are registered with **Clique** (`ClickCastFrames`) for players who use it.

### Aura indicators (from Enhanced Raid Frames)

Every raid frame has 9 spots where a small icon can appear: Top-Left, Top, Top-Right, Left, Center, Right, Bottom-Left, Bottom and Bottom-Right. For each spot you choose what to watch for; the icon shows when the unit has that buff or debuff (for example your Renew, or a debuff that needs removing).

**Setting one up:** Options → Improved Raid Frames → **Indicator Options** → pick a position → type into the box on the **Aura Watch List** tab, one entry per line:

- a spell name, e.g. `Renew`
- a spell ID, e.g. `139`
- a debuff type: `magic`, `curse`, `poison` or `disease`, for any debuff of that type
- `dispel`, for debuffs **you** can remove yourself. This only does something on classes that can dispel (priest, paladin, shaman, druid, mage, and a warlock with a Felhunter); on other classes it never shows.

**Example:** put `magic` in Top-Right. On a GM account, target a unit and use `.aura 589` (Shadow Word: Pain, a magic debuff): an icon appears in the top-right corner of that unit's raid frame. `.unaura 589` removes it again.

Each position also has options for how the icon looks and behaves: icon or plain colour, countdown text, stack size, cooldown swipe, glow, colours by time remaining or debuff type, "mine only", "show on me only", "missing only" and tooltips.

All Enhanced Raid Frames features are kept: 9 indicator positions per frame, tracking by aura name, spell ID, debuff type (`magic`, `curse`, `poison`, `disease`) or the `dispel` wildcard; icon or colour display, countdown text, stack size, cooldown swipe, glow, colours by time remaining or debuff type, "mine only", "missing only", tooltips; target markers; stock buff/debuff/dispellable icon toggles; range fade with an optional custom range; background opacity; frame scale; profiles with dual-spec switching, and profile import/export.

Fixed compared to Enhanced Raid Frames:

- The **`dispel`** wildcard works again. It relied on LibDispel, which the 3.3.5a backport doesn't have, so it never matched. Improved Raid Frames checks your spellbook (and your Felhunter's) for dispel spells instead.
- **Mine only** for indicators had an operator precedence bug.
- **Target markers** were placed relative to the health bar while also being shifted up for the power bar, so their positions came out jumbled. They now have three positions (Left, Center, Right on the middle of the frame) plus the horizontal and vertical offsets for fine-tuning; older 9-position settings map to the matching column.
- A watched spell ID could match part of a longer ID (774 also matched 17740).
- Changing an indicator's aura list now shows straight away, instead of at the next buff change.
- Importing a profile no longer re-creates the settings database, which used to stop profile switching from refreshing the frames.

### Heal prediction (from Compact Raid Frames: Heal Extension)

- **Incoming heals** (LibHealComm-4.0), optionally including the next few seconds of heals over time.
- **Absorb shields** (SpecializedAbsorbs-1.0).
- **Heal absorbs** such as Necrotic Strike and Incinerate Flesh (new: the library tracked them, but nothing displayed them).
- Each of these can be turned on or off under **Heal Prediction** in the options. The Heal Extension had no options.
- Fixed: frames now refresh when a healing modifier changes (e.g. Mortal Strike) or a unit disappears.

Other players' heals only show if they run an addon that shares them through LibHealComm-4.0. Shield sizes from other players are estimates.

### Playerbot heals

Playerbots don't run addons, so their heals never show as incoming heals. With the [mod-playerbot-heal-tracker](https://github.com/EvilTactician/mod-playerbot-heal-tracker) server module installed, the server sends them on the bots' behalf, in the standard LibHealComm-4.0 format, so any addon using LibHealComm-4.0 shows them.

Turn on **Show Playerbot Heals** under **Heal Prediction**. The options page shows whether the server module was detected. The option only works on servers that run mod-playerbots together with that module; on any other server, leave it off.

The server keeps one request per player and doesn't know which addon made it. Other addons (such as DragonUI) can ask for the heals too, so Improved Raid Frames never tells the server to stop: turning the option off just stops it asking, and the server forgets the request at logout. If another addon has asked, the heals keep showing everywhere (they are ordinary incoming heals to every addon) until you log out.

### Performance

These improvements are always on.

- **Unit events go only to the frame that needs them.** Compact Raid Frames registered every unit event (health, power, auras, threat, ...) on every frame, and each frame then checked whether the event was for its own unit: in a 40-player raid with pets, up to 80 handler calls per event. Improved Raid Frames delivers each event only to the frame(s) showing that unit.
- **No more permanent per-frame OnUpdate.** Compact Raid Frames kept an OnUpdate script running on every frame on every rendered frame (to check range every 0.5 seconds, and because of a bug that never removed the script). One shared timer now does the range checks, a few frames on each rendered frame (each frame is still checked every 0.5 seconds), so they don't all land in the same rendered frame and cause a regular frame time spike. The health bar fade is only changed when the range result changes.
- **One shared update loop.** Compact Raid Frames switched an OnUpdate script on and off on a frame for every health change. Now one shared loop draws health, power, heal prediction and auras once per rendered frame for the frames that changed, however many events came in. Several aura changes in the same moment are scanned once.
- **Group changes are grouped.** Joining, leaving, swapping groups and going offline come as a burst of events. The frames are now updated once for the whole burst, and only frames that now show a different player (or whose player went on or offline) get a full update. The rest only refresh their role icon.
- **Target changes update two frames.** Compact Raid Frames updated every frame when you changed target. Now only the frames of your old and your new target are updated (plus the main tank target frames).
- **Lighter main tank target frames.** The frames showing the main tanks' and assists' targets did a full update every 0.5 seconds. Now they only refresh health, status text and the selection highlight, unless the tank switched to someone else.
- **The manager panel only counts while it is open.** It recounted the whole raid on every flag change (which happens all the time in a raid), and redid everything after each fight. The counts are now worked out at most once per rendered frame while the panel is open, and once when it opens.
- **One range check instead of two.** Enhanced Raid Frames ran its range check after Compact Raid Frames' own.
- **Each aura is read once.** Compact Raid Frames read every aura three or four times per update (to find it, to decide whether to show it, to draw it, and the debuffs again for the dispel icons), and Enhanced Raid Frames then scanned everything again for its indicators, creating new tables each time. Now the buffs, the debuffs and the debuffs you can dispel are each read once per change, into reused tables, and the stock icons and the indicators all draw from them. A list nothing needs (icons turned off, no indicator watching anything) isn't read at all.
- **Entering or leaving combat doesn't rescan auras.** Only which buffs the stock icons show depends on combat, so the icons are re-sorted from the lists that were already read.
- **One indicator timer** instead of a separate repeating timer for every active indicator. It also spreads its updates over the rendered frames, and only redraws an indicator when its countdown second changes.
- **One heal prediction dispatcher.** The Heal Extension registered 13 library callbacks on every frame, so every heal or shield update called up to 80 handlers. Improved Raid Frames registers them once and finds the frame by GUID.

## Options

Type **`/irf`**, or open **Interface → AddOns → Improved Raid Frames**. Sections: General, Frames, Indicator Options, Target Marker Options, Heal Prediction, Profiles, and Profile Import/Export.

**Frames** holds the raid frames' own settings, which were on Compact Raid Frames' Raid Profiles screen: keep groups together, horizontal groups, sort order, pets, main tank and assist (and whether that section sits to the left of the raid frames or in a row above them, each with their target and target's target in a fixed place), frame size, class colours, power bars, border, aggro highlight, health text and which debuffs show. They belong to the active Improved Raid Frames profile, so they switch with it (and with dual spec). The options button on the raid manager panel opens this section too.

**Profiles:** every character starts with a profile of its own. To use one setup on several characters, open **Profiles** and pick the same profile under *Existing Profiles* on each of them (changes then apply to all of them), or use *Copy From* to start from another character's settings and keep them separate.

## Credits

Improved Raid Frames builds on the work of others, who deserve the credit:

- **Enhanced Raid Frames** by Britt W. Yazel (MIT licence), backported to 3.3.5a by Tsoukie. The aura indicators, target markers, options and much of the code come from it.
- **Compact Raid Frames** by Blizzard, backported to 3.3.5a by Tsoukie. Its raid frames, manager panel and layout code are included in Improved Raid Frames.
- **!!!ClassicAPI** by Tsoukie. The few parts the raid frames need (the dropdown menu code, some textures, button templates, the spell alert glow and the aura visibility list) are included, renamed so they never clash with it.
- **Compact Raid Frames: Heal Extension** by Tsoukie, whose heal prediction this replaces.
- Libraries, each under its own licence: Ace3, LibSharedMedia-3.0, AceGUI-3.0-SharedMediaWidgets, LibDeflate, LibDualSpec-1.0, LibRangeCheck-3.0, LibHealComm-4.0 (Shadowed, xbeeps, Azilroka, Tsoukie), SpecializedAbsorbs-1.0, LibGroupTalents-1.0, LibTalentQuery-1.0 and LibResComm-1.0.

## Licence

MIT, see [LICENSE](LICENSE). The libraries in `Libs` are distributed under their own licences. The raid frame code in `RaidFrames` comes from Compact Raid Frames (Blizzard's user interface code, backported by Tsoukie), and the files in `Compat` and `Media` from !!!ClassicAPI by Tsoukie.
