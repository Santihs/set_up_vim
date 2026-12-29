# set_up_vim

Neovim (LazyVim) setup for Debian and Windows, with C# / .NET support.

## Versions

Checked on Debian 13, 2026-12-29.

| Tool | Version | Minimum |
|---|---|---|
| Neovim | 0.13.0 | 0.12.0 (`roslyn.nvim`, `nvim-treesitter`) |
| LazyVim | 16.1.0 | |
| .NET SDK | 10.0.405 | 10 |
| roslyn-language-server | 5.13.0 (prerelease) | |
| tree-sitter-cli | 0.27.3 | 0.26.1 |
| Node | 24 | |
| Git | 2.47.3 | 2.19 |

Plugin versions are pinned in `lazyvim-santihs/lazy-lock.json`. Windows steps below are **not tested yet**.

LunarVim (`lvim`, `lvimv2.0`) is no longer used.

## Repo layout

| Path | What | Status |
|---|---|---|
| `lazyvim-santihs/` | Neovim config | **current** |
| `.ideavimrc` | IdeaVim | current |
| `.zshrc` | Zsh (Linux) | current |
| `oh-my-posh/` | PowerShell prompt and aliases (Windows) | current |
| `warp/` | Warp theme, `install.sh` / `install.ps1` | current |
| `copy.sh`, `copy.ps1` | machine to repo | current |
| `lazyvim/`, `nvim/`, `nvim_santihs/`, `lvim/`, `lvimv2.0/` | older setups | legacy, reference only |

## Install: Debian 13

```bash
sudo apt-get update
sudo apt-get install -y git curl tar unzip build-essential ripgrep fd-find fzf

# .NET 10 SDK
wget https://packages.microsoft.com/config/debian/13/packages-microsoft-prod.deb -O packages-microsoft-prod.deb
sudo dpkg -i packages-microsoft-prod.deb
rm packages-microsoft-prod.deb
sudo apt-get update && sudo apt-get install -y dotnet-sdk-10.0

# Neovim (the apt package is too old)
curl -LO https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-linux-x86_64.tar.gz
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

Install Node 24 with [nvm](https://github.com/nvm-sh/nvm) and a [Nerd Font](https://www.nerdfonts.com/).

Config:

```bash
[ -d ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak
cp -r lazyvim-santihs ~/.config/nvim
```

## Install: Windows

```powershell
winget install Neovim.Neovim
winget install Git.Git
winget install Microsoft.DotNet.SDK.10
winget install OpenJS.NodeJS.LTS
winget install BurntSushi.ripgrep.MSVC
winget install sharkdp.fd
winget install junegunn.fzf
winget install Microsoft.VisualStudio.2022.BuildTools   # C compiler: add "Desktop development with C++"
```

Config (from the repo folder):

```powershell
if (Test-Path $env:LOCALAPPDATA\nvim) { Rename-Item $env:LOCALAPPDATA\nvim nvim.bak }
Copy-Item .\lazyvim-santihs $env:LOCALAPPDATA\nvim -Recurse
```

Prompt and aliases: see [oh-my-posh/README.md](oh-my-posh/README.md).

## After install (both)

```bash
dotnet tool install -g roslyn-language-server --prerelease
```

Open `nvim` and wait for plugins to install. Then:

- `:checkhealth` to find missing tools
- `:MasonInstall tree-sitter-cli` if it reports an old `tree-sitter-cli`

## C# / .NET

`lua/plugins/csharp.lua` uses [roslyn.nvim](https://github.com/seblyng/roslyn.nvim). Open a `.cs` file inside a project (`.csproj` or `.sln`) and wait for "Roslyn project initialization complete".

| Key | Action |
|---|---|
| `gd` | go to definition |
| `K` | docs |
| `<leader>ca` | code actions |
| `<F2>` | rename |

## Update

- Plugins: `:Lazy update`
- Language server: `dotnet tool update -g roslyn-language-server --prerelease`
- Save to repo: `./copy.sh` (Linux) or `.\copy.ps1` (Windows), review `git diff`, commit

`copy.sh` also copies `~/.zshrc`: check the diff for secrets before committing.
