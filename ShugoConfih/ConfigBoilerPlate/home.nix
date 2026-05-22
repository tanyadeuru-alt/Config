{ config, pkgs, lib, inputs, ... }:let

startupScript =  pkgs.pkgs.writeShellScriptBin "start" '' 

    

    awww-daemon  &
    awww img ${./Wallpapers/guts-resting.png} --resize fit &

    waybar &
    nm-applet&
    blueman-applet&
    mako&
'';

in
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "mcyeetmaster890";
  home.homeDirectory = "/home/mcyeetmaster890";

  
  home.stateVersion = "25.11"; # Please read the comment before changing.
  fonts.fontconfig.enable = true; 
  home.packages = with pkgs; [

        #inputs.self.packages.${pkgs.system}.neovim
        nushell
        fd
        bat
        eza
        zoxide
        dua
        ripgrep-all
        presenterm
	inputs.self.packages.${pkgs.system}.neovim
        nerd-fonts.fira-code  
];

    # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
 

 };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/mcyeetmaster890/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
      EDITOR = "nvim";
  };

  home.pointerCursor = {
    name = "phinger-cursors-light";
    package = pkgs.phinger-cursors;
    size = 32;
    gtk.enable = true;
};

  wayland.windowManager.hyprland = {
    enable = true;
    
    settings = {
        "monitor"=",preferred,auto,1";
        exec-once = [
            ''${startupScript}/bin/start''
            
        ]; 
        workspace = [
            "name:gaming, eDP-1, persistent:true"
            "name:ykw, eDP-1 ,persistent:true"

        ];
        "terminal" = "alacrity";
        bind = [
            "SUPER, R, exec, rofi -show drun -show-icons"
            "SUPER, F, exec, firefox"
            "SUPER, G, exec,  ghostty"

            "SUPER, TAB, fullscreen, 1"
            "ALT, R, submap, resize"
            "SUPER, M, submap, move"

            "SUPER, Q, killactive"
            "SUPER, P, pin"
            "SUPER, B,workspace, m-1"
            "SUPER, N,workspace, r+1"
            "ALT, F, togglefloating"
            
        ];
        binde = [
        "SUPER , h, movefocus, l" 
        "SUPER, j, movefocus, d"
        "SUPER, k, movefocus, u"
        "SUPER, l, movefocus, r"
        ];
        bindm = [
            "ALT, mouse:272, movewindow"
        ];

        bindc = [
            "ALT, mouse:272, togglefloating"
        ];            
        general = {
            "gaps_out" = " 5, 20,15,20 ";
        };

        cursor = {
            no_warps = true;
            
        };

        input = {
            "follow_mouse"=2;
            "touchdevice" = {enabled = false;};
        };

        decoration= {
            "rounding" = "15";
            "rounding_power" = "5.14";
            shadow = {
                "enabled" = "true";
                "offset" = "0.7 0.7";
            };
        };

        animations = {
            "enabled" = "yes";
            bezier = [
                "my-cool-one, 0.77, -0.18, 0.09, 0.97"
            ];
            animation = [
                "global, 1, 10,  my-cool-one"
                "border, 1, 6,  my-cool-one"
                "windows, 1, 10,  my-cool-one"
                "windowsIn, 1, 6,  my-cool-one"
                "windowsOut, 1, 6,  my-cool-one"
                "layers, 1, 6, my-cool-one"
                "layersIn, 1, 6, my-cool-one"
                "fadeLayersOut, 1, 6, my-cool-one"
                "fadeLayersOut, 1, 6, my-cool-one"
                "fadeSwitch, 1, 8, my-cool-one"
                "fade, 1, 6, my-cool-one"
                "zoomFactor, 1, 10, my-cool-one"
  
            ];
        };
};
#TODO: REPLACE TS WITH hyprland.submaps    
    extraConfig = ''

        submap = resize 
        
        binde =  , h, resizeactive, 10  0
        binde =  , j, resizeactive,  0  10 
        binde =  , k, resizeactive,  0  -10 
        binde =  , l, resizeactive, -10  0 
        bind =  , e, submap, reset 
        submap = reset 

       

        submap = move
        
        binde =  , h, movewindow, l 
        binde =  , j, movewindow, d 
        binde =  , k, movewindow, u
        binde =  , l, movewindow, r
        bind =  , e, submap, reset 
        submap = reset 




    '';

  };


  gtk = {
    
    enable = true;
#theme = {
#       package=pkgs.gruvbox-gtk-theme;
#       name = "Gruvbox-Dark";
#   };
#    font = {
#        name ="fira-code";
#        size=10;
#    };

  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
  programs.zoxide.enable = true;
  programs.yazi = {
    enable = true;
    flavors = {gruvbox = ./gruvbox-dark.yazi;};
    theme.flavors = {dark = "gruvbox";};
    shellWrapperName = "y";
   settings = {
        opener = {
            edit = [{run = ''nvim "$@"''; block = true;}  ]; 
            text = [{run = ''nvim "$@"''; block = true;}  ]; 
            play = [{run = ''vlc "$@"''; orphan = true;}  ]; 
        };  
   };
  };


  programs.waybar = {
    enable = true;
    settings = {

      mainBar = {
        layer = "top";
        position = "top";
        height = 20;
        output = [
         "*"
        ]; 

      spacing = 30;

      modules-right = ["clock" "pulseaudio" "backlight" "battery"  "tray"];
      modules-center = ["hyprland/workspaces"];


      "hyprland/workspaces" = {
        format = "{name}: {icon}"; 
        format-icons = {
            "1" = "";
            "2" = "";
            "default" = "󱄅";
        };
        "persistent-workspaces" = {
             "*"= 2; 
             
       };

      };
      "clock" = {
        interval = 60;
        tooltip = true;
        format = "{:%H.%M}";
        tooltip-format = "<tt><small>{calendar}</small></tt>"; 
        calendar = {
            mode = "year"; 
            mode-mon-col = 3;
            weeks-pos = "right";
            on-scroll = 1;
            format = {today = "<span color='#d65d0e'><b><u>{}</u></b></span>";};
        };
      };
      "battery" = {
        states = {
          warning = 30;
          critical = 15;
        };
        
        format = "{capacity}% {icon}";
        format-full = "{capacity}% {icon}";
        format-charging = "{capacity}% {icon}󰂄";
        format-plugged = "{capacity}%  ";
        format-icons = [ "" "" "" "" "" ""];
      };

      "backlight" = {
         format = "{percent}% {icon}";
        format-icons = ["" "" "" "" "" "" "" "" ""];
      };
    }; 

     "tray" = {
        icon-size = 21;
        spacing = 10;
      };

      "pulseaudio" = {

        format = "{volume}% {icon}";
        fromat-bluetooth = "{volume}% {icon}󰂯";
        format-muted = "{volume}% {icon}󰝟";
        scroll-step =1;
      };

          # style = lib.mkAfter ''
    #   
    # '';

  };
};
  programs.nushell = {
      enable = true;
      shellAliases = {
        grep = "rg";
        el = "eza -l";
        zja = "zellij attach";
        cd = "z";
      };
  };
  programs.bash={

  enable = true;
  sessionVariables = {
    EDITOR = "nvim";
  };
  shellAliases = {
        grep = "rg";
        el = "eza -l";
        zja = "zellij attach";
        cd = "z";
     }; 
    
   bashrcExtra = ''
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d ''' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

'';
  };
}
