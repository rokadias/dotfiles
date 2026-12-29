;;; delete everything up to a certain char  -*- lexical-binding: t; -*-
(global-set-key [(meta z)] 'back-zap-to-char)

;;; Comment and uncomment regions
(global-set-key [?\C-#]      'comment-region)
(global-set-key [?\C-\M-#] 'uncomment-region)

;;; Scrolling
(defun down-three () (interactive) (scroll-down 3))
(defun up-three () (interactive) (scroll-up 3))
(global-set-key [mouse-4] 'down-three)
(global-set-key [mouse-5] 'up-three)

(global-set-key (kbd "M-m") 'compile-override)

(global-set-key [(control c) (r)] 'revert-buffer)

;; Remapping beginning-of-line
(global-set-key [home] 'smart-beginning-of-line)
(global-set-key [(control a)] 'smart-beginning-of-line)

;; window movement
(global-set-key [(control x) (O)] 'reverse-other-window)
(global-set-key [(meta g) (b)] 'switch-to-window-buffer)

;; Emacs Forward, Back, Up, Down
(global-set-key [(control x) (F)] 'windmove-right)
(global-set-key [(control x) (B)] 'windmove-left)
(global-set-key [(control x) (P)] 'windmove-up)
(global-set-key [(control x) (N)] 'windmove-down)
(global-set-key (kbd "C-c C-n") '(lambda () (interactive) (toggle-zoom-frame) (global-display-line-numbers-mode 'toggle)))

;; Kill Ring
(global-set-key (kbd "C-M-SPC") 'mark-current-sexp)
(global-set-key (kbd "C-M-w") 'kill-ring-save-sexp)
(global-set-key (kbd "C-M-y") 'yank-pop-sexp)
(global-set-key (kbd "C-; C-w") 'er-copy-file-name-to-clipboard)

;; isearch
(global-set-key (kbd "M-s") 'isearch-forward-symbol-at-point)

;; Window Fiting
(global-set-key (kbd "C-x 7") 'fit-window-to-buffer)

;; Comparing
(global-set-key [(control c) (b)] 'ediff-buffers)

;; Find-in-files
(global-set-key [(control x) (control meta f)] 'find-file-in-repository)
(global-set-key [(control x) (control meta F)] 'find-file-in-repository-other-window)
(global-set-key [(control c) (control r)] 'rgrep)

;; Files/Buffers
(global-set-key (kbd "C-x C-S-b") 'rename-buffer)
(global-set-key (kbd "C-x C-S-v") 'rename-file)

;; org
(global-set-key [(control c) (l)] 'org-store-link)
(global-set-key [(control c) (a)] 'org-agenda)

(use-package multiple-cursors
  :bind (("C-S-c C-S-c" . mc/edit-lines)
         ("C-M-k" . mc/mark-next-like-this)
         ("C-M-j" . mc/mark-previous-like-this)
         ("C-c C-k" . mc/mark-all-like-this)))

(use-package helm
  :bind (("M-x" . helm-M-x)
         ("C-M-/" . helm-dabbrev)))

(use-package string-inflection
  :bind ("C-c C-u" . string-inflection-underscore))

(use-package eglot
  :demand t
  :bind (:map eglot-mode-map
              ("C-; C-." . eldoc)
              ("C-; C-b" . eglot-find-typeDefinition)
              ("C-; C-k" . xref-find-references)
              ("C-; C-r" . eglot-rename)
              ("C-; C-i" . eglot-code-actions)))

(use-package lsp-ui
  :demand t
  :bind (:map lsp-ui-imenu-mode-map
              ("p" . up)
              ("n" . down)
              ("M-p" . lsp-ui-imenu--prev-kind)
              ("M-n" . lsp-ui-imenu--next-kind)))

;; uuidgen
(global-set-key (kbd "C-x g") '(lambda () (interactive) (insert (trim-string (shell-command-to-string "sequuid")))))

;; Presenting in screenshare
(global-set-key (kbd "C-x <C-M-return>") '(lambda () (interactive) (text-scale-adjust 2)))

;; VC commands
(require 'vc)
(require 'vc-dir)
(defun custom-git-bindings ()
  (global-set-key (kbd "C-x v w") 'vc-git-checkout-branch)
  (global-set-key (kbd "C-x v .") 'vc-git-rebase)
  (global-set-key (kbd "C-x v <") 'vc-git-rebase-continue)
  (global-set-key (kbd "C-x v o") 'vc-git-retrieve-main-branch)
  (global-set-key (kbd "C-x v a") 'vc-git-add-manually)
  (global-set-key (kbd "C-x v >") 'vc-git-merge-main-branch)
  (global-set-key (kbd "C-x v ,") 'vc-git-merge-continue)
  (global-set-key (kbd "C-x v k") 'vc-git-merge-abort)
  (global-set-key (kbd "C-x v n") 'vc-new-gitlab-pr)
  (define-key vc-dir-mode-map (kbd "r") 'vc-retrieve-tag)
  (define-key vc-dir-mode-map (kbd "w") 'vc-git-checkout-branch)
  (define-key vc-dir-mode-map (kbd ".") 'vc-git-rebase)
  (define-key vc-dir-mode-map (kbd "<") 'vc-git-rebase-continue)
  (define-key vc-dir-mode-map (kbd ">") 'vc-git-merge-main-branch)
  (define-key vc-dir-mode-map (kbd ",") 'vc-git-merge-continue)
  (define-key vc-dir-mode-map (kbd "k") 'vc-git-merge-abort)
  (define-key vc-dir-mode-map (kbd "N") 'vc-new-gitlab-pr))
(custom-git-bindings)
(with-eval-after-load 'vc-dir (custom-git-bindings))

;; browser
(global-set-key (kbd "C-x g") 'eww)
(global-set-key (kbd "C-x <C-return>") 'browse-url)
(global-set-key (kbd "C-x <C-S-return>") 'browse-url-of-file)
