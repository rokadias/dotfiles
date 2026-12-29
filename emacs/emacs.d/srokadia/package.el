;; -*- lexical-binding: t; -*-
(require 'package)
(add-to-list 'package-archives
             '("gnu" . "http://elpa.gnu.org/packages/") t)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)
(package-activate-all)

;; Every `use-package' block installs its package if it is missing.
;; Built-in libraries say `:ensure nil'.
(require 'use-package)
(require 'use-package-ensure)
(setq use-package-always-ensure t)

;; Libraries that other files call directly.
(use-package dash :demand t)
(use-package s :demand t)
(use-package f :demand t)
(use-package ht :demand t)

