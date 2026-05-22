{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    
    nvf = {
        url = "github:notashelf/nvf"; 
         inputs.nixpkgs.follows = "nixpkgs"; 
    };

     home-manager = {
        url = "github:nix-community/home-manager";
        inputs.nixpkgs.follows = "nixpkgs";
     };

     stylix = { 
        url = "github:danth/stylix";
        inputs.nixpkgs.follows = "nixpkgs";
     };
     flake-parts = {
        url = "github:hercules-ci/flake-parts"; 
        inputs.nixpkgs.follows = "nixpkgs";
     };
      auto-cpufreq = {
            url = "github:AdnanHodzic/auto-cpufreq";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    hyprland.url = "github:hyprwm/Hyprland";
  };

  outputs = inputs@{ self, nixpkgs, nvf, flake-parts, ... }: {

#flake-parts.lib.mkFlake {inherit inputs;}
#{
#    imports = [
#    ./nvim.nix
#    ./nixos.nix
#    ];
#};
       
#nvim.nix
        packages.x86_64-linux.neovim =
       (nvf.lib.neovimConfiguration {
         pkgs = nixpkgs.legacyPackages.x86_64-linux;
         modules = [
           # Or move this to a separate file and add it's path here instead
 	
 	./nvf-config.nix
 	];
       })
       .neovim;
#nvim.nix

#nixos.nix
        nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
         specialArgs = {inherit inputs;};
         modules = [
         {nix.settings.experimental-features = ["nix-command" "flakes"];}
        #nvf.nixosModules.default 
         ./configuration.nix
 	({pkgs, ...}: {
             environment.systemPackages = [self.packages.${pkgs.stdenv.system}.neovim];
           })
            inputs.stylix.nixosModules.stylix
            inputs.auto-cpufreq.nixosModules.default
              ];
     };
#nixos.nix
   };

}
