(use-package moonbit-ts-mode
  :mode ("\\.mbt\\(?:i\\|p\\)?\\'"
         "/moon\\.pkg\\'")
  :config
  (add-to-list 'project-vc-extra-root-markers "moon.mod.json")
  (add-to-list 'treesit-language-source-alist
               '(moonbit "https://github.com/moonbitlang/tree-sitter-moonbit.git"
                         "main" "src"))
  (add-to-list 'treesit-language-source-alist
               '(moonbit_mbtp "https://github.com/moonbitlang/tree-sitter-moonbit.git"
                              "main" "grammars/mbtp/src"))
  (when (fboundp 'treesit-ensure-installed)
    (treesit-ensure-installed 'moonbit)
    (treesit-ensure-installed 'moonbit_mbtp))
  (defun tirimia/moonbit-setup ()
    "To the moon."
    (interactive)
    (eglot-ensure))
  :hook (moonbit-ts-mode . tirimia/moonbit-setup))
