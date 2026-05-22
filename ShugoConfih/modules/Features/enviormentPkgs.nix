
{self,inputs, lib,...}: {


flake.nixosModules.enviromentPkgs = {pkgs, lib, ...}: let
    selfpkgs = self.packages."${pkgs.system}";
  in 
  {
  environment.systemPackages = [
    #programming
   pkgs.wget
   pkgs.rustup
   pkgs.python3
   pkgs.git 
   pkgs.gcc
   pkgs.nil
   pkgs.lldb
   pkgs.openssh
   pkgs.lua
   pkgs.statix
   pkgs.nixd
   pkgs.zellij
   pkgs.alejandra
   pkgs.gowall

    #neovim
    pkgs.vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.

    #user stuff
   pkgs.htop-vim
   pkgs.btop
   pkgs.ani-cli
   pkgs.yt-dlp
   pkgs.ffmpeg
   pkgs.temurin-bin
   pkgs.alsa-utils
   pkgs.vlc
   pkgs.unzip
   pkgs.discord
   pkgs.steam
   pkgs.qbittorrent
   pkgs.lutris
   pkgs.wineWow64Packages.unstableFull
   pkgs.manga-tui

    #wayland stuff
   pkgs.libnotify
   pkgs.dunst
   pkgs.awww
   pkgs.rofi
   pkgs.blueman
   pkgs.networkmanagerapplet
   pkgs.wlogout
   pkgs.wlsunset
   pkgs.libinput

    #terminal stuff
    pkgs.ripgrep
    pkgs.zoxide
    (pkgs.yazi.override {
        _7zz =pkgs. _7zz-rar;  # Support for RAR extraction
    })
   pkgs.ghostty
   pkgs.fastfetch
   pkgs.imagemagick
   pkgs.python313Packages.setuptools
   pkgs.cava
   pkgs.mprocs
   pkgs.mask
   pkgs.wlr-randr
   pkgs.wev
    #screenshot stuff
   pkgs.grim
   pkgs.slurp
   pkgs.satty
   pkgs.keyd

    #internet
    #self.packages.${pkgs.stdenv.hostPlatform.system}.nushell
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    self.packages.${pkgs.stdenv.hostPlatform.system}.environment
    selfpkgs.nushell
    pkgs.protonvpn-gui
];

};

#perSystem  = {pkgs,lib,self', ...}: {
#packages= [
#self'.packages.nushell
#];
#
#};


}
