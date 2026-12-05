# Yeast

Godot 4.x starter for Slafurry Studios — GameSystem base classes, Drive asset sync, and itch.io deploy included.

<br>
<p align="left">
  <img src="https://img.shields.io/badge/GODOT-ffffff?style=for-the-badge&logo=godotengine&logoColor=000000" />
  <img src="https://img.shields.io/badge/STATUS • IN DEVELOPMENT-000000?style=for-the-badge&logo=git&logoColor=ffffff" />
  <img src="https://img.shields.io/badge/MADE BY SLAFURRY STUDIOS-ffffff?style=for-the-badge&logo=gamepad&logoColor=000000" />
</p>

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

<p align="left">
  <a href="https://github.com/Slafurry-Studios"><img src="https://img.shields.io/badge/GITHUB-ffffff?style=for-the-badge&logo=github&logoColor=000000" /></a>
  <a href="https://www.linkedin.com/company/slafurry-studios/"><img src="https://img.shields.io/badge/LINKEDIN-000000?style=for-the-badge&logo=linkedin&logoColor=ffffff" /></a>
  <a href="https://slafurrystudios.itch.io/"><img src="https://img.shields.io/badge/ITCH.IO-ffffff?style=for-the-badge&logo=itch.io&logoColor=000000" /></a>
</p>
