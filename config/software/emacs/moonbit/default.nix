_: {
  flake.modules.homeManager.emacs-moonbit =
    { ... }:
    {
      home.file.".config/emacs/init.el".text = builtins.readFile ./config.el;
    };
}
