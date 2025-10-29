{
  inputs = {
    nixpkgs.url = "nixpkgs";
    fenix.url   = "github:nix-community/fenix";
  };

  outputs = { self, nixpkgs, fenix, ... }:
  let
    system = builtins.currentSystem;
    pkgs   = import nixpkgs { inherit system; };
    fx     = fenix.packages.${system};
    tc     = fx.stable.toolchain;   # or: fx.nightly.toolchain / fx.beta.toolchain
  in {
    devShells.default = pkgs.mkShell {
      packages = [
        pkgs.helix          # from nixpkgs
        tc.rustc            # from fenix (same channel set above)
        tc.cargo
        tc.clippy
        tc.rustfmt
        fx.rust-analyzer    # matches the toolchain
      ];
    };
  };
}

