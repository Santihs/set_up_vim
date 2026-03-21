# Oh My Posh — Windows Setup with Shell Aliases

Migrated from Oh My Zsh plugins: `git`, `docker`, `docker-compose`, `npm`, `yarn`, `vscode`, `dotnet`.

---

## What is Oh My Posh?

Oh My Posh is a **prompt theme engine only** — it styles your terminal prompt.
It does **not** manage plugins or aliases like Oh My Zsh does.
Aliases live in your PowerShell `$PROFILE` file.

---

## 1. Install Oh My Posh

```powershell
winget install JanDeDobbeleer.OhMyPosh -s winget
```

Install a Nerd Font (required for icons):

```powershell
oh-my-posh font install
```

Pick one (e.g. `CascadiaCode`, `JetBrainsMono`, `Meslo`).
Then set it in Windows Terminal: Settings → Profile → Appearance → Font face.

---

## 2. Create / Open your PowerShell Profile

```powershell
# Check if profile exists
Test-Path $PROFILE

# Create it if it doesn't
New-Item -Path $PROFILE -ItemType File -Force

# Open it
notepad $PROFILE
# or in VS Code:
code $PROFILE
```

---

## 3. Add Oh My Posh to your Profile

Add this line to `$PROFILE` (swap the theme name to your preference):

```powershell
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\jandedobbeleer.omp.json" | Invoke-Expression
```

Browse themes:

```powershell
Get-PoshThemes
```

---

## 4. Load the Aliases

Copy `aliases.ps1` to a permanent location, e.g.:

```
C:\Users\<you>\Documents\PowerShell\aliases.ps1
```

Then add this line to your `$PROFILE` (after the Oh My Posh init line):

```powershell
. "$env:USERPROFILE\Documents\PowerShell\aliases.ps1"
```

Or simply copy-paste the contents of `aliases.ps1` directly into `$PROFILE`.

---

## 5. Reload your Profile

```powershell
. $PROFILE
```

---

## Aliases included

### Git (`g`, `gst`, `ga`, `gcmsg`, `gco`, `gp`, `gl`, ...)

| Alias   | Command                                      |
|---------|----------------------------------------------|
| `gst`   | `git status`                                 |
| `gss`   | `git status --short`                         |
| `ga`    | `git add <args>`                             |
| `gaa`   | `git add --all`                              |
| `gcmsg` | `git commit --message <msg>`                 |
| `gcam`  | `git commit --all --message <msg>`           |
| `gco`   | `git checkout <args>`                        |
| `gcb`   | `git checkout -b <branch>`                   |
| `gcm`   | `git checkout main` (auto-detects main/master/trunk) |
| `gp`    | `git push`                                   |
| `gpf`   | `git push --force-with-lease`                |
| `gpsup` | `git push --set-upstream origin <current>`   |
| `ggpush`| `git push origin <current branch>`          |
| `gl`    | `git pull`                                   |
| `ggpull`| `git pull origin <current branch>`          |
| `gd`    | `git diff`                                   |
| `glog`  | `git log --oneline --decorate --graph`       |
| `gsta`  | `git stash push`                             |
| `gstp`  | `git stash pop`                              |
| `grb`   | `git rebase <args>`                          |
| `grbi`  | `git rebase --interactive <args>`            |
| `grhh`  | `git reset --hard`                           |

> See `aliases.ps1` for the full list (~80 git aliases).

### Docker Compose (`dc*`)

| Alias    | Command                       |
|----------|-------------------------------|
| `dcup`   | `docker compose up`           |
| `dcupd`  | `docker compose up -d`        |
| `dcupdb` | `docker compose up -d --build`|
| `dcdn`   | `docker compose down <args>` (e.g. `dcdn -v`) |
| `dclf`   | `docker compose logs -f`      |
| `dce`    | `docker compose exec <args>`  |
| `dcb`    | `docker compose build`        |
| `dcr`    | `docker compose run <args>`   |
| `dcrestart` | `docker compose restart`   |

### Docker (`d*`)

| Alias   | Command                        |
|---------|--------------------------------|
| `dps`   | `docker ps`                    |
| `dpsa`  | `docker ps -a`                 |
| `dpu`   | `docker pull <args>`           |
| `dils`  | `docker image ls`              |
| `drun`  | `docker container run <args>`  |
| `drit`  | `docker container run -it`     |
| `drm`   | `docker container rm <args>`   |
| `dxcit` | `docker container exec -it`    |
| `dsprune` | `docker system prune`        |

### npm (`npm*`)

| Alias   | Command              |
|---------|----------------------|
| `npmrd` | `npm run dev`        |
| `npmrb` | `npm run build`      |
| `npmt`  | `npm test`           |
| `npmst` | `npm start`          |
| `npmD`  | `npm i -D <pkg>`     |
| `npmS`  | `npm i -S <pkg>`     |
| `npmR`  | `npm run <script>`   |

### Yarn (`y*`)

| Alias | Command                  |
|-------|--------------------------|
| `yd`  | `yarn dev`               |
| `yb`  | `yarn build`             |
| `yt`  | `yarn test`              |
| `yin` | `yarn install`           |
| `ya`  | `yarn add <pkg>`         |
| `yad` | `yarn add --dev <pkg>`   |
| `yrm` | `yarn remove <pkg>`      |

### VS Code (`vsc*`)

| Alias  | Command                         |
|--------|---------------------------------|
| `vsc`  | `code .` (or `code <path>`)     |
| `vscie`| `code --install-extension <id>` |
| `vscn` | `code --new-window`             |
| `vscd` | `code --diff <f1> <f2>`         |

### .NET (`d*`)

| Alias    | Command           |
|----------|-------------------|
| `db`     | `dotnet build`    |
| `dotrun` | `dotnet run`      |
| `dt`     | `dotnet test`     |
| `dw`     | `dotnet watch`    |
| `dres`   | `dotnet restore`  |
| `dn`     | `dotnet new`      |

> **Note:** `dr` is not used to avoid collision between `docker container run` and `dotnet run`.
> Use `drun` for docker run and `dotrun` for dotnet run.

---

## Recommended extras for PowerShell (replaces zsh-autosuggestions / zsh-syntax-highlighting)

```powershell
# Install once
Install-Module PSReadLine -Force
Install-Module Terminal-Icons -Repository PSGallery

# Add to $PROFILE
Import-Module Terminal-Icons
Set-PSReadLineOption -PredictionSource History         # history-based suggestions
Set-PSReadLineOption -PredictionViewStyle ListView     # inline or list view
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
```

---

## Profile file locations

| Shell        | Profile path                                                         |
|--------------|----------------------------------------------------------------------|
| PowerShell 7 | `C:\Users\<you>\Documents\PowerShell\Microsoft.PowerShell_profile.ps1` |
| PowerShell 5 | `C:\Users\<you>\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1` |
