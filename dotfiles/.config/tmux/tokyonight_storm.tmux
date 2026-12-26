#!/usr/bin/env bash

# TokyoNight colors for Tmux

set -g mode-style "fg=#7aa2f7,bg=#3b4261"

# tmux 3.8 draws messages over the status line: fill clears it (except for pane/mode prompts, like the default)
set -g message-style "fg=#7aa2f7,bg=#3b4261,#{?#{m/r:(^|#,)IS(PANE|MODE)($|#,),#{prompt_flags}},,fill=#3b4261}"
set -g message-command-style "fg=#7aa2f7,bg=#3b4261,#{?#{m/r:(^|#,)IS(PANE|MODE)($|#,),#{prompt_flags}},,fill=#3b4261}"

set -g pane-border-style "fg=#3b4261"
set -g pane-active-border-style "fg=#7aa2f7"

# tmux 3.8 theme palette (themewhite, themeblue, ... used by built-in UIs such as choose-tree)
set -s theme dark
set -s dark-theme-black "#1d202f"
set -s dark-theme-white "#737aa2"
set -s dark-theme-light-grey "#565f89"
set -s dark-theme-dark-grey "#292e42"
set -s dark-theme-green "#9ece6a"
set -s dark-theme-yellow "#e0af68"
set -s dark-theme-red "#f7768e"
set -s dark-theme-blue "#7aa2f7"
set -s dark-theme-cyan "#7dcfff"
set -s dark-theme-magenta "#bb9af7"

# tmux 3.8 themed UI elements (default to grey otherwise)
set -g tree-mode-border-style "fg=#3b4261,bg=#1f2335"
set -g tree-mode-preview-style "fg=#{?#{||:#{&&:#{pane_format},#{pane_active}},#{&&:#{window_format},#{window_active}}},#7aa2f7,#737aa2}"
set -g menu-style "fg=#c0caf5,bg=#1f2335"
set -g menu-selected-style "fg=#1d202f,bg=#7aa2f7"
set -g menu-border-style "fg=#3b4261,bg=#1f2335"
set -g popup-style "fg=#c0caf5,bg=#24283b"
set -g popup-border-style "fg=#7aa2f7,bg=#24283b"
set -g display-panes-border-style "fg=#3b4261,bg=#1f2335"
set -g display-panes-colour "#737aa2"
set -g display-panes-active-colour "#7aa2f7"
setw -g fill-character "#{?is_inside,#[bg=#1f2335] ,#[fg=#3b4261]#[acs]~}"
setw -g pane-scrollbars-style "fg=#3b4261,bg=#1f2335,width=1,pad=0"
setw -g clock-mode-colour "#7aa2f7"

set -g status "on"
set -g status-justify "left"

set -g status-style "fg=#7aa2f7,bg=#1f2335"

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

# herdr-like tab bar
setw -g window-status-separator " "
setw -g window-status-style "fg=#737aa2,bg=#292e42"
setw -g window-status-current-style "fg=#1d202f,bg=#7aa2f7"
setw -g window-status-activity-style "fg=#c0caf5,bg=#292e42"
setw -g window-status-bell-style "fg=#1d202f,bg=#e0af68"
# OSC 7501 program status: icon after the window name, for the most urgent state among its panes (idle shows nothing)
set -g @program-states "#{P:#{pane_program_state} }"
set -g @program-icon "#{?#{m:*blocked*,#{E:@program-states}}, ●,#{?#{m:*error*,#{E:@program-states}}, ✗,#{?#{m:*done*,#{E:@program-states}}, ✓,#{?#{m:*working*,#{E:@program-states}}, ◌,}}}}"
set -g @program-colour "#{?#{m:*blocked*,#{E:@program-states}},#[fg=#e0af68],#{?#{m:*error*,#{E:@program-states}},#[fg=#f7768e],#{?#{m:*done*,#{E:@program-states}},#[fg=#9ece6a],#{?#{m:*working*,#{E:@program-states}},#[fg=#7dcfff],}}}}"
# Darker variants, readable on the blue background of the current window
set -g @program-colour-current "#{?#{m:*blocked*,#{E:@program-states}},#[fg=#6b3000],#{?#{m:*error*,#{E:@program-states}},#[fg=#8c0a2c],#{?#{m:*done*,#{E:@program-states}},#[fg=#0f4a1c],#{?#{m:*working*,#{E:@program-states}},#[fg=#0a3a75],}}}}"
setw -g window-status-format "  #{?window_zoomed_flag,󰊓 ,}#W#{?window_bell_flag,,#{E:@program-colour}}#{E:@program-icon}#[default]  "
setw -g window-status-current-format "  #{?window_zoomed_flag,󰊓 ,}#W#{E:@program-colour-current}#{E:@program-icon}#[default]  "
set -g status-format[0] "#[align=left range=left #{E:status-left-style}]#[push-default]#{T;=/#{status-left-length}:status-left}#[pop-default]#[norange default]#[list=on align=#{status-justify}]#{W:#[range=window|#{window_index} #{E:window-status-style}#{?window_activity_flag, #{E:window-status-activity-style},}#{?window_bell_flag, #{E:window-status-bell-style},}]#[push-default]#{T:window-status-format}#[pop-default]#[norange default]#{?loop_last_flag,,#{window-status-separator}},#[range=window|#{window_index} #{E:window-status-current-style}]#[push-default]#{T:window-status-current-format}#[pop-default]#[norange default]#{?loop_last_flag,,#{window-status-separator}}}#[nolist align=right range=right #{E:status-right-style}]#[push-default]#{T;=/#{status-right-length}:status-right}#[pop-default]#[norange default]"
set -g status-left "#[fg=#1d202f,bg=#bb9af7,bold]  #S  #[default] "
set -g status-right "#{?client_prefix,#[fg=#1d202f bg=#e0af68]  PREFIX  #[default] ,}#{E:@vpn-status}#[fg=#737aa2 bg=#292e42]  #(cat /sys/class/power_supply/BAT1/capacity)% #(cat /sys/class/power_supply/BAT1/status | sed s/Discharging/🔋/g | sed s/Charging/🔌/g)  #[default] #[fg=#737aa2 bg=#292e42]  %d/%m/%Y  #[default] #[fg=#1d202f bg=#7aa2f7]  %H:%M  #[default] "

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_output_prefix "#[fg=#e0af68]#[bg=#1f2335]#[fg=#1f2335]#[bg=#e0af68]"
set -g @prefix_highlight_output_suffix ""

# Tree mode (prefix+w / prefix+s) list text: no dedicated option, so tint the pane while in tree mode
set-hook -g pane-mode-changed 'if -F "#{==:#{pane_mode},tree-mode}" "set -p window-active-style fg=#737aa2" "set -pu window-active-style"'
