;;; init.el --- Main Configuration for Emacs -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(defvar misc-settings-folder
  (expand-file-name "misc" user-emacs-directory))
(defvar personal-settings-folder
  (expand-file-name "personal" user-emacs-directory))

;; Emacs' own customize settings and private secrets live in personal/.
(setq custom-file
      (expand-file-name "custom.el" personal-settings-folder))

(make-directory personal-settings-folder t)
(load custom-file t t)
(load (expand-file-name "secrets.el" personal-settings-folder) t t)

(add-to-list 'load-path misc-settings-folder)

;; Active configuration modules. The other files in misc/ are kept as
;; reference configurations for packages that are not installed or used
;; anymore; they are intentionally not loaded here.
(require 'personal)
(require 'packagesInit)
(require 'customFacesInit)
(require 'generalInit)
(require 'uiInit)
(require 'completionInit)
(require 'googleTranslateInit)
(require 'gptelInit)

(provide 'init)
;;; init.el ends here

(put 'upcase-region 'disabled nil)
