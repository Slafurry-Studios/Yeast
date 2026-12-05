# Yeast

Godot 4.x starter template for Slafurry Studios — the Godot counterpart of [Sourdough-Starter](https://github.com/Slafurry-Studios/Sourdough-Starter).

Boot lifecycle, cross-scene systems, reactive menu UI, and itch.io deploy included.

## Tech stack

![Godot](https://img.shields.io/badge/Godot-4.7-478cbf?style=flat-square&logo=godotengine&logoColor=ffffff)
![GDScript](https://img.shields.io/badge/GDScript-000000?style=flat-square&logo=godotengine&logoColor=ffffff)

## Getting started

### Prerequisites

- Godot 4.7+ (see `project.godot`)

### Setup

```bash
git clone https://github.com/Slafurry-Studios/Yeast.git
cd Yeast
```

Open `project.godot` in Godot, then run `Assets/04_Scenes/00_Boot.tscn` (F5) — it boots into `01_MainMenuScene`.

## Layout

```
Assets/
├── 00_Scripts/
│   ├── 00_Core/     — LoadingSystem (autoload)
│   ├── 01_Utils/    — generic helpers
│   ├── 02_Systems/  — Save, Audio, Pause, Input, Localization, Scene (autoloads)
│   ├── 03_UI/       — MenuScreen base + MainMenu
│   └── 04_Game/     — controllers & entities
├── 01_Objects/      — prefabs & data
├── 02_Art/          — sprites
├── 03_Audio/        — music & SFX
├── 04_Scenes/       — 00_Boot + 01_MainMenuScene
└── 05_Settings/     — InputMap, etc.
```

## Systems (autoloads)

| System | Role |
|---|---|
| `LoadingSystem` | Boots all systems in priority order, then loads the main menu scene |
| `SaveSystem` | JSON save/load to `user://saves/` |
| `AudioManager` | Music + SFX players (linear → dB) |
| `PauseManager` | Key-stack pause (multiple holders) |
| `InputManager` | Wraps `Input` / InputMap actions |
| `Localization` | Key → string table per locale |
| `SceneSystem` | Scene loading by path (no hardcoded scene names) |

## Menu

`MenuScreen` base class uses a `CanvasGroup` for fades. `MainMenu` exposes Play / About / Settings / Exit.

## GitHub Workflows

CI/CD covers Google Drive asset sync (`track`/`retrieve`), a **PR compile gate** (`godot-compile`), and Godot builds (Windows and WebGL) deployed to itch.io. Setup (secrets/variables) and usage are documented in [`GITHUB_WORKFLOWS.md`](./GITHUB_WORKFLOWS.md).

## Connect

- [GitHub](https://github.com/Slafurry-Studios)
- [itch.io](https://slafurrystudios.itch.io/)
