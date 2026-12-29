;; -*- lexical-binding: t; -*-
(setq theme-preferences '(gotham junio flatland twilight))

(require 'cl)

(use-package gotham-theme :defer t)
(use-package flatland-theme :defer t)
(use-package sublime-themes :defer t)

;; load the first available theme
(when window-system
  (let* ((themes (custom-available-themes))
         (theme (some (lambda (x) (memq x themes)) theme-preferences)))
    (when theme (load-theme (car theme)))))
