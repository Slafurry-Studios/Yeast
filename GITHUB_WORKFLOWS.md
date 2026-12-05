# GitHub Workflows (Yeast)

CI/CD lives in [`.github/workflows/`](./.github/workflows/). Four workflows are available:

| Workflow | File | Trigger | What it does |
|---|---|---|---|
| Godot Compile | `godot-compile.yml` | **Pull requests** (paths: `Assets/`, `project.godot`) | Headless import gate — fails the PR on script/parse errors |
| Track Drive Changes | `track.yml` | Daily at 07:00 WITA (cron `0 23 * * *`) + manual | Scans Google Drive sprite/audio folders, updates `state/` manifests on `main` (`[skip ci]`) |
| Retrieve New Drive Files | `retrieve.yml` | Manual only | Downloads new Drive files into `Assets/02_Art` and `Assets/03_Audio`; commits state → `main` immediately; assets → disposable `chore/asset` PR → `main` |
| Build and Deploy to itch.io | `godot-itchio-deploy.yml` | Manual only | Builds Windows/WebGL with Godot, pushes to itch.io via butler |

## Setup (repository secrets & variables)

All configuration under **Settings → Secrets and variables → Actions**. Nothing hardcoded.

**Secrets:**

| Secret | Used by | Purpose |
|---|---|---|
| `GOOGLE_SERVICE_ACCOUNT_JSON_B64` | track, retrieve | Base64 Google service-account JSON |
| `GEMINI_API_KEY` | track, retrieve | Gemini API key |
| `DISCORD_WEBHOOK_URL` | track, retrieve | Asset-sync notifications |
| `DISCORD_WEBHOOK_URL_DEPLOY` | deploy | Build/deploy announcements |
| `BUTLER_API_KEY` | deploy | itch.io butler API key |
| `PR_PAT` | retrieve | Optional PAT for asset PR |

**Variables:**

| Variable | Used by | Default | Purpose |
|---|---|---|---|
| `DRIVE_SPRITE_FOLDER_ID` | track, retrieve | — | Google Drive folder ID for sprites |
| `DRIVE_AUDIO_FOLDER_ID` | track, retrieve | — | Google Drive folder ID for audio |
| `GEMINI_MODEL` | track, retrieve | `gemini-2.5-flash` | Gemini model ID |
| `GEMINI_PERSONA` | track, retrieve | — | Persona prompt |
| `GEMINI_LANGUAGE` | deploy | *(empty)* | Announcement language |
| `BOT_GIT_USERNAME` / `BOT_GIT_EMAIL` | track, retrieve | `Kozeki Ui` / bot noreply | Commit author |
| `ITCH_USERNAME` | deploy | — | itch.io username |
| `ITCH_GAME` | deploy | — | itch.io game slug |
| `GAME_DISPLAY_NAME` | deploy | `Yeast` | Title for Discord posts |
| `GODOT_VERSION` | compile, deploy | `4.7.2` | Godot version |

## Notes

- Deploy requires `export_presets.cfg` (already committed) with presets `Windows Desktop` and `Web`.
- Godot export templates are installed automatically by `chickensoft-games/setup-godot`.
- `export_presets.cfg` paths point to `build/Windows/` and `build/WebGL/`.
