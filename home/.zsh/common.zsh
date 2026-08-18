# vim → nvim
alias vim='nvim'

# Composer global bin (XDG location is the current default; legacy ~/.composer
# kept for older installs).
if [[ -d "$HOME/.config/composer/vendor/bin" ]]; then
  export PATH="$HOME/.config/composer/vendor/bin:$PATH"
fi
if [[ -d "$HOME/.composer/vendor/bin" ]]; then
  export PATH="$HOME/.composer/vendor/bin:$PATH"
fi

# nvm
[[ ! -f $HOME/.nvm/nvm.sh ]] || source $HOME/.nvm/nvm.sh

# Local .bin directory for random binaries
if [[ -d "$HOME/.bin" ]]; then
  export PATH="$HOME/.bin:$PATH"
fi

# Add current directory bin folders for Composer and Node
export PATH="./vendor/bin:./node_modules/bin:$PATH"

export HOMEBREW_NO_AUTO_UPDATE=1

alias t="sesh connect ."
alias tb="./vendor/bin/pest --bail"
alias ct="composer test"
alias ctu="composer test:unit"
alias ctt="composer test:types"
alias a="php artisan"
alias dcu="docker-compose up -d"
alias dcs="docker-compose stop"
alias dcr="dcs && dcu"
alias gp="git pull --rebase --autostash"
alias gu="git reset --soft HEAD~1"
alias magento="php -d memory_limit=2048M ./bin/magento"
alias d="npm run dev"
alias nr="npm run"
alias pn="pnpm"
alias pnx="pnpm --dlx"
alias pd="pnpm run dev"
alias c="composer"
alias y=yazi

# Git log formats (from Prezto)
_git_log_medium_format='%C(bold)Commit:%C(reset) %C(green)%H%C(reset)%n%C(bold)Author:%C(reset) %C(bold blue)%an <%ae>%C(reset)%n%C(bold)Date:%C(reset)   %C(blue)%ai (%ar)%C(reset)%n%+B'
_git_log_oneline_format='%C(green)%h%C(reset) %s%C(red)%d%C(reset)%n'
_git_log_brief_format='%C(green)%h%C(reset) %s%n%C(blue)(%ar by %an)%C(red)%d%C(reset)%n'

# GIT

alias nah='git reset --hard'
alias 'nah!'='git reset --hard && git clean -df'

alias g='git'

alias gsw='git switch -'

alias gco='git checkout'
alias gc='git commit --verbose'
alias gcp='git cherry-pick --ff'
alias gf='git fetch'
alias gfa='git fetch --all'
alias gfc='git clone'
alias gp='git pull --rebase --autostash'

alias gl='git log --topo-order --pretty=format:"$_git_log_medium_format"'
alias gls='git log --topo-order --stat --pretty=format:"$_git_log_medium_format"'
alias gld='git log --topo-order --stat --patch --full-diff --pretty=format:"$_git_log_medium_format"'
alias glo='git log --topo-order --pretty=format:"$_git_log_oneline_format"'
alias glg='git log --topo-order --graph --pretty=format:"$_git_log_oneline_format"'
alias glb='git log --topo-order --pretty=format:"$_git_log_brief_format"'
alias glc='git shortlog --summary --numbered'

alias gpu='git push'
alias gpuF='git push --force'

alias gr='git rebase'
alias gra='git rebase --abort'
alias grc='git rebase --continue'

alias gR='git remote --verbose'
alias gRa='git remote add'
alias gRx='git remote rm'
alias gRm='git remote rename'
alias gRu='git remote update'

alias gst='git status --ignore-submodules=dirty'
alias gdiff='git diff --no-ext-diff'
alias gd='git diff | diffnav'
alias gds='git diff --staged | diffnav'
alias grs='git reset --soft'
alias grh='git reset --hard'
alias lg=lazygit

# GitHub PR review with diffnav
pr-diff() {
  gh pr diff "$@" | diffnav
}

# GitHub dashboard
alias ghd='gh dash'

# ls (eza)
#
# Interactive-only niceties (eza, bat, cp/mv/rm -i) are functions that check for a
# TTY, so scripts, pipes and Claude Code's Bash tool get the stock commands. Aliases
# leak into every non-interactive context via Claude's shell snapshot; `cp -i` there
# reads EOF as "no" and silently no-ops, and eza rejects flags like `ls -lt`.

if type eza &>/dev/null; then
  ls() { if [[ -t 1 ]]; then command eza --group-directories-first "$@"; else command ls "$@"; fi }
  alias l='eza -1a --group-directories-first'
  alias la='eza -la --group-directories-first'
  alias ll='eza -lh --group-directories-first'
  alias lr='eza -lR --group-directories-first'
  alias lt='eza -l --sort=modified'
  alias lk='eza -l --sort=size --reverse'
  alias tree='eza --tree'
else
  alias l='ls -1A'
  alias la='ll -A'
  alias ll='ls -lh'
  alias lr='ll -R'
  ls() { if [[ -t 1 ]]; then command ls -G "$@"; else command ls "$@"; fi }
  alias lt='ll -tr'
  alias lk='ll -Sr'
fi

# Better command defaults

# Confirm overwrites/deletes only when a human is on stdin to answer the prompt.
cp() { if [[ -t 0 ]]; then command cp -i "$@"; else command cp "$@"; fi }
mv() { if [[ -t 0 ]]; then command mv -i "$@"; else command mv "$@"; fi }
rm() { if [[ -t 0 ]]; then command rm -i "$@"; else command rm "$@"; fi }
alias grep='grep --color=auto'
alias mkdir='mkdir -p'
alias get='curl --continue-at - --location --progress-bar --remote-name --remote-time'

# bat as default cat (only when stdout is a terminal)
if type bat &>/dev/null; then
  cat() { if [[ -t 1 ]]; then command bat --paging=never "$@"; else command cat "$@"; fi }
fi

# Misc
alias oc=opencode
alias occ='opencode -c'
alias pic='pi -c'

_claude_cmd="claude --dangerously-skip-permissions"

alias cl="$_claude_cmd"
alias cc="$_claude_cmd -c" # Continue most recent conversation in current directory
alias cr="$_claude_cmd -r" # Resume a previous conversation

alias yz=yazi

# Convert a Markdown file to PDF via md-to-pdf (headless Chrome under the hood).
md2pdf() {
  if [[ $# -lt 1 ]]; then
    echo "usage: md2pdf <file.md>" >&2
    return 1
  fi

  npx --yes md-to-pdf "$1" \
    --css "body { font-size: 12pt; line-height: 1.55; } h1 { font-size: 22pt; } h2 { font-size: 17pt; } h3 { font-size: 14pt; } code, pre { font-size: 10.5pt; }" \
    && open "${1%.md}.pdf"
}

# Secrets (API keys, tokens) are loaded from ~/.config/secrets
# See ~/.config/secrets.example for the template.
