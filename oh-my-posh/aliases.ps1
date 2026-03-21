# ============================================================
# PowerShell Aliases — migrated from Oh My Zsh plugins
# Plugins: git, docker, docker-compose, npm, yarn, pnpm, vscode, dotnet
#
# HOW TO USE:
#   Add this line to your $PROFILE:
#   . "$env:USERPROFILE\oh-my-posh\aliases.ps1"
#   (or copy-paste the contents directly into $PROFILE)
# ============================================================


# ── Helper: clear screen ─────────────────────────────────────
Set-Alias cl Clear-Host
function ll   { Get-ChildItem -Force $args }
function llt  { Get-ChildItem -Force $args | Sort-Object LastWriteTime -Descending }


# ============================================================
# GIT — from ohmyzsh/plugins/git
# ============================================================

# Helper functions (used internally by some aliases)
function __git_current_branch {
    git rev-parse --abbrev-ref HEAD 2>$null
}

function __git_main_branch {
    foreach ($b in @('main','trunk','mainline','default','stable','master')) {
        if (git show-ref -q --verify "refs/heads/$b" 2>$null) { return $b }
    }
    return 'master'
}

function __git_develop_branch {
    foreach ($b in @('dev','devel','develop','development')) {
        if (git show-ref -q --verify "refs/heads/$b" 2>$null) { return $b }
    }
    return 'develop'
}

# Basic
function g     { git @args }

# Add
function ga    { git add @args }
function gaa   { git add --all }
function gapa  { git add --patch }
function gau   { git add --update }
function gav   { git add --verbose }

# Branch
function gb    { git branch @args }
function gba   { git branch --all }
function gbd   { git branch --delete @args }
function gbD   { git branch --delete --force @args }
function gbm   { git branch --move @args }
function gbnm  { git branch --no-merged }
function gbr   { git branch --remote }

# Checkout / Switch
function gco   { git checkout @args }
function gcb   { git checkout -b @args }
function gcB   { git checkout -B @args }
function gcm   { git checkout (& __git_main_branch) }
function gcd   { git checkout (& __git_develop_branch) }
function gsw   { git switch @args }
function gswc  { git switch --create @args }
function gswm  { git switch (& __git_main_branch) }
function gswd  { git switch (& __git_develop_branch) }

# Commit
function gc    { git commit --verbose @args }
function gca   { git commit --verbose --all @args }
function gcaf  { git commit --verbose --all --amend }         # gca! -> gcaf
function gcanf { git commit --verbose --all --no-edit --amend } # gcan! -> gcanf
function gcnf  { git commit --verbose --no-edit --amend }     # gcn! -> gcnf
function gcmsg { git commit --message @args }
function gcam  { git commit --all --message @args }
function gcsm  { git commit --signoff --message @args }
function gcfu  { git commit --fixup @args }

# Diff
function gd    { git diff @args }
function gdca  { git diff --cached @args }
function gds   { git diff --staged @args }
function gdw   { git diff --word-diff @args }
function gdcw  { git diff --cached --word-diff }
function gdup  { git diff '@{upstream}' }

# Fetch
function gf    { git fetch @args }
function gfa   { git fetch --all --tags --prune }
function gfo   { git fetch origin }

# Log
function glog  { git log --oneline --decorate --graph }
function gloga { git log --oneline --decorate --graph --all }
function glo   { git log --oneline --decorate }
function glg   { git log --stat }
function glgp  { git log --stat --patch }
function glgg  { git log --graph }
function glgga { git log --graph --decorate --all }
function glgm  { git log --graph --max-count=10 }
function glol  { git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset" }
function glola { git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset" --all }
function glods { git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset" --date=short }
function gwch  { git log --patch --abbrev-commit --pretty=medium --raw }

# Merge
function gm    { git merge @args }
function gma   { git merge --abort }
function gmc   { git merge --continue }
function gms   { git merge --squash @args }
function gmff  { git merge --ff-only @args }
function gmom  { git merge "origin/$(& __git_main_branch)" }
function gmum  { git merge "upstream/$(& __git_main_branch)" }

# Pull
function gl    { git pull }
function gpr   { git pull --rebase @args }
function gpra  { git pull --rebase --autostash }
function gprom { git pull --rebase "origin/$(& __git_main_branch)" }
function gprum { git pull --rebase "upstream/$(& __git_main_branch)" }
function ggpull { git pull origin (& __git_current_branch) }

# Push
function gp    { git push @args }
function gpd   { git push --dry-run }
function gpf   { git push --force-with-lease }
function gpff  { git push --force }                           # gpf! -> gpff
function gpsup { git push --set-upstream origin (& __git_current_branch) }
function gpv   { git push --verbose }
function ggpush { git push origin (& __git_current_branch) }
function gpod  { git push origin --delete @args }

# Rebase
function grb   { git rebase @args }
function grba  { git rebase --abort }
function grbc  { git rebase --continue }
function grbi  { git rebase --interactive @args }
function grbo  { git rebase --onto @args }
function grbs  { git rebase --skip }
function grbm  { git rebase (& __git_main_branch) }
function grbom { git rebase "origin/$(& __git_main_branch)" }

# Remote
function gr    { git remote @args }
function grv   { git remote --verbose }
function gra   { git remote add @args }
function grrm  { git remote remove @args }
function grmv  { git remote rename @args }
function grset { git remote set-url @args }
function grup  { git remote update }

# Reset / Restore
function grh   { git reset @args }
function grhh  { git reset --hard @args }
function grhs  { git reset --soft @args }
function groh  { git reset "origin/$(& __git_current_branch)" --hard }
function grs   { git restore @args }
function grss  { git restore --source @args }
function grst  { git restore --staged @args }
function gwipe { git reset --hard; git clean --force -df }

# Revert
function grev  { git revert @args }
function greva { git revert --abort }
function grevc { git revert --continue }

# Show
function gsh   { git show @args }
function gss   { git status --short }
function gsb   { git status --short --branch }
function gst   { git status }

# Stash
function gsta  { git stash push @args }
function gstaa { git stash apply @args }
function gstc  { git stash clear }
function gstd  { git stash drop @args }
function gstl  { git stash list }
function gstp  { git stash pop }
function gsts  { git stash show --patch }
function gstall { git stash --all }
function gstu  { git stash push --include-untracked }

# Tags
function gta   { git tag --annotate @args }
function gts   { git tag --sign @args }
function gtv   { git tag | Sort-Object }

# Misc
function gcount { git shortlog --summary --numbered }
function gclean { git clean --interactive -d }
function gcl   { git clone --recurse-submodules @args }
function grf   { git reflog }
function grm   { git rm @args }
function grmc  { git rm --cached @args }
function gignore   { git update-index --assume-unchanged @args }
function gunignore { git update-index --no-assume-unchanged @args }
function gignored  { git ls-files -v | Select-String "^[a-z]" }
function gwt   { git worktree @args }
function gwta  { git worktree add @args }
function gwtls { git worktree list }
function gwtmv { git worktree move @args }
function gwtrm { git worktree remove @args }

# Rename branch locally + remote
function grename {
    param($old, $new)
    if (-not $old -or -not $new) { Write-Host "Usage: grename <old_branch> <new_branch>"; return }
    git branch -m $old $new
    if (git push origin ":$old") { git push --set-upstream origin $new }
}


# ============================================================
# DOCKER COMPOSE — from ohmyzsh/plugins/docker-compose
# ============================================================

function dco    { docker compose @args }
function dcb    { docker compose build @args }
function dce    { docker compose exec @args }
function dcps   { docker compose ps @args }
function dcrestart { docker compose restart @args }
function dcrm   { docker compose rm @args }
function dcr    { docker compose run @args }
function dcstop { docker compose stop @args }
function dcup   { docker compose up @args }
function dcupb  { docker compose up --build @args }
function dcupd  { docker compose up -d @args }
function dcupdb { docker compose up -d --build @args }
function dcdn   { docker compose down @args }       # dcdn -v works
function dcl    { docker compose logs @args }
function dclf   { docker compose logs -f @args }
function dclF   { docker compose logs -f --tail 0 @args }
function dcpull { docker compose pull @args }
function dcstart { docker compose start @args }
function dck    { docker compose kill @args }


# ============================================================
# DOCKER — from ohmyzsh/plugins/docker
# ============================================================

function dbl    { docker build @args }
function dcin   { docker container inspect @args }
function dcls   { docker container ls @args }
function dclsa  { docker container ls -a }
function dcprune { docker container prune }
function dib    { docker image build @args }
function dii    { docker image inspect @args }
function dils   { docker image ls }
function dipu   { docker image push @args }
function dipru  { docker image prune -a }
function dirm   { docker image rm @args }
function dit    { docker image tag @args }
function dlo    { docker container logs @args }
function dnc    { docker network create @args }
function dncn   { docker network connect @args }
function dndcn  { docker network disconnect @args }
function dni    { docker network inspect @args }
function dnls   { docker network ls }
function dnprune { docker network prune }
function dnrm   { docker network rm @args }
function dpo    { docker container port @args }
function dps    { docker ps }
function dpsa   { docker ps -a }
function dpu    { docker pull @args }
function drit   { docker container run -it @args }
function drm    { docker container rm @args }
function drmf   { docker container rm -f @args }   # drm! -> drmf
function dsprune { docker system prune }
function dst    { docker container start @args }
function drs    { docker container restart @args }
function dsta   { docker stop $(docker ps -q) }
function dstp   { docker container stop @args }
function dsts   { docker stats }
function dtop   { docker top @args }
function dvi    { docker volume inspect @args }
function dvls   { docker volume ls }
function dvprune { docker volume prune }
function dxc    { docker container exec @args }
function dxcit  { docker container exec -it @args }

# NOTE: `dr` conflicts between docker-compose run (dcr) and docker container run.
# Using `drun` here to avoid ambiguity.
function drun   { docker container run @args }


# ============================================================
# NPM — from ohmyzsh/plugins/npm
# ============================================================

function npmg   { npm i -g @args }
function npmS   { npm i -S @args }
function npmD   { npm i -D @args }
function npmF   { npm i -f @args }
function npmO   { npm outdated }
function npmU   { npm update @args }
function npmV   { npm -v }
function npmL   { npm list @args }
function npmL0  { npm ls --depth=0 }
function npmst  { npm start }
function npmt   { npm test }
function npmR   { npm run @args }
function npmP   { npm publish }
function npmI   { npm init @args }
function npmi   { npm info @args }
function npmSe  { npm search @args }
function npmrd  { npm run dev }
function npmrb  { npm run build }


# ============================================================
# YARN — from ohmyzsh/plugins/yarn
# ============================================================

function y      { yarn @args }
function ya     { yarn add @args }
function yad    { yarn add --dev @args }
function yap    { yarn add --peer @args }
function yb     { yarn build }
function ycc    { yarn cache clean }
function yd     { yarn dev }
function yf     { yarn format }
function yh     { yarn help }
function yi     { yarn init @args }
function yin    { yarn install }
function yln    { yarn lint }
function ylnf   { yarn lint --fix }
function yp     { yarn pack }
function yrm    { yarn remove @args }
function yrun   { yarn run @args }
function ys     { yarn serve }
function yst    { yarn start }
function yt     { yarn test }
function ytc    { yarn test --coverage }
function yui    { yarn upgrade-interactive @args }
function yuil   { yarn upgrade-interactive --latest }
function yup    { yarn upgrade @args }
function yv     { yarn version }
function yw     { yarn workspace @args }
function yws    { yarn workspaces @args }
function yy     { yarn why @args }
function yii    { yarn install --frozen-lockfile }
function yifl   { yarn install --frozen-lockfile }
function yga    { yarn global add @args }
function ygls   { yarn global list }
function ygrm   { yarn global remove @args }
function ygu    { yarn global upgrade }
function yls    { yarn list @args }
function yout   { yarn outdated }
function yuca   { yarn global upgrade; yarn cache clean }


# ============================================================
# VSCODE — from ohmyzsh/plugins/vscode
# ============================================================

function vsc    { if ($args.Count) { code @args } else { code . } }
function vsca   { code --add @args }
function vscd   { code --diff @args }
function vscg   { code --goto @args }
function vscn   { code --new-window @args }
function vscr   { code --reuse-window @args }
function vscw   { code --wait @args }
function vscu   { code --user-data-dir @args }
function vscp   { code --profile @args }
function vsced  { code --extensions-dir @args }
function vscie  { code --install-extension @args }
function vscue  { code --uninstall-extension @args }
function vscv   { code --verbose @args }
function vscl   { code --log @args }
function vscde  { code --disable-extensions }


# ============================================================
# PNPM — from ohmyzsh/custom/plugins/pnpm
# ============================================================

function p      { pnpm @args }

# Dependencies
function pa     { pnpm add @args }
function pad    { pnpm add --save-dev @args }
function pap    { pnpm add --save-peer @args }
function prm    { pnpm remove @args }
function pin    { pnpm install }
function pinf   { pnpm install --frozen-lockfile }
function pls    { pnpm list @args }
function pu     { pnpm update @args }
function pui    { pnpm update --interactive @args }
function puil   { pnpm update --interactive --latest }

# Global dependencies
function pga    { pnpm add --global @args }
function pgls   { pnpm list --global }
function pgrm   { pnpm remove --global @args }
function pgu    { pnpm update --global }

# Run scripts
function pr     { pnpm run @args }
function prun   { pnpm run @args }
function pd     { pnpm run dev }
function pb     { pnpm run build }
function psv    { pnpm run serve }
function pst    { pnpm start }
function pt     { pnpm test }
function ptc    { pnpm test --coverage }
function pln    { pnpm run lint }
function pdocs  { pnpm run docs }
function pfmt   { pnpm run format }
function pex    { pnpm exec @args }
function pdx    { pnpm dlx @args }

# Misc
function pi     { pnpm init }
function ppub   { pnpm publish @args }
function pc     { pnpm create @args }
function pab    { pnpm approve-builds }

# Monorepo
function pf     { pnpm -r --filter @args }


# ============================================================
# DOTNET — from ohmyzsh/plugins/dotnet
# ============================================================

function dn     { dotnet new @args }
# NOTE: `dr` reserved — using `dotrun` to avoid collision with docker aliases
function dotrun { dotnet run @args }
function dt     { dotnet test @args }
function dw     { dotnet watch @args }
function dwr    { dotnet watch run }
function dwt    { dotnet watch test }
function ds     { dotnet sln @args }
function da     { dotnet add @args }
function dp     { dotnet pack @args }
function dng    { dotnet nuget @args }
function db     { dotnet build @args }
function dres   { dotnet restore }
