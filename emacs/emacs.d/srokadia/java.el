;; -*- lexical-binding: t; -*-
(defconst srokadia/java-25-home "/usr/lib/jvm/java-25-openjdk")
(defconst srokadia/java-17-home "/usr/lib/jvm/java-17-openjdk")

(defun srokadia/eglot-java-init-opts (_server _eglot-java-eclipse-jdt)
  "jdtls settings: Java 25 by default, with Java 17 available as a runtime.
eglot-java's own :settings are replaced wholesale by this, so :home and
:import repeat what it would otherwise send."
  `(:settings
    (:java
     (:home ,srokadia/java-25-home
      :import (:gradle (:enabled t :wrapper (:enabled t)))
      :configuration
      (:runtimes [(:name "JavaSE-25" :path ,srokadia/java-25-home :default t)
                  (:name "JavaSE-17" :path ,srokadia/java-17-home)])))))

(use-package eglot-java
  :hook (java-mode . eglot-java-mode)
  :init
  ;; Run jdtls itself on Java 25 regardless of which java is on PATH.
  (setq eglot-java-java-program (concat srokadia/java-25-home "/bin/java"))
  ;; Must be a symbol: eglot-java checks it with `fboundp'.
  (setq eglot-java-user-init-opts-fn 'srokadia/eglot-java-init-opts))
