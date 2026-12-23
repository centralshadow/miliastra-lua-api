# Change Log

All notable changes to the "miliastra-lua-api" extension will be documented in this file.

Check [Keep a Changelog](http://keepachangelog.com/) for recommendations on how to structure this file.

## [Unreleased]

## [0.2.1] - 2026-12-23

### Changed

- Updated the extension icon to the new Miliastra artwork (512×512 PNG, under the 1024 KB marketplace limit).

## [0.2.0] - 2026-12-23

### Added

- MIT license (`LICENSE`) and `license` metadata.
- Reproducible generator scripts under `scripts/` (`parse_api.py`, `gen_library.py`, `gen_readme.py`).
- Repository metadata (`repository`, `homepage`, `bugs`, `author`) and project links to [centralshadow/miliastra-lua-api](https://github.com/centralshadow/miliastra-lua-api).
- Project-specific development documentation (`DEVELOPMENT.md`).

### Changed

- Updated the display name and user-facing branding to `Miliastra Lua API` / `Miliastra Lua`.
  - Retained the extension package ID `genshin-ugc-lua-api` and `genshinUgc` command/setting IDs for overwrite publishing and backward compatibility.
  - Updated the output channel and notification prefix to `Miliastra Lua`.
- Synchronized API definitions with the official Client UI Control API documentation updated on 2026-11-11:
  - Added `Enum.ParamType.PlayerCredential` and `Enum.ParamType.PlayerCredentialList` (27 enum types / 396 enum values in total).
  - Corrected `OnUpdate` and `OnLevelUpdate` parameter/return data.
  - Added the missing `debug.traceback` LuaCATS declaration and standardized client UI control methods, fields and return types.
  - Regenerated `data/api.json`, `library/ugc_api.lua` and `README.md`.

[Unreleased]: https://github.com/centralshadow/miliastra-lua-api/compare/v0.2.1...HEAD
[0.2.1]: https://github.com/centralshadow/miliastra-lua-api/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/centralshadow/miliastra-lua-api/releases/tag/v0.2.0
