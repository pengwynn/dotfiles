# PATH: list everything, keep only what exists, dedupe.
typeset -U path
path=(
  $HOME/.local/bin
  $HOME/.cargo/bin
  $HOME/.blood/bin
  $HOME/.go/bin
  $HOME/Library/pnpm
  /opt/homebrew/bin
  /opt/homebrew/sbin
  $path
)
path=($^path(N-/))

export GOPATH="$HOME/.go"
export PNPM_HOME="$HOME/Library/pnpm"
export HOMEBREW_NO_AUTO_UPDATE=1
export EDITOR=nvim
export PROJECTS="$HOME/Projects"

# Secrets and machine-specific overrides live outside the repo.
[[ -f ~/.localrc ]] && source ~/.localrc

# Everything below is for interactive shells only.
[[ -o interactive ]] || return

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt EXTENDED_HISTORY INC_APPEND_HISTORY SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS HIST_VERIFY

# Shell behavior
setopt EXTENDED_GLOB NO_BG_NICE NO_HUP NO_LIST_BEEP PROMPT_SUBST
setopt CORRECT COMPLETE_IN_WORD IGNORE_EOF

# Colors
if [[ $OSTYPE == darwin* ]]; then
  export CLICOLOR=1 LSCOLORS="exfxcxdxbxegedabagacad"
else
  alias ls='ls --color=auto'
fi

# Aliases and functions
alias vim=nvim
alias reload!='. ~/.zshrc'
c() { cd "$PROJECTS/$1" }
e() { $EDITOR "${@:-.}" }

g() {
  if (( $# )); then
    git "$@"
  else
    git status --short --branch
  fi
}

# mise completion: generated once into a cache dir (and again when mise updates),
# so there is no per-shell cost.
_mise_comp=${XDG_CACHE_HOME:-~/.cache}/zsh/_mise
if (( $+commands[mise] )) && [[ ! -s $_mise_comp || $commands[mise] -nt $_mise_comp ]]; then
  mkdir -p ${_mise_comp:h} && mise completion zsh >| $_mise_comp
fi
fpath=(${_mise_comp:h} $fpath)

# Completion (-C skips the security audit; run `compinit` by hand after installing completions)
autoload -Uz compinit && compinit -C
(( $+commands[mise] )) && { autoload -Uz _mise; compdef _mise mise }
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' insert-tab pending
compdef g=git
compdef '_files -W $PROJECTS -/' c

# Keys
bindkey '^R' history-incremental-search-backward
bindkey '^P' history-beginning-search-backward
bindkey '^N' history-beginning-search-forward
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
bindkey '^[^[[D' backward-word
bindkey '^[^[[C' forward-word
bindkey '^[[3~' delete-char

# Prompt (two lines, pure-style): dir, git branch with * when dirty, then an arrow
# that is magenta normally and red after a failed command.
autoload -Uz vcs_info
precmd() {
  vcs_info
  [[ -n $_prompt_seen ]] && print   # blank line between prompts
  _prompt_seen=1
}
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' unstagedstr '*'
zstyle ':vcs_info:git:*' stagedstr '*'
zstyle ':vcs_info:git:*' formats ' %F{242}%b%u%c%f'
PROMPT='%F{4}%~%f${vcs_info_msg_0_}
%(?.%F{5}.%F{1})❯%f '

# Tools, only if installed
[[ -s ~/.config/tinted-theming/tinted-shell/profile_helper.sh ]] && source ~/.config/tinted-theming/tinted-shell/profile_helper.sh
(( $+commands[mise] )) && eval "$(mise activate zsh)"
(( $+commands[fzf] ))  && source <(fzf --zsh)

# Plugins: first match wins across brew, pacman, and apt locations.
for f in \
  /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh; do
  [[ -f $f ]] && { ZSH_AUTOSUGGEST_STRATEGY=(history completion); source $f; break }
done
# Syntax highlighting must load last.
for f in \
  /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
  [[ -f $f ]] && { source $f; break }
done
unset f
