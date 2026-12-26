;;; completionInit.el --- Minibuffer completion -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(use-package vertico
  :config
  (vertico-mode 1))

(use-package orderless
  :config
  (setq completion-styles '(orderless flex basic partial-completion))
  (setq orderless-component-separator #'orderless-escapable-split-on-space)
  (setq completion-category-defaults nil)
  (setq completion-category-overrides
        '((file (styles basic partial-completion)))))

(use-package marginalia
  :config
  (marginalia-mode 1))

(provide 'completionInit)
;;; completionInit.el ends here
