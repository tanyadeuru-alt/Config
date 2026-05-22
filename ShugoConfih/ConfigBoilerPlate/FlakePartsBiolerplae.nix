{self,inputs,...}: {

flake.nixosModules.x = {pkgs, lib, ...}: {

programs.x = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.shugox;
    };

};

perSystem = {pkgs, ...}: {
packages.shugox = inputs.wrapper-modules.wrappers.x.wrap   {
  inherit pkgs;

    };
  };
}


