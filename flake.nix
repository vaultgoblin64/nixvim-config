{
  description = "Shared nixvim configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixvim.url = "github:nix-community/nixvim";
  };

  outputs = {
    nixpkgs,
    nixvim,
    ...
  }: {
    homeModules.default = {
      imports = [
        nixvim.homeModules.nixvim
        ./default.nix
      ];
    };
  };
}
