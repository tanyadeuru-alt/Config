{self,inputs,pkgs,...}: {

flake.nixosModules.ShugoStash = {pkgs, lib,  ...}: 
let
in 
{
  environment.systemPackages =  [
inputs.stash.packages.${pkgs.stdenv.hostPlatform.system}.stash
  ];
  systemd.packages = [inputs.stash.packages.${pkgs.stdenv.hostPlatform.system}.stash];
};

}
