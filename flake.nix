{
  description = "Try all cubical & modal type theories";

  nixConfig = {
    extra-substituters = [
      "https://mikan.cachix.org"
    ];
    extra-trusted-public-keys = [
      "mikan.cachix.org-1:l1i58iAKFlQr1VcWPaYXExVYoVVPx8vXs+jfEttRFhA="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        agdaWithPkgs = pkgs.agda.withPackages (p: [
          p.standard-library
          p.cubical
        ]);
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            agdaWithPkgs
            pkgs.just
            pkgs.cachix
          ];

          shellHook = ''
            for d in mikan cooltt redtt smalltt cctt yacctt cubicaltt anders rzk narya hyperion-tt NumLin; do
              for sub in result/bin result-bin/bin; do
                if [ -d "$PWD/$d/$sub" ]; then
                  export PATH="$PWD/$d/$sub:$PATH"
                fi
              done
            done
          '';
        };
      }
    );
}
