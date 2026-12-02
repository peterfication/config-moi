{
  description = "My nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, nixpkgs-unstable }:
  let
    system = "aarch64-darwin";
    chezmoiUrl = "https://github.com/peterfication/config-moi.git";
    environmentVariables = import ./environmentVariables.nix;
    loginItems = import ./loginItems.nix;
    localConfig = import ./local.nix;
    shellAliases = import ./shellAliases.nix;
    systemDefaults = import ./systemDefaults.nix;
    systemPackages = import ./systemPackages.nix;
    systemActivationScripts = import ./systemActivationScripts.nix;
    pkgsUnstable = import nixpkgs-unstable {
      inherit system;
    };
    configuration = { config, lib, pkgs, ... }: {
      nixpkgs.overlays = [
        (_final: prev: {
          # Work around a Darwin-specific direnv test failure at the pinned nixpkgs rev.
          direnv = prev.direnv.overrideAttrs (_old: {
            doCheck = false;
          });
        })
      ];

      environment.systemPackages = systemPackages {
        inherit pkgs pkgsUnstable;
      };
      fonts.packages = [
        pkgs.nerd-fonts.fira-code
      ];
      environment.shellAliases = shellAliases;
      environment.variables = environmentVariables {
        inherit pkgs pkgsUnstable;
      };

      launchd.user.agents = loginItems {
        inherit pkgsUnstable;
      };

      programs.zsh.enableCompletion = false;

      # A long-lived terminal can pass nix-darwin's environment guard across rebuilds.
      environment.etc.zshenv.text = lib.mkBefore ''
        if [[ -o rcs && -z "''${__ETC_ZSHENV_SOURCED-}" &&
              "''${__NIX_DARWIN_SET_ENVIRONMENT_DONE-}" != "${config.system.build.setEnvironment}" ]]; then
          unset __NIX_DARWIN_SET_ENVIRONMENT_DONE
        fi
      '';
      programs.zsh.shellInit = ''
        export __NIX_DARWIN_SET_ENVIRONMENT_DONE="${config.system.build.setEnvironment}"
      '';

      # Enable alternative shell support in nix-darwin.
      # programs.fish.enable = true;

      nix.enable = false;

      # Necessary for using flakes on this system.
      nix.settings.experimental-features = "nix-command flakes";

      # The platform the configuration will be used on.
      nixpkgs.hostPlatform = system;

      # Allow unfree packages, such as 1password-cli.
      nixpkgs.config.allowUnfree = true;

      # Enable touch ID authentication for sudo.
      security.pam.services.sudo_local = {
        touchIdAuth = true;
        reattach = true;
      };

      system.primaryUser = localConfig.systemPrimaryUser;

      # Set Git commit hash for darwin-version.
      system.configurationRevision = self.rev or self.dirtyRev or null;

      # Used for backwards compatibility, please read the changelog before changing.
      # $ darwin-rebuild changelog
      system.stateVersion = 6;

      system.defaults = systemDefaults;
      system.activationScripts = systemActivationScripts { inherit pkgs chezmoiUrl; };
    };
  in
  {
    # First time run:
    # sudo nix run nix-darwin/nix-darwin-25.11#darwin-rebuild -- --flake ~/.config/nix#simple switch

    # Following darwin builds:
    # sudo darwin-rebuild switch --flake ~/config/nix#simple
    darwinConfigurations."simple" = nix-darwin.lib.darwinSystem {
      modules = [ configuration ];
    };
  };
}
