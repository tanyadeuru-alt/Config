{self, inputs, ...}: {

flake.nixosModules.ShugoConfig = { pkgs, lib, ... }: {

imports = [
      self.nixosModules.ShugoHardware
      self.nixosModules.mango
       self.nixosModules.Waybar
       self.nixosModules.shugoNeovim
       self.nixosModules.shugoYazi
       self.nixosModules.shugoDunst
       self.nixosModules.ShugoNiri
       self.nixosModules.ShugoNh
       self.nixosModules.ShugoStash
       self.nixosModules.enviromentPkgs

    ];
 # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  #laptop lid
  services.logind.settings.Login.HandleLidSwitch= "ignore";
  #touchscreen doenst work help
  services.buffyboard.settings.input.touchscreen.enable = true;
  #Garbage collect at 3 am

  networking.hostName = "Shugo"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Colombo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  services.xserver.enable = true;
# services.mako.enale= true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = false;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable bluethoot
  hardware.bluetooth.enable = true;
#Added ts from reddit dont ask what it does
services.udev.packages = [ pkgs.alsa-utils ];

	systemd.services.alsa-store =
		{ description = "Store Sound Card State";
			wantedBy = [ "multi-user.target" ];
			unitConfig.RequiresMountsFor = "/var/lib/alsa";
			unitConfig.ConditionVirtualization = "!systemd-nspawn";
			serviceConfig = {
				Type = "oneshot";
				RemainAfterExit = true;
				ExecStart = "${pkgs.coreutils}/bin/mkdir -p /var/lib/alsa";
				ExecStop = "${pkgs.alsa-utils}/sbin/alsactl store --ignore";
			};
		};
  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa = {
	enable = true;
	support32Bit = true;
    };
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

documentation.nixos.enable = false;
services.power-profiles-daemon.enable = true;
nix.nixPath = ["nixpkgs=/etc/channels/nixpkgs"];

nixpkgs.overlays = [
    (final: prev: {
        openldap = prev.openldap.overrideAttrs(_:{
        doCheck = false;
        });

    })

];
  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mcyeetmaster890 = {
    isNormalUser = true;
    description = "mcyeetmaster890";
    extraGroups = [ "networkmanager" "wheel" ];
    # i pust this here dont know what i am doing passwd ="minecraft42069days";
    packages = with pkgs; [
	neovim
	firefox
	nil
	lua-language-server
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  programs.neovim.enable = true;
  
 #programs.hyprland.enable = true;
 #programs.hyprland.package = inputs.hyprland.packages."${pkgs.system}".hyprland;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [pkgs.xdg-desktop-portal-gtk];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

#flakes
nix.settings.experimental-features = ["nix-command" "flakes"];
services.openssh.enable = true;
programs.steam.enable = true;
# environment.systemPackages = with pkgs; [
#   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
#   wget
#   rustup
#   neovim
#   python3
#   git 
#   gcc
#   ani-cli
#   lldb
#   openssh
#   lua
#   zellij
#   nil
#   yt-dlp
#   ffmpeg
#   temurin-bin
#   alsa-utils
#   vlc
#   unzip
#   discord
#   steam
#   qbittorrent
#   lutris
#   wineWow64Packages.unstableFull
#   ripgrep
#   nushell    
#   zoxide
#   #hyprland stuff
#   libnotify
#   dunst
#   awww
#   rofi
#   blueman
#   networkmanagerapplet

#   (yazi.override {
#   	_7zz = _7zz-rar;  # Support for RAR extraction
#   })
#   ghostty
#   fastfetch
#   imagemagick
#   python313Packages.setuptools
#   cava
#   mprocs
#   mask
#   wlr-randr
#   manga-tui
#   wev
#   grim
#   slurp
#   satty
#   keyd
#   wlogout
#   wlsunset
#   libinput
#   htop-vim
#   inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
#   protonvpn-gui
#];

  
fonts.packages = with pkgs; [


];

   

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?


};

}
