# ~/.zshrc — lean setup (no oh-my-zsh)
# PATH and Homebrew live in ~/.zprofile

# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS EXTENDED_HISTORY

# --- Shell options ---
setopt AUTO_CD INTERACTIVE_COMMENTS NO_BEEP

# --- Completion ---
autoload -Uz compinit && compinit -C
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select

# --- Keys: arrow up/down search history by prefix ---
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# --- Aliases ---
alias ll='ls -lahG'
alias la='ls -AG'
alias ls='ls -G'

# --- Tools ---
BREW_PREFIX=/opt/homebrew
source <(fzf --zsh)              # Ctrl-R history, Ctrl-T files, Alt-C cd
eval "$(zoxide init zsh)"        # z <dir>, zi = interactive
eval "$(starship init zsh)"      # prompt

# --- Plugins (syntax-highlighting must be last) ---
source $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
