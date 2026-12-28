# Festival All Day Long - Add-on for Seasonal Cute Characters

NPCs wear their festival outfits from 6:00 AM to 2:00 AM. [Add-on for Seasonal Cute Characters]

## Requirements

### Mandatory

- [Seasonal Outfits - Slightly Cuter Aesthetic](https://www.nexusmods.com/stardewvalley/mods/5450) - tested with v6.1.4
- [Cross-Mod Compatibility Tokens (CMCT)](https://www.nexusmods.com/stardewvalley/mods/28284) - tested with v1.1.2

### Optional

- [Generic Mod Config Menu (GMCM)](https://www.nexusmods.com/stardewvalley/mods/5098) - tested with v1.16.0
- [Seasonal Outfits - Slightly Cuter Aesthetic for SVE](https://www.nexusmods.com/stardewvalley/mods/5969) - tested with v3.0.0
- [Seasonal Outfits for SVE (Vanilla Style)](https://www.nexusmods.com/stardewvalley/mods/5975) - tested with v2.0.0
- [Seasonal Cute Characters for East Scarp](https://www.nexusmods.com/stardewvalley/mods/16045) - not tested yet
- [Bear Family Custom NPCs - An Add-On for East Scarp](https://www.nexusmods.com/stardewvalley/mods/16197) - not tested yet
- [Seasonal Outfits for Ridgeside Village](https://www.nexusmods.com/stardewvalley/mods/18202) - tested with v1.1.3
- [Drawberry's Seasonal Cute Characters for SBV](https://www.nexusmods.com/stardewvalley/mods/55702) - not tested yet

## Permissions and credits

You are free to do whatever you want with this mod, as long as you credit me as the original author.

Thanks to Poltergeister, AverageFazeFan and everyone who contributed in any way to **Seasonal Cute Characters**. It is such a lovely mod that it feels impossible to play without it.

Thanks to ConcernedApe for creating **Stardew Valley** in the first place - truly one of the best games ever made.

And thanks to everyone reading this; having people check out my mods means a lot to me.

## Description

Ever noticed how NPCs wear their normal seasonal outfits before and after a festival? With this add-on for **Seasonal Cute Characters**, they will wear their festival outfits all day, from 6:00 AM to 2:00 AM! Now they actually realize it's the Egg Festival, Flower Dance, Luau, Dance of the Moonlight Jellies, Stardew Valley Fair, Spirit's Eve, Festival of Ice, or Feast of the Winter Star, and get dressed accordingly as soon as they wake up!

You can also toggle Spirit's Eve separately, in case you don't want Pelican Town turning into a Michael Jackson music video. There is also an option for the aerobics group, if you prefer Jodi doing her household chores all sweaty (no kink-shaming here).

## Installation

1. Unzip the mod folder into _Stardew Valley/Mods_.
2. Run the game using **SMAPI**.

### Settings

- **EnableMod**: If set to `false`, the mod is disabled and Seasonal Cute Characters will work normally.
- **DisableForSpiritsEve**: If set to `true`, NPCs will _not_ wear their Spirit's Eve costumes all day. They will still change their outfits when the festival starts though.
- **EnableAerobics**: If set to `true`, Caroline, Emily, Jodi, Marnie, and Robin will wear their workout outfits all day on aerobics days, not just during class.

### Compatibility

By design, **Festival All Day Long** works with **Seasonal Cute Characters**.

It _should_ also work with the following mods, but since I don't play them, I can't say for sure. All feedback is welcome:
- [Seasonal Outfits - Slightly Cuter Aesthetic for SVE](https://www.nexusmods.com/stardewvalley/mods/5969)
- [Seasonal Outfits for SVE (Vanilla Style)](https://www.nexusmods.com/stardewvalley/mods/5975)
- [Seasonal Cute Characters for East Scarp](https://www.nexusmods.com/stardewvalley/mods/16045)
- [Bear Family Custom NPCs - An Add-On for East Scarp](https://www.nexusmods.com/stardewvalley/mods/16197)
- [Seasonal Outfits for Ridgeside Village](https://www.nexusmods.com/stardewvalley/mods/18202)
- [Drawberry's Seasonal Cute Characters for SBV](https://www.nexusmods.com/stardewvalley/mods/55702)

If you want to make it work for your own custom NPCs, you can copy and edit the included template file by replacing "NPC" with your character's internal name. You'll also have to update content.json.

Compatibility is not guaranteed with mods that alter:

- **Festival dates**: Outfits are triggered based on the vanilla `SEASON` and `DAY_OF_MONTH` tokens.
- **Aerobics days**: Workout outfits only trigger on non-festival Tuesdays (though you can disable this feature in the config).
- **Weather**: Workout outfits only trigger during sunny, windy, or snowy weather, ignoring custom weather IDs (again, this can be disabled in the config).

### Useful links

- [Source code on GitHub](https://github.com/TheVeiler/Festival-All-Day-Long)
- [Nexus Page](https://www.nexusmods.com/stardewvalley/mods/57666)

### Changelog

#### Future updates

- Add support for [Marriageable Candidate Pajamas](https://www.nexusmods.com/stardewvalley/mods/47786)

#### 1.4.1

- Compatibility hotfix with **Slightly Cuter Aesthetic for SVE**
- Compatibility hotfix with **Seasonal Outfits for SVE (Vanilla Style)** (there's a bug with Gunther's portrait left, more investigation needed)
- Compatibility hotfix with **Seasonal Outfits for Ridgeside Village**

#### 1.4.0

- Added support for [Seasonal Outfits for SVE (Vanilla Style)](https://www.nexusmods.com/stardewvalley/mods/5975)
- Added support for [Drawberry's Seasonal Cute Characters for SBV](https://www.nexusmods.com/stardewvalley/mods/55702)
- Added support for [Bear Family Custom NPCs - An Add-On for East Scarp](https://www.nexusmods.com/stardewvalley/mods/16197)

#### 1.3.0

- Added support for [Seasonal Outfits - Slightly Cuter Aesthetic for SVE](https://www.nexusmods.com/stardewvalley/mods/5969)
- Added support for [Seasonal Outfits for Ridgeside Village](https://www.nexusmods.com/stardewvalley/mods/18202)
- Fixed broken file paths for East Scarp characters

#### 1.2.0

- Fixed Shane console warnings (see [Shane.json](./src/assets/Vanilla/Shane.json) for more info)
- Added support for [Seasonal Cute Characters for East Scarp](https://www.nexusmods.com/stardewvalley/mods/16045)

#### 1.1.1

- Refactored code to use `Fields` instead of `Entries`, as recommended by Content Patcher's documentation

#### 1.1.0

- Included Harvey & SVE Claire events that use aerobics outfits (thanks to AverageFazeFan)
- Refactored code to follow the DRY principle

#### 1.0.2

- Added `UpdateKeys` to manifest so SMAPI can detect updates

#### 1.0.1

- Added template files for custom user additions

#### 1.0.0

- Initial release
