_: {
  flake.modules.homeManager.emacs-dhall =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        dhall
        haskellPackages.dhall-openapi
        dhall-lsp-server
        dhall-json
        dhall-yaml
      ];
      home.file.".config/emacs/init.el".text = builtins.readFile ./config.el;
    };
}
