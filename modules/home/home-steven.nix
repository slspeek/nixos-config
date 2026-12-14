inputs: {
  flake.modules.homeManager.home-steven =
    {
      pkgs,
      ...
    }:
    {
      imports = [ inputs.self.modules.homeManager.gnome-shortcuts ];
      home.username = "steven";
      home.homeDirectory = "/home/steven";
      programs.git = {
        enable = true;
        settings = {
          push.default = "simple";
          push.followTags = true;
          user = {
            name = "Steven Speek";
            email = "slspeek@gmail.com";
          };
        };
      };
      programs.fzf = {
        enable = true;
      };
      programs.zoxide = {
        enable = true;
        options = [ "--cmd cd" ];
      };
      programs.starship = {
        enable = true;
      };
      programs.tmux = {
        enable = true;
        extraConfig = ''
          # Reload the file with Prefix r.
          bind r source-file ~/.tmux.conf \; display "Reloaded!"
          set -s extended-keys on
          setw -g monitor-activity on
          set -g visual-activity on
          set -g history-limit 100000
          set -g status-style "bg=blue"
          set -g mouse on
          set -s set-clipboard on
        '';
      };
      programs.vscodium = {
        enable = true;
        profiles.default = {
          extensions = with pkgs.vscode-extensions; [
            jnoortheen.nix-ide # or bbenoist.nix for the classic extension
          ];
          userSettings = {
            "nix.enableLanguageServer" = true;
            "nix.serverPath" = "nixd";
            "nix.serverSettings" = {
              "nixd" = {
                "options" = {
                  "home-manager" = {
                    "expr" =
                      "(builtins.getFlake (builtins.toString ./. )).nixosConfigurations.\"nixos-k17\".options.home-manager.users.type.getSubOptions []";
                  };
                };
              };
            };
            "git.autofetch" = true;
            "git.confirmSync" = false;
          };
        };
      };
      programs.bash = {
        enable = true;
        shellAliases = {
          la = "ls -a";
          lg = "lazygit";
          ll = "ls -l";
          ls = "lsd";
          nfc = "nix flake check .";
          nf = "nix fmt .";
          nfs = "nix flake show";
          nrs = "nh os switch";
          nxs = "nix search nixpkgs";
          tree = "lsd --tree";
          vc = "cd ~/proj/nixos-config/ && nvim modules/nixos/main-configuration.nix";
          vh = "cd ~/proj/nixos-config/ && nvim modules/home/home-steven.nix";
          v = "nvim";
        };
        initExtra = ''
          use() {
            mkdir "$1" && cd "$1"
          }

          if command -v tmux &> /dev/null &&
              [ -n "$PS1" ] && [ -z "$TMUX" ] &&
              [ "$TERM_PROGRAM" != "vscodium" ]; then
              exec bash -c "
              tmux attach-session -t default ||
               tmux new-session -s default"
          fi
        '';
      };
      programs.alacritty = {
        enable = true;
        settings = {
          font = {
            bold = {
              family = "JetBrainsMono Nerd Font";
              style = "Bold";
            };
            bold_italic = {
              family = "JetBrainsMono Nerd Font";
              style = "Bold Italic";
            };
            italic = {
              family = "JetBrainsMono Nerd Font";
              style = "Italic";
            };
            normal = {
              family = "JetBrainsMono Nerd Font";
              style = "Regular";
            };
            size = 17.0;
          };
          window = {
            startup_mode = "Maximized";
            decorations = "Full";
            decorations_theme_variant = "Dark";
            padding = {
              x = 10;
              y = 10;
            };
          };
        };
      };
      programs.alacritty.settings.keyboard.bindings = [
        {
          key = "Tab";
          mods = "Control";
          chars = "\\x1b[27;5;9~";
        }
        {
          key = "Tab";
          mods = "Control|Shift";
          chars = "\\x1b[27;6;9~";
        }
      ];
      dconf.enable = true;
      dconf.settings = {
        "org/gnome/shell" = {
          favorite-apps = [
            "firefox.desktop"
            "codium.desktop"
            "Alacritty.desktop"
          ];
          disable-user-extensions = false; # Must be false to allow extensions
          enabled-extensions = [
            pkgs.gnomeExtensions.gsconnect.extensionUuid
            pkgs.gnomeExtensions.runcat.extensionUuid
            pkgs.gnomeExtensions.appindicator.extensionUuid
          ];
        };
        "org/gnome/shell/extensions/runcat" = {
          displaying-items = "percentage-only";
        };
        "org/gnome/desktop/screensaver" = {
          lock-enabled = false;
        };
        "org/gnome/desktop/interface" = {
          enable-hot-corners = false;
        };
      };
      home.packages = [ pkgs.element-desktop ];
      home.stateVersion = "26.05";
    };
}
