{
  description = "Nix flake for worker script";

  inputs = {
     nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.writeShellApplication {
        name = "worker";
        runtimeInputs = with pkgs; [ util-linux coreutils bc ];
        text = builtins.readFile ./src/worker;
      };

      # An overlay so it can be consumed via `pkgs.worker`
      overlays.default = final: prev: {
        worker = self.packages.${system}.worker;
      };
    };
}

