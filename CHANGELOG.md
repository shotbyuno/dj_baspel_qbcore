# Changelog

## 1.1.0 — QBCore conversion

- Migrated from ESX to QBCore (`QBCore.Functions.GetPlayerData()` for job checks).
- Fixed undeclared `drawZones` global in `ox_target` zone registration — now explicitly `false`.
- Fixed volume change event: value from `lib.inputDialog` is now properly converted with `tonumber` before being passed to `xSound:setVolume`.
- Updated `fxmanifest.lua` metadata (author, version, repository).

## 1.0.0

- Original ESX release by Baspel.
