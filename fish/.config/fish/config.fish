if test -f "$HOME/.aliases"
    source "$HOME/.aliases"

    # export aliases for lazy-loading in child shells
    for alias in (grep -o "^alias \b\w+\b" "$HOME/.aliases" | cut -c 7-)
        funcsave $alias
    end
end

if test -f "$HOME/.functions.fish"
    source "$HOME/.functions.fish"

    # export functions for lazy-loading in child shells
    for func in (grep -o "function \b\w+\b" "$HOME/.aliases.fish" | cut -c 10-)
        funcsave $func
    end
end

# direnv
direnv hook fish | source

# grc
source /etc/grc.fish

# thefuck
thefuck --alias | source

# zoxide
zoxide init fish | source
