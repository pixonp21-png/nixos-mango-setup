{
  description = "Minimal NixOS setup with MangoWM, Kitty and Firefox";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, mangowm, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };

      modules = [
        ./configuration.nix
        mangowm.nixosModules.mango
        ({ pkgs, ... }: {
          programs.mango.enable = true;
          programs.mango.addLoginEntry = false;

          environment.systemPackages = with pkgs; [
            kitty
            firefox
          ];
        })
      ];
    };
  };
}
