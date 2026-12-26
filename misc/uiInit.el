;;; uiInit.el --- Theme, modeline and interface -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(use-package gruvbox-theme
  :config
  (load-theme 'gruvbox-light-medium t))

(use-package doom-modeline
  :config
  (doom-modeline-mode 1)
  (setq doom-modeline-enable-word-count t)
  (add-to-list 'doom-modeline-continuous-word-count-modes 'fundamental-mode))

(dolist (mode '(tool-bar-mode
                menu-bar-mode
                scroll-bar-mode))
  (when (fboundp mode)
    (funcall mode -1)))

(when (fboundp 'tooltip-mode)
  (tooltip-mode -1))

(setq-default cursor-type 'bar)
(add-to-list 'default-frame-alist '(fullscreen . maximized))

(provide 'uiInit)
;;; uiInit.el ends here
