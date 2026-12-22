{
  description = "Reproduce the divisor partition checks and typeset the paper";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ];
    in {
      devShells = nixpkgs.lib.genAttrs systems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          tools = with pkgs; [
            (python3.withPackages (ps: [ ps.sympy ]))
            (texliveSmall.withPackages (tex: [ tex.latexmk ]))
            poppler-utils
          ];
        in {
          # Rebuild the paper and run the finite checks without installing Lean.
          paper = pkgs.mkShell { packages = tools; };
          default = pkgs.mkShell { packages = tools ++ [ pkgs.lean4 ]; };
        });
    };
}
