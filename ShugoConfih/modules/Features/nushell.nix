{self,inputs,...}: {
#TODO figure out how to do ts gang </3

perSystem = {pkgs, ...}: {
packages.nushell = inputs.wrapper-modules.wrappers.nushell.wrap   {
  inherit pkgs;

  "config.nu".content = ''
   $env.config.edit_mode = 'vi'
  '';

    };
  };
}


