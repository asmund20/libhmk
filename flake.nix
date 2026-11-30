{
  description = "libhmk development shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      python = pkgs.python314.withPackages (
        ps: with ps; [
          pydantic
        ]
      );
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          python
          pkgs.git
          pkgs.platformio
        ];

        shellHook = ''
          export PYTHONPATH="${python}/${python.sitePackages}${
            if builtins.getEnv "PYTHONPATH" != "" then ":$PYTHONPATH" else ""
          }"
        '';
      };
    };
}
