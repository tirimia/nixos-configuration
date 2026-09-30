{ inputs, ... }:
{
  flake.modules.darwin.general =
    { pkgs, ... }:
    {
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
      system.stateVersion = 6;
      security.pam.services.sudo_local.touchIdAuth = true;
      system.defaults.dock.autohide = true;
      # Let Determinate Nix own /etc/nix/nix.conf; this also forces nix.enable = false for us.
      # https://docs.determinate.systems/guides/nix-darwin/
      determinateNix.enable = true;
      nix.channel.enable = false;
      environment.etc."nix/registry.json".text = builtins.toJSON {
        version = 2;
        flakes = [
          {
            from = {
              type = "indirect";
              id = "nixpkgs";
            };
            to = {
              type = "path";
              path = inputs.nixpkgs.outPath;
              # narHash pins it so `nix flake metadata nixpkgs` doesn't need to reverify
              narHash = inputs.nixpkgs.narHash;
            };
          }
        ];
      };
      nix.nixPath = [ "nixpkgs=flake:nixpkgs" ];
      # Declarative equivalent of the old hand-written /etc/nix/nix.custom.conf.
      # Determinate Nix ignores nix.settings, so custom settings go here instead.
      determinateNix.customSettings = {
        trusted-users = [ "tirimia" ];
        nix-path = "nixpkgs=flake:nixpkgs";
      };
      fonts.packages = with pkgs; [
        iosevka-comfy.comfy-wide
        intel-one-mono
        fira-code
        source-code-pro
      ];
    };
}
