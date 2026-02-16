{
  description = "Monorepo development shell for Raycast plugins";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f system);
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          python = pkgs.python3.withPackages (ps: [ ps.pillow ]);
          basePackages = with pkgs; [
            nodejs_22
            python
            git
            ripgrep
            fd
            jq
          ];
          shellHookBase = ''
            export MONOREPO_ROOT="$PWD"
            export RAYCAST_PLUGIN_ROOT="$MONOREPO_ROOT/plugins"

            # Make all plugin-local CLIs available in the shell.
            for d in "$RAYCAST_PLUGIN_ROOT"/*/node_modules/.bin; do
              if [ -d "$d" ]; then
                export PATH="$d:$PATH"
              fi
            done

            plugin-dev() {
              npm -w "plugins/$1" run dev
            }
            plugin-build() {
              npm -w "plugins/$1" run build
            }
            plugin-lint() {
              npm -w "plugins/$1" run lint
            }

            echo "Raycast plugins monorepo dev shell"
            echo "Quick commands:"
            echo "  npm run bootstrap"
            echo "  npm run build"
            echo "  npm run lint"
            echo "  plugin-dev pet-snippets"
          '';
        in
        {
          default = pkgs.mkShell {
            packages = basePackages;
            shellHook = shellHookBase;
          };

          pet-snippets = pkgs.mkShell {
            packages = basePackages;
            shellHook = ''
              ${shellHookBase}
              cd plugins/pet-snippets
              echo "Entered plugins/pet-snippets"
            '';
          };
        });
    };
}
