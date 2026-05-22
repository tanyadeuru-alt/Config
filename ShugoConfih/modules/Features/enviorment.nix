
{self,inputs, lib,...}: {



 perSystem  = {pkgs,lib,self', ...}: {

    packages = {
    environment = inputs.wrappers.lib.wrapPackage {
      inherit pkgs;
       package = self'.packages.nushell;
      runtimeInputs = [
        # nix
        pkgs.nil
        pkgs.nixd
        pkgs.statix
        pkgs.alejandra
        pkgs.manix
        pkgs.nix-inspect
        pkgs.fish
        ];
        };

    };
 };

}
