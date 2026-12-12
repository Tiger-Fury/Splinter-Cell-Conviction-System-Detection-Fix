# Splinter Cell Conviction System Detection Fix

![Splinter Cell Conviction artwork](conviction.png)

A small 32-bit replacement for the original `systemdetection.dll`. It exposes the two functions the game expects and returns no validation data, bypassing the legacy hardware scan. This fixes the startup crash and repeated missing-DLL prompts on the Steam \ Connect installation. Other installations have not been tested.

## Install

1. Close the game.
2. Open the game's `src\system` folder, next to `conviction_game.exe`.
3. Keep a backup of the original `systemdetection.dll`. If you already renamed it to get the game to launch, keep that renamed copy.
4. Extract the release ZIP and copy `systemdetection.dll` into `src\system`.
5. Launch the game normally.

To uninstall, remove the replacement and put the original DLL back under its original name. To return to the missing-DLL workaround, leave the original backup renamed.

## Build

From an x86 Visual Studio Developer Command Prompt, run `build.bat`. The DLL has no runtime dependencies. The release includes only the replacement and this README.
