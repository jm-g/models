{
  description = "CLI and TUI for browsing AI models, benchmarks, and coding agents";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        version = (builtins.fromTOML (builtins.readFile ./Cargo.toml)).package.version;
      in {
        packages.default = pkgs.rustPlatform.buildRustPackage {
          pname = "models";
          inherit version;
          src = ./.;
          cargoLock.lockFile = ./Cargo.lock;
          meta = with pkgs.lib; {
            description = "CLI and TUI for browsing AI models, benchmarks, and coding agents";
            homepage = "https://github.com/arimxyer/models";
            license = licenses.mit;
            mainProgram = "models";
          };
        };
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [ rustc cargo rust-analyzer clippy rustfmt ];
        };
      });
}
