(use-package roc-ts-mode
  :mode "\\.roc\\'"
  :config
  ;; Modern tree-sitter-roc (for Roc 0.1+) removed uint/iint/decimal/natural nodes.
  (when-let* ((numbers-tail (memq 'numbers roc-ts--ts-font-lock-rules)))
    (setcar (cdr numbers-tail)
            '((int) @font-lock-number-face
              (xint) @font-lock-number-face
              (float) @font-lock-number-face)))
  (when (fboundp 'treesit-ensure-installed)
    (treesit-ensure-installed 'roc))
  (with-eval-after-load 'eglot
    (add-to-list 'eglot-server-programs
                 '(roc-ts-mode . ("roc" "experimental-lsp"))))
  (defun tirimia/roc-setup ()
    "Roc and roll."
    (interactive)
    (eglot-ensure))
  :hook (roc-ts-mode . tirimia/roc-setup))
