{
  flake.modules.homeManager.tmux =
    { config, pkgs, ... }:
    {
      programs.tmux = {
        enable = true;

        baseIndex = 1;
        escapeTime = 10;
        focusEvents = true;
        historyLimit = 10000;
        keyMode = "vi";
        mouse = true;

        # Keep your newer prefix
        prefix = "C-q";

        shell = "${pkgs.fish}/bin/fish";
        terminal = "tmux-256color";

        extraConfig = ''
          # ---------------------------------------------------------------------
          # General
          # ---------------------------------------------------------------------

          set -g status-position top

          # Windows/tabs on left
          set -g status-left ""

          # GNU Screen-style secondary prefix from old config
          set -g prefix2 C-a
          bind C-a send-prefix -2

          # Keep pane numbering consistent with windows
          setw -g pane-base-index 1

          # Renumber windows after closing one
          set -g renumber-windows on

          # Automatically name windows after current program
          setw -g automatic-rename on

          # Terminal title
          set -g set-titles on

          set -g display-panes-time 800
          set -g display-time 1000
          set -g status-interval 10

          # Activity
          set -g monitor-activity on
          set -g visual-activity off


          # ---------------------------------------------------------------------
          # Window management
          # ---------------------------------------------------------------------

          # Rename window: prefix + r
          bind r command-prompt -I "#W" { rename-window -- "%%" }

          # Reload configuration: prefix + R
          bind R source-file "${config.xdg.configHome}/tmux/tmux.conf" \; \
            display "TMUX Conf Reloaded"


          # ---------------------------------------------------------------------
          # Sessions
          # ---------------------------------------------------------------------

          # New session
          bind C-c new-session

          # Find/switch session
          bind C-f command-prompt -p '(find-session)' 'switch-client -t %%'

          # Previous session
          bind BTab switch-client -l


          # ---------------------------------------------------------------------
          # Splits
          # ---------------------------------------------------------------------

          unbind '"'
          unbind %

          # Your newer bindings
          bind v split-window -h -c "#{pane_current_path}"
          bind s split-window -v -c "#{pane_current_path}"

          # Old Oh My Tmux bindings
          bind - split-window -v -c "#{pane_current_path}"
          bind _ split-window -h -c "#{pane_current_path}"


          # ---------------------------------------------------------------------
          # Prefix-based pane navigation
          # ---------------------------------------------------------------------

          # These are still useful when you explicitly want tmux navigation.
          bind -r h select-pane -L
          bind -r j select-pane -D
          bind -r k select-pane -U
          bind -r l select-pane -R

          # Swap panes
          bind > swap-pane -D
          bind < swap-pane -U

          # Native tmux zoom
          bind + resize-pane -Z


          # ---------------------------------------------------------------------
          # Pane resizing
          # ---------------------------------------------------------------------

          bind -r H resize-pane -L 2
          bind -r J resize-pane -D 2
          bind -r K resize-pane -U 2
          bind -r L resize-pane -R 2


          # ---------------------------------------------------------------------
          # Smart Vim / tmux navigation
          # ---------------------------------------------------------------------

          vim_pattern='(\S+/)?g?\.?(view|l?n?vim?x?|fzf|atuin)(diff)?(-wrapped)?'
          is_vim="ps -o state= -o comm= -t '#{pane_tty}' | grep -iqE '^[^TXZ ]+ +''${vim_pattern}$'"

          # No prefix required.
          #
          # Inside Neovim:
          #   C-h/j/k/l gets forwarded to Neovim.
          #
          # Outside Neovim:
          #   C-h/j/k/l changes tmux panes.
          bind -n 'C-h' if-shell "$is_vim" \
            'send-keys C-h' \
            'select-pane -L'

          bind -n 'C-j' if-shell "$is_vim" \
            'send-keys C-j' \
            'select-pane -D'

          bind -n 'C-k' if-shell "$is_vim" \
            'send-keys C-k' \
            'select-pane -U'

          bind -n 'C-l' if-shell "$is_vim" \
            'send-keys C-l' \
            'select-pane -R'

          # Same navigation while in tmux copy mode
          bind -T copy-mode-vi 'C-h' select-pane -L
          bind -T copy-mode-vi 'C-j' select-pane -D
          bind -T copy-mode-vi 'C-k' select-pane -U
          bind -T copy-mode-vi 'C-l' select-pane -R


          # ---------------------------------------------------------------------
          # Window navigation
          # ---------------------------------------------------------------------

          unbind n
          unbind p

          # Old bindings: prefix + C-h / C-l
          bind -r C-h previous-window
          bind -r C-l next-window

          # Move windows
          bind -r C-S-H swap-window -t -1 \; select-window -t -1
          bind -r C-S-L swap-window -t +1 \; select-window -t +1

          # Last window
          bind Tab last-window


          # ---------------------------------------------------------------------
          # Mouse
          # ---------------------------------------------------------------------

          # You default to mouse=true, but prefix + m can toggle it
          bind m set -gF mouse '#{?mouse,off,on}' \; \
            display "mouse: #{?mouse,on,off}"


          # ---------------------------------------------------------------------
          # Copy mode
          # ---------------------------------------------------------------------

          bind Enter copy-mode

          bind -T copy-mode-vi v send -X begin-selection
          bind -T copy-mode-vi C-v send -X rectangle-toggle
          bind -T copy-mode-vi y send -X copy-selection-and-cancel
          bind -T copy-mode-vi Escape send -X cancel
          bind -T copy-mode-vi H send -X start-of-line
          bind -T copy-mode-vi L send -X end-of-line

          # macOS clipboard
          bind y run-shell -b 'tmux save-buffer - | pbcopy'


          # ---------------------------------------------------------------------
          # Buffers
          # ---------------------------------------------------------------------

          bind b list-buffers
          bind p paste-buffer -p
          bind P choose-buffer


          # ---------------------------------------------------------------------
          # Project selector
          # ---------------------------------------------------------------------

          # Your newer global project picker
          bind -n C-f display-popup -E cd-to-project
          
          # ------------------------------------------------------------
          # Status
          # ------------------------------------------------------------
      
          set -g status-position top
      
          # Windows on left
          set -g status-left ""
          set -g status-left-length 0
      
          # Right side
          set -g status-right ""
          set -g status-right-length 100
      
          # IMPORTANT: load tmux-cpu AFTER status-right has been created
          run-shell "${pkgs.tmuxPlugins.cpu.rtp}"


          # TODO: remove once upstream Catppuccin fix is released
          set -gF message-style \
            "fg=#{@thm_teal},bg=default,fill=terminal"

          set -gF message-command-style \
            "fg=#{@thm_teal},bg=default,fill=terminal"
        '';
      };

      catppuccin.tmux.extraConfig = ''
        set -g @catppuccin_status_background "none"

        set -g @catppuccin_directory_text "#{pane_current_path}"

        set -g @catppuccin_window_current_number_color "#{@thm_peach}"
        set -g @catppuccin_window_current_text " #W"
        set -g @catppuccin_window_current_text_color "#{@thm_bg}"

        set -g @catppuccin_window_number_color "#{@thm_blue}"
        set -g @catppuccin_window_text " #W"

        set -g @catppuccin_status_left_separator "█"
        set -g @catppuccin_status_right_separator "█"
      '';
    };
}
