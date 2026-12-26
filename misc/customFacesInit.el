;;; customeFacesInit.el --- My Custome fonts
;;;
;;; Commentary:
;;; Code:
(add-to-list 'default-frame-alist '(font . "Vazir Code-13"))
(defun zzgraph/fix-fontset (&optional frame)
  "Add Symbola font to the fontset of FRAME for emoji symbols."
  (when (display-graphic-p frame)
    (set-fontset-font "fontset-default" '(#x10000 . #x1ffff) "Symbola-13")))
(zzgraph/fix-fontset)
(add-hook 'after-make-frame-functions 'zzgraph/fix-fontset)

(provide 'customFacesInit)
;;; customFacesInit.el ends here

