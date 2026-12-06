# LCPP–RAGE Map Fix v0.4

Community workaround for the transparent Liberty City pause-menu map when RAGE Plugin Hook is loaded in GTA V Legacy. The map blips remain visible, but roads and land disappear. This is an unofficial, experimental single-player plugin, developed and tested collaboratively by a player and ChatGPT.

## Tested setup (one installation)
- GTA V Legacy 1.0.3889.0 (Steam)
- RAGE Plugin Hook 1.131.1424.17745
- Liberty City Preservation Project
- World Travel ASI 1.2.2 (updated fork by Splatcrafter), with WorldTravelPatches.asi
- Los Santos RED 1.0.0.562, with LCPP configurations

The v0.4 plugin restored the map and minimap with LSR active, survived a Liberty City → Los Santos → Liberty City test, and worked after enabling automatic plugin loading. This does not establish compatibility with other builds, other addon maps, or long sessions.

## Build and install
1. Download this repository using **Code → Download ZIP**, then extract it. RAGE Plugin Hook's SDK must be present in your GTA V Legacy folder at `SDK\RagePluginHookSDK.dll`. The Windows .NET Framework C# compiler is required.
2. Open Windows PowerShell in the extracted folder. Run `powershell.exe -NoProfile -File .\Build.ps1` and enter the full GTA V Legacy directory when prompted. If execution policy prevents running the script, review the script and use your normal trusted local-script procedure rather than changing machine-wide policy.
3. The script creates `LCPPMapFix04.dll` beside itself. It embeds the local path of `WorldTravel.log`, so rebuild if you move the game. The game itself is not modified by the build script.
4. Close GTA V completely. Copy the generated DLL into the game's `Plugins` directory. Set RAGE Plugin Hook to load it at startup, alongside LSR if installed. Alternatively load it via the F4 console: `LoadPlugin "LCPPMapFix04.dll"`.
5. Enter story mode, travel to Liberty City and open the pause map. Test Los Santos too. Do not use in GTA Online.
6. To remove, close the game, remove the plugin from startup and remove the DLL from `Plugins`. No replacement of game archives is needed.

## Technical details and limitations
The workaround repeats three native calls while World Travel's log indicates Liberty City is active. The key tested change was setting `ShouldTickInPauseMenu=true`. The plugin polls the log once per second and stops issuing the calls outside Liberty City. Its detection depends on the exact log messages and logging being enabled. It does not determine the internal root cause of RPH's interaction with World Travel, and does not modify RPH's binary.

This is a source release, not a precompiled binary. The C# logic is the tested v0.4 logic; the only distribution adaptation is substituting the local log path at build time. The portable build script has not been run on Windows in this chat environment. Review source before using. Report failures in the repository's Issues section with versions and the `[LCPP04]` lines from RagePluginHook.log (remove personal paths).

Related reports:
- https://www.lcpdfr.com/forums/topic/149052-rph-addon-pause-menu-maps/
- https://www.lcpdfr.com/downloads/gta5mods/scripts/36665-los-santos-red/page/25/
- https://github.com/Splatcrafter/worldTravelASI
