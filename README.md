# set_up_vim

![Neovim](https://img.shields.io/badge/Neovim-0.13.0-57A143?style=flat-square&logo=neovim&logoColor=white)
![LazyVim](https://img.shields.io/badge/LazyVim-16.1.0-2e7de9?style=flat-square)
![Node](https://img.shields.io/badge/Node-26-5FA04E?style=flat-square&logo=nodedotjs&logoColor=white)
![.NET](https://img.shields.io/badge/.NET-10-512BD4?style=flat-square&logo=dotnet&logoColor=white)
![Platforms](https://img.shields.io/badge/platforms-Debian%20%7C%20Windows-555?style=flat-square)

My editor and terminal setup for Debian and Windows: Neovim (LazyVim), IdeaVim, Zsh, PowerShell prompt and Warp theme.

Language support in Neovim: TypeScript/JavaScript, JSON, Lua and C#.

## Versions

Checked on Debian 13, 2026-12-29.

| Tool | Version | Minimum |
|---|---|---|
| Neovim | 0.13.0 | 0.12.0 (`roslyn.nvim`, `nvim-treesitter`) |
| LazyVim | 16.1.0 | |
| Git | 2.47.3 | 2.19 |
| Node (with npm) | 26 | |
| tree-sitter-cli | 0.27.3 | 0.26.1 |
| .NET SDK (C# only) | 10.0.405 | 10 |
| roslyn-language-server (C# only) | 5.13.0 (prerelease) | |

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

# Neovim (the apt package is too old)
curl -LO https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-linux-x86_64.tar.gz
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

Install Node 26 with [nvm](https://github.com/nvm-sh/nvm) and a [Nerd Font](https://www.nerdfonts.com/).

Config:

```bash
[ -d ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak
cp -r lazyvim-santihs ~/.config/nvim
```

## Install: Windows

```powershell
winget install Neovim.Neovim
winget install Git.Git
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

Open `nvim` and wait for plugins to install. Then:

- `:checkhealth` to find missing tools
- `:MasonInstall tree-sitter-cli` if it reports an old `tree-sitter-cli`

## Languages

| Language | Server | Installed by |
|---|---|---|
| TypeScript, JavaScript | `vtsls` | Mason, automatic (needs npm) |
| JSON | `json-lsp` | Mason, automatic (needs npm) |
| Lua | `lua_ls` | Mason, automatic |
| C# | [roslyn.nvim](https://github.com/seblyng/roslyn.nvim) | manual, below |

Common keys: `gd` definition, `K` docs, `<leader>ca` code actions, `<F2>` rename.

### C# (optional)

Install the .NET 10 SDK.

Debian 13:

```bash
wget https://packages.microsoft.com/config/debian/13/packages-microsoft-prod.deb -O packages-microsoft-prod.deb
sudo dpkg -i packages-microsoft-prod.deb
rm packages-microsoft-prod.deb
sudo apt-get update && sudo apt-get install -y dotnet-sdk-10.0
```

Windows: `winget install Microsoft.DotNet.SDK.10`

Then, on both:

```bash
dotnet tool install -g roslyn-language-server --prerelease
```

Open a `.cs` file inside a project (`.csproj` or `.sln`) and wait for "Roslyn project initialization complete".

## Update

- Plugins: `:Lazy update`
- C# server: `dotnet tool update -g roslyn-language-server --prerelease`
- Save to repo: `./copy.sh` (Linux) or `.\copy.ps1` (Windows), review `git diff`, commit

`copy.sh` also copies `~/.zshrc`: check the diff for secrets before committing.
