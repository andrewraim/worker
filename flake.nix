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
      devShells.${system} = pkgs.mkShell {
        packages = with pkgs; [ util-linux ];
      };

      packages.${system} = {
        worker = pkgs.st.overrideAttrs (oldAttrs: {
          pname = "worker";
          version = "0.2.1";
          src = ./src/worker;
        });

        default = self.packages.${system}.worker;
      };

      # An overlay so it can be consumed via `pkgs.worker`
      overlays.default = final: prev: {
        worker = self.packages.${system}.worker;
      };
    };
}

