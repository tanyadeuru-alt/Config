{self,inputs,...}: {

flake.nixosModules.Waybar = {pkgs, lib, ...}: {

programs.waybar = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.shugoWaybar;
    };

};

perSystem = {pkgs, ...}: {
packages.shugoWaybar = inputs.wrapper-modules.wrappers.waybar.wrap   {
  inherit pkgs;
    settings = {
        height = 35;
        spacing = 25;
  margin-top =3;
  margin-left =2;
  margin-right =2;
  border-radius = 99;
#        margin-bottom =2;
        layer = "top";
        modules-right = ["clock" "pulseaudio" "backlight" "battery" "power-profiles-daemon" "tray"];
        modules-center = ["cava"];
        modules-left = [
        "dwl/tags"
        "dwl/window"
        ];
        position = "top";          

        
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
            format = {
            months=    "<span color='#b8bb26'><b>{}</b></span>";
            weekdays=   "<span color='#fe8019'><b>{}</b></span>";
            today = "<span color='#d65d0e'><b><u>{}</u></b></span>";};
         };
        };
        
        


      "battery" = {
        states = {
          warning = 30;
          critical = 15;
        };
          events= {
             on-discharging-warning = '' notify-send -u critical "
                                        Low Battery
                                         Please charge your device."'';
             on-discharging-critical = '' notify-send -u critical " 
                                        Low Battery
                                         Please charge your device."'';

            };
        
        format = "{capacity}% {icon}";
        format-full = "{capacity}% {icon}";
        format-charging = "{capacity}% {icon}󰂄";
        format-warning = "󰯪{icon} {capacity}%";
        format-critical= "󰯪󰯪{icon} {capacity}%";
        format-icons = [ "" "" "" "" "" ""];
      };

      
      "backlight" = {
         format = "{percent}% {icon}";
        format-icons = ["" "" "" "" "" "" "" "" ""];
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
      
      "cava" = {
        framerate = 30;
        autosens = 0;
        sensitivity = 0.1;
        bars = 16;
        hide_on_silence = false;
        method = "pulse";
        source = "auto";
        stereo = true;
        reverse = false;
        bar_delimiter = 0;
       # monstercat = true;
       # waves = true;
        noise_reduction = 0.7;
        input_delay = 2;
        format-icons = ["▁"  "▂"  "▃"  "▄"  "▅"  "▆"  "▇"  "█" ];
      };

      "power-profiles-daemon" = {
            format = "{icon}";
            tooltip-format = "Power profile: {profile}\nDriver: {driver}";
            "format-icons" = {
                 "default" = "";
                 "performance" = "";
                 "balanced" = "";
                 "power-saver" = "";
             };
      };


      "dwl/tags"= {
      num-tags= 9;
      hide-vacant= true;
     # // "tag-labels": ["一", "二", "三", "四", "五", "六", "七", "八", "九"]
    };
    "dwl/window"= {
        format= "{app_id}";
    };

      };
    "style.css".content = ''

* {
  border: none;
  font-size: 16px;
  min-height: 0;
}

window#waybar {
  color:#ebdbb2;
  background: none;
  border-radius: 99px;
}

#clock, #tags, #battery,#backlight, #pulseaudio, #tray, #cava, #power-profiles-daemon{
  background: #282828;
  padding:4px  10px;
  color: #ebdbb2;
  border-bottom: 3px solid transparent;
  border-left: 2px solid transparent;
  border-right: 2px solid transparent;
  border-radius: 99px;
  font-weight:600;
}

#cava {
    letter-spacing: 2px;
}

#battery.warning, #battery.critical {
    color: #d65d0e;
}

#power-profiles-daemon.power-saver {
    color: #b8bb26;
}

#power-profiles-daemon.performance {
    color: #d65d0e;
}

#tags button {
  padding:0px  8px;
  background: #282828;
  color: #ebdbb2;
  border-bottom: 3px solid transparent;
  border-radius: 99px;
  transition: all 300ms ease-in-out;
}

#tags button.focused {
  background: #b8bb26;
  color: #282828;
  min-width: 1.5rem;
}

#tags button.urgent {
  background: #ad401f;
  color: #eeeeee;
}

#tags button:hover {
  background: #b8bb26;
  color: #282828;
  opacity: 0.5;
}


#window {
  padding:0px  10px;
  background: #282828;
  border-radius: 99px;
}
'';

    };
  };
}


