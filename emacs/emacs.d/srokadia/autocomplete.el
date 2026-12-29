;; -*- lexical-binding: t; -*-
(use-package aider
  :config
  ;; For latest claude sonnet model
  (setq aider-args '("--model" "claude-sonnet-4-6" "--no-auto-accept-architect"))
  ;; (setenv "ANTHROPIC_API_KEY" <your-anthropic-api-key>)
  ;; Or gemini model
  ;; (setq aider-args '("--model" "gemini"))
  ;; (setenv "GEMINI_API_KEY" <your-gemini-api-key>)
  ;; Or chatgpt model
  ;; (setq aider-args '("--model" "o3"))
  ;; (setenv "OPENAI_API_KEY" "<your-open-ai-api-key>")
  ;; Or use your personal config file
  ;; (setq aider-args `("--config" ,(expand-file-name "~/.aider.conf.yml")))
  ;; ;;
  ;; Optional: Set a key binding for the transient menu
  (global-set-key (kbd "C-c a") 'aider-transient-menu) ;; for wider screen
  ;; or use aider-transient-menu-2cols / aider-transient-menu-1col, for narrow screen
  ;;(aider-magit-setup-transients)) ;; add aider magit function to magit menu
  (require 'aider-helm))

;; Loaded early because csharp.el and others use its variables; see yasnippet.el.
(use-package yasnippet :demand t)

;; Loaded before company so that `company-tide' also gets yasnippet below.
(use-package tide
  :demand t
  :bind (:map tide-mode-map
              ("C-; C-k" . tide-references)
              ("C-; C-r" . tide-rename-symbol)))

(defun company-backend-with-yas (backends)
  (if (and (listp backends) (memq 'company-yasnippet backends))
      backends
    (append (if (consp backends)
                backends
              (list backends))
            '(:with company-yasnippet))))

(use-package company
  :demand t
  :config
  (setq company-backends (mapcar #'company-backend-with-yas company-backends))
  (setq company-dabbrev-downcase 0)
  (setq company-idle-delay 0))
