;;; customFacesInit.el --- Fonts and pitch faces -*- lexical-binding: t; -*-
;;; Commentary:
;; Persian-friendly fonts and per-buffer switching between proportional and
;; fixed-pitch text.
;;; Code:

(add-to-list 'default-frame-alist '(font . "VazirCodeNerdFont-16"))

(defun zzgraph/fixed-pitch-mode ()
  "Show the current buffer with the fixed-pitch face."
  (interactive)
  (buffer-face-mode -1))

(defun zzgraph/variable-pitch-mode ()
  "Show the current buffer with the variable-pitch face."
  (interactive)
  (buffer-face-mode t))

(defun toggle-pitch (&optional arg)
  "Switch between the `fixed-pitch' face and the `variable-pitch' face."
  (interactive "P")
  (buffer-face-toggle 'variable-pitch))

(defun zzgraph/setup-fonts (&optional frame)
  "Configure default faces for FRAME when it is a graphical frame."
  (when (display-graphic-p frame)
    (let ((target (or frame (selected-frame))))
      (with-selected-frame target
        (set-face-font 'default "VazirCodeNerdFont-16")
        (set-face-font 'variable-pitch "Vazirmatn-16")
        (copy-face 'default 'fixed-pitch)))))

(zzgraph/setup-fonts)
(add-hook 'after-make-frame-functions #'zzgraph/setup-fonts)

(dolist (hook '(text-mode-hook
                dired-mode-hook
                calendar-mode-hook
                org-agenda-mode-hook
                shell-mode-hook
                eshell-mode-hook
                bs-mode-hook))
  (add-hook hook #'zzgraph/fixed-pitch-mode))

(dolist (hook '(w3m-mode-hook
                org-mode-hook
                eww-mode-hook))
  (add-hook hook #'zzgraph/variable-pitch-mode))

(provide 'customFacesInit)
;;; customFacesInit.el ends here
