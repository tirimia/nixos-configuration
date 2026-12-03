_: {
  perSystem =
    { pkgs, ... }:
    {
      packages.roc = pkgs.callPackage ../../../../packages/roc.nix { };
    };

  flake.modules.homeManager.emacs-roc =
    { pkgs, ... }:
    let
      roc = pkgs.callPackage ../../../../packages/roc.nix { };
    in
    {
      home.packages = [
        roc
      ];

      programs.emacs.extraPackages =
        epkgs: with epkgs; [
          roc-ts-mode
        ];

      home.file.".config/emacs/init.el".text = builtins.readFile ./config.el;
    };
}
