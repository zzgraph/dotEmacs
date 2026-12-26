;;; gptelInit.el --- GPTel configuration -*- lexical-binding: t; -*-
;;; Commentary:
;; API keys are loaded from personal/secrets.el so they stay out of git.
;;; Code:

(use-package gptel
  :config
  (setq gptel-default-mode 'org-mode)
  (when (bound-and-true-p zzgraph/gemini-api-key)
    (setq gptel-model 'gemini-2.5-flash-preview-04-17
          gptel-backend (gptel-make-gemini "Gemini"
                                          :key zzgraph/gemini-api-key
                                          :stream t))))

(provide 'gptelInit)
;;; gptelInit.el ends here
