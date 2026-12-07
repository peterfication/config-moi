# Reload the tmux config Ctrl+b r
bind r source-file ~/.config/tmux/tmux.conf \; display "Config Reloaded!"

#### SESSIONS ####

# Switch sessions with the help of fzf
bind-key C-f run-shell -b 'tmux-switch-session'

# Kill sessions with the help of fzf
bind-key C-d run-shell -b 'selected=$(tmux ls -F "##S" | fzf --popup=bottom,100%,50% --header "[Kill session]") || exit 0; [ -n "$selected" ] && tmux kill-session -t "$selected"'

# A key binding that opens the icd history and on enter creates a ts session with this dir
bind-key C-t run-shell -b 'selected=$(cat "$TMUX_SESSIONS_FILE" | fzf --popup=bottom,100%,50% --header "[Create session]") || exit 0; [ -n "$selected" ] && zsh -lc '\''source ~/.config/zsh/tools/tmux.zsh && tmux display "Session created for $1" && ts_from_arg "$1"'\'' _ "$selected"'

#### WINDOWNS ####

# Switch windows with the help of fzf
bind-key C-w run-shell -b 'tmux-switch-window'

# Switch to a window running a coding agent
bind-key C-a run-shell -b 'tmux-switch-window --agents'

# Switch windows
bind C-n next-window
bind C-p previous-window

#### PANES ####

# Switch pane with C-bb
bind C-b select-pane -t :.+

# Move around panes with vim movements
bind-key h select-pane -L
bind-key j select-pane -D
bind-key k select-pane -U
bind-key l select-pane -R

#### OUTPUT ####

# Vim-style selection: v for characters, Ctrl+v for a rectangular block, y to copy
bind-key -T copy-mode-vi 'v' send -X rectangle-off \; send -X begin-selection
bind-key -T copy-mode-vi C-v send -X rectangle-on \; send -X begin-selection
bind-key -T copy-mode-vi 'y' send -X copy-selection-and-cancel
bind Escape copy-mode # `tmux prefix + Escape` starts copy mode.
bind p paste-buffer

# Lazygit pop-up
bind-key C-g display-popup -E -d "#{pane_current_path}" -xC -yC -w 90% -h 90% "lazygit"

# Open a new window in the current path and start Yazi
bind-key y new-window -c "#{pane_current_path}" 'zsh -lic "y"'

# Open a new window in the current path and start Codex
bind-key C-c new-window -c "#{pane_current_path}" "codex"

# Create a Git worktree and switch to its project worktree tmux session
bind-key W display-popup -E -d "#{pane_current_path}" -xC -yC -w 90% -h 90% 'bash -c "set -o pipefail; git-worktree-new 2>&1 | tee /tmp/git-worktree-new.log" || less /tmp/git-worktree-new.log'
