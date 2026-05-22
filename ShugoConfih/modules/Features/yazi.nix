{self,inputs,...}: {

flake.nixosModules.shugoYazi = {pkgs, lib, ...}: {


  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings = {
          main = {
            capslock = "overload(control, esc)";
          };
        };
      };
    };
  };


programs.yazi = {
      enable = true;
      
      flavors = {gruvbox = ./gruvbox-dark.yazi;};
     
      plugins = {
        mount = pkgs.yaziPlugins.mount;

      };
      settings.yazi= {
      theme = {dark = "gruvbox";};
      shellWrapperName = "y";
          opener = {
              edit = [{run = ''nvim "$@"''; block = true;}  ]; 
              text = [{run = ''nvim "$@"''; block = true;}  ]; 
              play = [{run = ''vlc "$@"''; orphan = true;}  ]; 
          };  
        };

    };

};

}
