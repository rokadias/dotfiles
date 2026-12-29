;; -*- lexical-binding: t; -*-
(use-package haskell-mode :defer t)

(add-hook 'haskell-mode-hook 'turn-on-haskell-simple-indent)
(add-hook 'haskell-mode-hook 'turn-on-haskell-doc)
