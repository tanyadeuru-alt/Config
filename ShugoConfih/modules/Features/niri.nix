{self,inputs,...}: {

flake.nixosModules.ShugoNiri = {pkgs, lib, ...}: {

programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.shugoNiri;
    };

};

perSystem = {pkgs,lib,self', ...}:let
#get a wallpaper of her in a micro bikini you retard
startupScript =  pkgs.pkgs.writeShellScriptBin "start1" /*bash*/'' 

    awww-daemon  &
    awww img  ShugoWallpaper.jpg --resize fit &

    ${lib.getExe self'.packages.niriWaybar}  &
    nm-applet&
    blueman-applet&
    dunst  &
    stash watch&
'';

waybarReload =  pkgs.pkgs.writeShellScriptBin "reloadwaybar" '' 
    ${lib.getExe self'.packages.niriWaybar}&
'';

Stash =  pkgs.pkgs.writeShellScriptBin "stash" '' 
    stash list | rofi -dmenu -display-columns 2| stash-copy | stash decode | stash-paste 
'';

killwaybar =  pkgs.pkgs.writeShellScriptBin "killwaybar" '' 
    pkill waybar&
'';
screenshot =  pkgs.pkgs.writeShellScriptBin "screenshot" '' 

grim -g "$(slurp)" - | satty --early-exit --action-on-enter save-to-file --right-click-copy --filename - --output-filename ~/.screenshots/$(date '+%y-%d:%m-%H:%M').png

'';



in
 {
packages.shugoNiri = inputs.wrapper-modules.wrappers.niri.wrap   {
inherit pkgs;
#use some thig like this dipshit
#bind = SUPER,f, spawn, ${lib.getExe pkgs.firefox}
settings = {


    input = {
          focus-follows-mouse = null;

          keyboard = {
            xkb = {
              layout = "us";
            };
            repeat-rate = 40;
            repeat-delay = 250;
          };

          touchpad = {
            tap = null;
          };

          mouse = {
            accel-profile = "flat";
          };
        };
        layout = {
          gaps = 5;

          focus-ring = {
            off = null;
          };

        };
    spawn-at-startup = ["${startupScript}/bin/start1"];
binds = {
    "Mod+G".spawn-sh = lib.getExe pkgs.ghostty;
    "Mod+W".spawn-sh = "${waybarReload}/bin/reloadwaybar";
    "Mod+V".spawn-sh = "${Stash}/bin/stash";
    "Mod+Shift+W".spawn-sh = "${killwaybar}/bin/killwaybar";
    "Mod+F".spawn-sh = lib.getExe pkgs.firefox;
    "Mod+R".spawn-sh = "rofi -show drun -show-icons";
    "Mod+Q".close-window = null;
    "Mod+Shift+Q".spawn-sh = lib.getExe pkgs.wlogout;
    "Mod+Tab".maximize-column = null;
    "Mod+Shift+Tab".fullscreen-window = null;
    "Mod+A".toggle-window-floating = null;
    "Mod+C".center-column= null;
    "Mod+H".focus-column-left = null;
    "Mod+L".focus-column-right = null;
    "Mod+K".focus-window-up = null;
    "Mod+J".focus-window-down = null;
    "Mod+Shift+H".move-column-left = null;
    "Mod+Shift+L".move-column-right = null;
    "Mod+Shift+K".move-window-up = null;
    "Mod+Shift+J".move-window-down = null;

    "Mod+1".focus-workspace = "w0";
    "Mod+2".focus-workspace = "w1";
    "Mod+3".focus-workspace = "w2";
    "Mod+4".focus-workspace = "w3";
    "Mod+5".focus-workspace = "w4";
    "Mod+6".focus-workspace = "w5";
    "Mod+7".focus-workspace = "w6";
    "Mod+8".focus-workspace = "w7";
    "Mod+9".focus-workspace = "w8";
    "Mod+0".focus-workspace = "w9";
    "Mod+M".spawn-sh ="wpctl set-mute -l @DEFAULT_SINK@ toggle" ;
    "Mod+S".spawn-sh ="wpctl set-volume -l @DEFAULT_SINK@ 5%-" ;
    "Mod+X".spawn-sh ="wpctl set-volume -l @DEFAULT_SINK@ 5%+";
    "Mod+P".spawn-sh ="${screenshot}";

    "Mod+Shift+1".move-column-to-workspace = "w0";
    "Mod+Shift+2".move-column-to-workspace = "w1";
    "Mod+Shift+3".move-column-to-workspace = "w2";
    "Mod+Shift+4".move-column-to-workspace = "w3";
    "Mod+Shift+5".move-column-to-workspace = "w4";
    "Mod+Shift+6".move-column-to-workspace = "w5";
    "Mod+Shift+7".move-column-to-workspace = "w6";
    "Mod+Shift+8".move-column-to-workspace = "w7";
    "Mod+Shift+9".move-column-to-workspace = "w8";
    "Mod+Shift+0".move-column-to-workspace = "w9";


    };
    workspaces = let
          settings = {layout.gaps = 5;};
        in {
          "w0" = settings;
          "w1" = settings;
          "w2" = settings;
          "w3" = settings;
          "w4" = settings;
          "w5" = settings;
          "w6" = settings;
          "w7" = settings;
          "w8" = settings;
          "w9" = settings;
        };
};
};
};

}
