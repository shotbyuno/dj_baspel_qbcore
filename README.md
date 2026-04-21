# dj_baspel (QBCore)

A DJ booth script for FiveM. Walk up to a booth, hit **E** (or use `ox_target`), and open an `ox_lib` menu to play a YouTube URL, pick from a preset playlist, pause, resume, change volume, or stop. Music is server-synced via [xSound](https://github.com/Xogy/xsound) so everyone in range hears the same thing.

This is a **QBCore** fork of [Baspel's original ESX release](https://github.com/Baspel).

---

## Features

- Multiple DJ booths, configured freely in `config.lua`
- Server-synced music with 3D positional audio (radius configurable per booth)
- YouTube URL input via `ox_lib` input dialog
- Preset playlist with five slots (fully editable)
- Play / pause / resume / stop / volume (0.01 – 1.0)
- Per-booth job restrictions (optional)
- Proximity `[E]` prompt **or** `ox_target` — toggle in config

## Requirements

| Resource | Purpose |
|---|---|
| [qb-core](https://github.com/qbcore-framework/qb-core) | Framework |
| [ox_lib](https://github.com/overextended/ox_lib) | Menu, input dialog, text UI |
| [xsound](https://github.com/Xogy/xsound) | Server-synced audio |
| [ox_target](https://github.com/overextended/ox_target) | *Optional — enable via `Config.ox_target`* |

## Installation

1. Drop this folder into your `resources/` directory (or clone it):
   ```
   cd resources
   git clone https://github.com/YOUR_USERNAME/dj_baspel.git
   ```
2. Make sure the required resources above are already on your server.
3. Add to your `server.cfg`:
   ```
   ensure dj_baspel
   ```
4. Open `config.lua` and set coordinates for your booths.

## Configuration

All settings live in `config.lua`.

- **`Config.Debug`** — prints server-side debug lines when music starts/stops/changes. Turn off for production.
- **`Config.DefaultVolume`** — initial volume when a song starts (0.01 – 1.0).
- **`Config.ox_target`** — `true` to use `ox_target` zones instead of the proximity `[E]` prompt.
- **`Config.Locations`** — the list of booths. For each entry:
  - `name` — unique identifier used by xSound (do not duplicate across booths).
  - `coords` — `vec3` of the booth.
  - `radius` — how far away the music can be heard.
  - `distance` — how close the player must be to open the menu.
  - `onlyJob` — if `true`, only players with the matching `job` can open the menu.
  - `job` — QBCore job name (e.g. `'vanilla'`).
- **`Config.Language`** — all user-facing text.
- **`Config.Playlist`** — five preset songs (name, description, YouTube URL).

## Adding a booth

```lua
{
    onlyJob = false,
    job = 'nil',
    name = 'My New Booth',
    coords = vec3(0.0, 0.0, 0.0),
    radius = 30,
    distance = 2.5,
    isPlaying = false -- leave as false
},
```

## Credits

- **Original script:** [Baspel](https://github.com/Baspel)
- **QBCore conversion & release:** UNO (Dallas RP)

## License

MIT — see [LICENSE](LICENSE). Original copyright is retained.
