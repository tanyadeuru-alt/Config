{self,inputs,...}: {

flake.nixosModules.shugoDunst = {pkgs, lib, ...}: {

services.dunst = {
      enable = true;
      settings = {
      global = {
          width=200;
          height=500;
          corner_radius = 20;
          font_size = 20;
           origin = "top-right";
           offset = "30x20";
           gap_size = 3;
      };

   urgency_normal = {
        background = "#282828";
        foreground = "#ebdbb2";
        timeout = 10;
 };
    urgency_critical = {
         background = "#cc241d";
         foreground = "#ebdbb2";
         timeout = 10;
  };

      };

    };

};

}
