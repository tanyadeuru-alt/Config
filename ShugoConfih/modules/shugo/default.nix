{self, inputs, ...}: {

flake.nixosConfigurations.Shugo = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.ShugoConfig
      ];
  };

}
