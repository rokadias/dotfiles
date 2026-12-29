;; -*- lexical-binding: t; -*-
(use-package restclient
  :demand t
  :mode (("\\.request\\'" . restclient-mode)
         ("\\.rest\\'" . restclient-mode))
  :bind (:map restclient-mode-map
              ("M-p" . restclient-jump-prev)
              ("M-n" . restclient-jump-next)))
