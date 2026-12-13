# Builds the Neovim config as a standalone package (`nix run .#nvim`) and installs it through home-manager.
{ inputs, self, ... }:
{
  imports = [ inputs.nixvim.flakeModules.default ];

  # Turn every nixvimConfiguration into `packages.<name>`, plus a startup test at `checks.<name>`.
  nixvim = {
    packages.enable = true;
    checks.enable = true;
  };

  perSystem = { system, pkgs, ... }: {
    nixvimConfigurations = {
      default = inputs.nixvim.lib.evalNixvim {
        inherit system;
        #NOTE: import all nixvimModules
        modules = map (name: self.nixvimModules.${name}) (builtins.attrNames self.nixvimModules);
        # modules = [
        #   self.nixvimModules.default
        #   # Build from this flake's nixpkgs; without it nixvim warns about the `follows` and the startup check fails
        #   { nixpkgs.pkgs = pkgs; }
        # ];
      };
    };
  };
}
