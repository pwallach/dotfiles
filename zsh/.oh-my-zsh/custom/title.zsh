autoload -Uz add-zsh-hook

_title_from_path() {
  local root
  root=$(git rev-parse --show-toplevel 2>/dev/null)

  if [ $? -eq 0 ]; then
    local repo=$(basename "$root")

    local path_=$(git rev-parse --show-prefix 2>/dev/null)
    path_="${path_%/}"

    title="$(basename "$root")"
    [[ -n "$path_" ]] && title="$title — $path_"

    echo "$title"
  else
    print -Pn "%~"
  fi
}

_precmd_title() {
  local title=$(_title_from_path)
  print -Pn "\e]0;$title\a"
}

_preexec_title() {
  local title=$(_title_from_path)
  print -Pn "\e]0;$title — $2\a"
}

add-zsh-hook precmd _precmd_title
add-zsh-hook preexec _preexec_title
