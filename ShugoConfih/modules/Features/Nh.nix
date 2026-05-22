{self,inputs,...}: {

flake.nixosModules.ShugoNh = {pkgs, lib, ...}: {

  environment.systemPackages = with pkgs; [
  nh
  tofi
  ];
programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
  #  env = {

    flake = "home/mcyeetmaster890/ShugoConfig"; # sets NH_OS_FLAKE variable for you
  #  };
  };

};

}
