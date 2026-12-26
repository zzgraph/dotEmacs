;;; googleTranslateInit.el --- Google Translate configuration -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(use-package google-translate
  :config
  (require 'google-translate-default-ui)
  (setq google-translate-default-source-language "en"
        google-translate-default-target-language "fa")
  (global-set-key (kbd "C-c t") #'google-translate-at-point)
  (global-set-key (kbd "C-c T") #'google-translate-query-translate)
  (add-to-list 'display-buffer-alist
               '((derived-mode . google-translate-mode)
                 (display-buffer-reuse-mode-window display-buffer-below-selected)
                 (dedicated . t)
                 (window-height . 0.25))))

(provide 'googleTranslateInit)
;;; googleTranslateInit.el ends here
