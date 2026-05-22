{self,inputs,...}: {

flake.nixosModules.mango = {pkgs, lib, ...}: {

programs.mangowc = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.shugoMango;
    };

};

perSystem = {pkgs,lib,self', ...}:let
#get a wallpaper of her in a micro bikini you retard
startupScript =  pkgs.pkgs.writeShellScriptBin "start" /*bash*/'' 

    awww-daemon  &
    awww img ShugoWallpaper.jpg --resize fit &

    ${lib.getExe self'.packages.shugoWaybar}  &
    nm-applet&
    blueman-applet&
    dunst  &
    stash watch&
'';


waybarReload =  pkgs.pkgs.writeShellScriptBin "reloadwaybar" '' 
    ${lib.getExe self'.packages.shugoWaybar}&
'';

killwaybar =  pkgs.pkgs.writeShellScriptBin "killwaybar" '' 
    pkill waybar&
'';

Stash =  pkgs.pkgs.writeShellScriptBin "stash" '' 
    stash list | rofi -dmenu -display-columns 2| stash decode |  stash-copy

'';

screenshot =  pkgs.pkgs.writeShellScriptBin "screenshot" '' 

grim -g "$(slurp)" - | satty --early-exit --action-on-enter save-to-file --right-click-copy --filename - --output-filename ~/.screenshots/$(date '+%y-%d:%m-%H:%M').png

'';



in
 {
packages.shugoMango = inputs.wrapper-modules.wrappers.mangowc.wrap   {
inherit pkgs;
#use some thig like this dipshit
#bind = SUPER,f, spawn, ${lib.getExe pkgs.firefox}
#TODO use settings instead
settings = {
    exec-once = ["${startupScript}/bin/start"];

    repeat_rate = 40;
    repeat_delay = 250;


    blur = 1;
    blur_optimized = 1;
    blur_params = {
     radius = 5;
     num_passes = 2;
    };
    border_radius = 15;
    focused_opacity = 1.0;

    animation_curve = {
        open=      "0.77, -0.18, 0.09, 0.97";
        move=      "0.77, -0.18, 0.09, 0.97";
        tag=       "0.77, -0.18, 0.09, 0.97";
        close=     "0.77, -0.18, 0.09, 0.97";
        focus=     "0.77, -0.18, 0.09, 0.97";
        opafadein= "0.77, -0.18, 0.09, 0.97";
        opafadeout= "0.77, -0.18, 0.09, 0.97";
    
    };

    animation_duration = {
        open=      "500";
        move=      "300";
        tag=       "300";
        close=     "200";
        focus=     "200";
    };

    new_is_master=0;
    enable_hotarea=0;
    warpcursor=0;
    sloppyfocus=1;
    axis_bind_apply_timeout=100;
    drag_tile_to_tile=1;
    enable_floating_snap=0;
    snap_distance=30;
    gappov = 5;
    scroller_structs=10;
    scroller_default_proportion=0.5;
    bind = [
        "SUPER,r, spawn, rofi -show drun -show-icons "
        "SUPER,f, spawn, ${lib.getExe pkgs.firefox}"
        "SUPER,g, spawn,  ghostty"
        "SUPER,TAB,togglemaximizescreen"
        "SUPER, m,setkeymode,move"
        "SUPEr+SHIFT, r,setkeymode,resize"
        "SUPER,s,setlayout,scroller"
        "SUPER,t,setlayout,tile"
        "SUPER,c,setlayout,center_tile"
        "SUPER,n,setlayout,switch_layout"
                                                         
        "SUPER,w, spawn_shell, ${waybarReload}/bin/reloadwaybar"
        "SUPER,v, spawn_shell, ${Stash}/bin/stash"
        "SUPER+SHIFT,w, spawn_shell, ${killwaybar}/bin/killwaybar"
        "SUPER+SHIFT,q, spawn, ${lib.getExe pkgs.wlogout}"
        "NONE,code:218, spawn_shell, ${screenshot}/bin/screenshot"
        "SUPER,j,focusstack,next"
        "SUPER,k,focusstack,prev"
        "SUPER,h,focusdir,left"
        "SUPER,l,focusdir,right"
        "SUPER,q, killclient"
        "SUPER,a,togglefloating"
        "SUPER,z, zoom"
        "SUPER+SHIFT,code:39,tagtoleft"
        "SUPER+SHIFT,code:42,tagtoright"
        "SUPER,1,comboview,1"
        "SUPER,2,comboview,2"
        "SUPER,3,comboview,3"
        "SUPER,4,comboview,4"
        "SUPER,5,comboview,5"
        "SUPER,6,comboview,6"
        "SUPER,7,comboview,7"
        "SUPER,8,comboview,8"
        "SUPER,9,comboview,9"
        "SUPER+SHIFT,k,exchange_client,up"
        "SUPER+SHIFT,j,exchange_client,down"
        "SUPER+SHIFT,h,exchange_client,left"
        "SUPER+SHIFT,l,exchange_client,right"
        "NONE,code:123,spawn,wpctl set-volume @DEFAULT_SINK@ 5%+"
        "NONE,code:122,spawn,wpctl set-volume @DEFAULT_SINK@ 5%-"
        "NONE,code:121,spawn,wpctl set-mute @DEFAULT_SINK@ toggle"

    ];

    tagrule = [
        "id:1,layout_name:center_tile"
        "id:2,layout_name:scroller"
        "id:3,layout_name:scroller"
        "id:4,layout_name:tile"
        "id:5,layout_name:tile"
        "id:6,layout_name:tile"
        "id:7,layout_name:tile"
        "id:8,layout_name:tile"
        "id:9,layout_name:tile"

    ];

    keymode = {
      move = {
      bind = [
        "NONE,h,smartmovewin, left"
        "NONE,j,smartmovewin, down"
        "NONE,k,smartmovewin, up"
        "NONE,l,smartmovewin, right"
        "NONE, e,setkeymode,default"
      ];
      };
      resize = {
      bind = [
        "NONE,h,resizewin, -10, 0"
        "NONE,j,resizewin, 0, 10"
        "NONE,k,resizewin, 0, -10"
        "NONE,l,resizewin, 10, 0"
        "NONE, e,setkeymode,default"
      ];
      };
    };


};
};
};

}
