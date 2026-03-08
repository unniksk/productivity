# ------------------------------------------------------------------------------
# STEEEF-CLEAN THEME (Path Shrinking + Dynamic Error Coloring)
# ------------------------------------------------------------------------------
unfunction steeef_precmd 2>/dev/null
unfunction steeef_preexec 2>/dev/null
unfunction steeef_chpwd 2>/dev/null
unset PROMPT
unset RPROMPT

setopt prompt_subst
autoload -U add-zsh-hook

# Helper: Git Info
get_git_info() {
    git rev-parse --is-inside-work-tree >/dev/null 2>&1 || return
    local ref=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
    local dots=""
    ! git diff --cached --quiet 2>/dev/null && dots+="%F{28}●%f" 
    ! git diff --quiet 2>/dev/null && dots+="%F{166}●%f" 
    [[ -n $(git ls-files --others --exclude-standard 2>/dev/null) ]] && dots+="%F{161}●%f" 
    [[ -n "$ref" ]] && echo "(%F{81}${ref}${dots}%f) "
}

# Helper: VirtualEnv
venv_info() {
    [[ -n "$VIRTUAL_ENV" ]] && echo "(%F{blue}$(basename "$VIRTUAL_ENV")%f) "
}

# The Dynamic Hook (Runs before every prompt)
theme_precmd() {
    local exit_status=$?
    local char_color="%f"
    
    # If the last command failed, make the $ red/pink
    [[ $exit_status -ne 0 ]] && char_color="%F{161}"

    # --- PROMPT DEFINITION ---
    # %3~ shrinks the path to the last 3 directories
    # %n is your username
    PROMPT="%F{135}%n%f in %F{28}%3~%f $(get_git_info)$(venv_info)${char_color}$%f "
}

add-zsh-hook precmd theme_precmd

# Right prompt: Time
RPROMPT='%F{166}%D{%H:%M}%f'

# Bind Up/Down arrows to search history based on what's already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search # Up Arrow
bindkey '^[[B' down-line-or-beginning-search # Down Arrow