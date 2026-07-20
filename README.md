# CJS Non-Debug Lua Console

A small Project Zomboid Build 42.19 mod that exposes the game's existing Lua command console without requiring the `-debug` launch option.

The game constructs this console in normal local sessions, but vanilla only handles its toggle binding while debug mode is active. This mod restores that toggle in non-debug sessions and leaves Project Zomboid's own command-execution permission check intact.

## Requirements

- Project Zomboid Build 42.19 or newer
- A local or hosted game where your player is allowed to process UI console commands

## Usage

1. Enable **CJS Non-Debug Lua Console** for the save.
2. Load the game normally, without `-debug`.
3. Press **Toggle Lua Console**. Its default binding is the grave/backtick key (`` ` ``), under **Options -> Key Bindings -> Debug**.
4. Enter one line of Lua and press **Enter**.
5. Press the toggle key again or click the window's close button to hide the console.

For a harmless first check:

```lua
getPlayer():Say("Lua works")
```

## Important behavior

- The console runs commands in the active Project Zomboid Lua environment. Commands can change the running world and save state; make a save backup before experimenting.
- In single-player, commands execute locally.
- In multiplayer, Project Zomboid only processes commands for a co-op host or a role with the `UIManagerProcessCommands` capability. This mod does not bypass that restriction.
- The normal-mode console echoes submitted commands, but `print()` output and most runtime errors remain in `~/Zomboid/console.txt`. Debug mode installs an additional print callback that normal mode does not.
- The vanilla command entry is limited to 256 characters and processes one line at a time.
- When the game is already running with `-debug`, this mod stays out of the way and vanilla owns the console toggle.

## Installation

Use the normal Project Zomboid mod workflow. The installed folder must be a direct child of the game's `Zomboid/mods` directory and must contain the `42/` and lowercase `common/` folders.

## Implementation notes

The mod obtains the existing `UIDebugConsole` through `UIManager.getDebugConsole()`, toggles its visibility, and focuses its command entry. A temporary render-tick listener is active only while the console is open. It watches the raw toggle key so the console can close even while its text entry owns normal keyboard events, and it releases stale text focus if the window's close button is used.

No vanilla files, Java classes, saves, or sandbox settings are patched.

## License

MIT
