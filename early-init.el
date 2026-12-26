;;; early-init.el --- Early initialization -*- lexical-binding: t; -*-
;;; Commentary:
;; Package archives are configured before package.el initializes so that
;; use-package declarations in init.el can install packages on first start.
;;; Code:

(require 'package)

(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/")
             t)
(add-to-list 'package-archives
             '("nongnu" . "https://elpa.nongnu.org/nongnu/")
             t)

(setq package-archive-priorities
      '((gnu          . 4)
        (nongnu       . 3)
        (melpa        . 1)))

(provide 'early-init)
;;; early-init.el ends here
