{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.luciole.homeModules.default
  ];
   
  home.username = "eren";
  home.homeDirectory = "/home/eren";

  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    firefox
    discord
    git
    btop
    zed-editor
    proton-vpn
    yazi
    rustup # After installation run "rustup install stable"
    heroic
    godotPackages_4_7.godot
    jetbrains.idea
    bitwarden-desktop
    obs-studio
    gimp
    onlyoffice-desktopeditors
    mediawriter
    mission-center
    vlc
    loupe
    qalculate-gtk
    _7zz
    file-roller
    mpvpaper
    fastfetch
    neovim
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    nushell
  ];

  home.file."Pictures/Screenshots/.keep".text = "";

  programs.kitty = {
    enable = true;

    settings = {
      background_opacity = "0.5";
      cursor_trail = 3;
      cursor_trail_decay = "0.1 0.4";
    };
  };

  programs.yazi = {
    enable = true;

    enableFishIntegration = true;
    
    settings = {
      mgr = {
        show_hidden = true;
        sort_by = "natural";
        sort_dir_first = true;
      };
    };

    keymap.mgr.prepend_keymap = [
  # sudo cp/mv
  {
    on = [ "R" "p" "p" ];
    run = "plugin sudo -- paste";
    desc = "sudo paste";
  }

  # sudo cp/mv --force
  {
    on = [ "R" "P" ];
    run = "plugin sudo -- paste --force";
    desc = "sudo paste";
  }

  # sudo mv
  {
    on = [ "R" "r" ];
    run = "plugin sudo -- rename";
    desc = "sudo rename/bulk-rename";
  }

  # sudo ln -s (absolute-path)
  {
    on = [ "R" "p" "l" ];
    run = "plugin sudo -- link";
    desc = "sudo link";
  }

  # sudo ln -s (relative-path)
  {
    on = [ "R" "p" "r" ];
    run = "plugin sudo -- link --relative";
    desc = "sudo link relative path";
  }

  # sudo ln
  {
    on = [ "R" "p" "L" ];
    run = "plugin sudo -- hardlink";
    desc = "sudo hardlink";
  }

  # sudo touch/mkdir
  {
    on = [ "R" "a" ];
    run = "plugin sudo -- create";
    desc = "sudo create";
  }

  # sudo trash
  {
    on = [ "R" "d" ];
    run = "plugin sudo -- remove";
    desc = "sudo trash";
  }

  # sudo delete permanently
  {
    on = [ "R" "D" ];
    run = "plugin sudo -- remove --permanently";
    desc = "sudo delete";
  }

  # sudo chmod
  {
    on = [ "R" "m" ];
    run = "plugin sudo -- chmod";
    desc = "sudo chmod";
  }

  {
    on = [ "E" ];
    run = "shell --block -- sudo nano -- %h";
    desc = "Edit file as root";
    for = "unix";
  }
];

    plugins = with pkgs.yaziPlugins; {
      inherit sudo;
    };
  };

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };

  programs.noctalia = {
  enable = true;

  settings = {
    theme = {
      mode = "dark";
    };

    bar = {
      default = {
        position = "top";
      };
    };

    shell = {
      launch_apps_as_systemd_services = true;
      screenshot = {
        save_to_file = true;
	directory = "~/Pictures/Screenshots";
        copy_to_clipboard = true;
        freeze_screen = true;
        show_cursor = false;
        annotate = false;
      };
    };
    
    lockscreen = {
	blurredDesktop = true;
    };
    
    widget = {
      privacy = {
        type = "privacy";
        hide_inactive = true;
        icon_spacing = 6;
      };
    };

    plugins = {
      enabled = [
        "noctalia/mpvpaper"
        "theblackdon/theme-switcher"
      ];

      auto_update = "all";
    };

    plugin_settings = {
      "noctalia/mpvpaper" = {
      video_directory = "${config.home.homeDirectory}/Videos/wallpapers";
      mute = true;
      hardware_decode = true;
      auto_pause = "full";
      mpv_options = "";
      run_as_systemd = false;
    };  
  };
};
};
}
