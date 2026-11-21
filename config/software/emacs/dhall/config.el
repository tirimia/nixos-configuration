(use-package dhall-mode
  :config
  (defun tirimia/dhall-setup ()
    "Totality achieved."
    (interactive)
    (eglot-ensure))
  (add-hook 'dhall-mode-hook #'tirimia/dhall-setup))
