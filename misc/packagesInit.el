;;; packagesInit.el --- Active package list and installation -*- lexical-binding: t; -*-
;;; Commentary:
;; Only packages that are actually used are installed. Configurations for
;; other packages remain in misc/ as reference but are not loaded.
;;; Code:

(require 'package)
(require 'use-package)

(package-initialize)

(setq use-package-expand-minimally nil)

(defvar zzgraph/packages
  '(vertico
    orderless
    marginalia
    doom-modeline
    gruvbox-theme
    google-translate
    gptel
    typescript-mode))

(unless package-archive-contents
  (condition-case err
      (package-refresh-contents)
    (error (message "Could not refresh package archives: %s"
                    (error-message-string err)))))

(dolist (package zzgraph/packages)
  (unless (package-installed-p package)
    (condition-case err
        (package-install package)
      (error (message "Could not install package %s: %s"
                      package (error-message-string err))))))

(provide 'packagesInit)
;;; packagesInit.el ends here
