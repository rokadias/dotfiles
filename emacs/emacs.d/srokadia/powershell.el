;; -*- lexical-binding: t; -*-
(use-package powershell
  :mode (("\\.ps1\\'" . powershell-mode) ; Powershell script
         (".*PowerShell.*\\'" . powershell-mode))
  :config
  (setq powershell-indent 2))
