# Gives each new Ghostty terminal its own color theme. Sourced by both rc files.
# Themes: ~/.config/ghostty/themes.txt. Script: ~/.local/bin/ghostty-theme.
#
# TERM_PROGRAM is "tmux" inside tmux, so new panes don't recolor the terminal.
# GHOSTTY_THEMED holds the tty already themed, so a nested shell (`zsh`, `exec
# zsh`) keeps the current colors.

if [ "${TERM_PROGRAM:-}" = ghostty ] && [ -t 0 ] \
  && command -v ghostty-theme >/dev/null 2>&1; then
  _tty=$(tty)
  if [ "${GHOSTTY_THEMED:-}" != "$_tty" ]; then
    ghostty-theme --tty "$_tty" random && export GHOSTTY_THEMED="$_tty"
  fi
  unset _tty
fi
