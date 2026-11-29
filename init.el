;;; -*- lexical-binding: t; -*-

(require 'package)
;; Add package archives
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")
        ;; Optional: use melpa-stable instead of/alongside melpa
        ;; ("melpa-stable" . "https://stable.melpa.org/packages/")
        ))
;; Initialize package system
(package-initialize)

;; Refresh package contents if this is a fresh setup
(unless package-archive-contents
  (package-refresh-contents))

(menu-bar-mode -1)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(global-display-line-numbers-mode 1)
(setq inhibit-startup-screen t)

(defvar my/modules '("custom-functions" "packages" "keybinds" "mac" "languages")
  "Config modules in el-files/, loaded in this order.")

(dolist (m my/modules)
  (load (expand-file-name (concat "el-files/" m) user-emacs-directory)))

(when (my/font-available "JetBrains Mono")
  (set-face-attribute 'default nil
		      :font "JetBrains Mono"
		      :height 110
		      :weight 'regular)
  (set-face-attribute 'fixed-pitch nil
		      :font "JetBrains Mono"
			  :height 110
			  :weight 'regular))

(add-hook 'after-make-frame-functions 'my/setup-nerd-icons)
(add-hook 'after-init-hook 'my/setup-nerd-icons)


(when (eq system-type 'gnu/linux)
  (add-to-list 'default-frame-alist '(alpha-background . 90)))

(setq use-file-dialog nil)        ;; No file dialog
(setq use-dialog-box nil)         ;; No dialog box
(setq pop-up-windows nil)         ;; No popup windows

(setq backup-directory-alist '((".*" . "~/.cache/emacs/saves/")))
(setq auto-save-file-name-transforms '((".*" "~/.cache/emacs/saves/" t)))
(setq doc-view-cache-directory "~/.cache/emacs/docview")
(setq create-lockfiles nil)

(setq-default c-basic-offset 4)
(setq-default tab-width 4)

;; Move customization variables to a separate file and load it
(setq custom-file (locate-user-emacs-file "custom-vars.el"))
(load custom-file 'noerror 'nomessage)

(electric-pair-mode 1)            ;; Inserts matching closing characters
(show-paren-mode 1)               ;; Highlights matching ()

(setq org-hide-leading-stars t)

(setq org-startup-indented t)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((python     . t)
   (C          . t)
   (emacs-lisp . t)
   (shell      . t)))

;; Close the buffer when the shell exits.
(setq eshell-destroy-buffer-when-process-dies t)

;; No line numbers in eshell
(add-hook 'eshell-mode-hook (lambda () (display-line-numbers-mode -1)))


(if (> emacs-major-version 30)
    (setq speedbar-prefer-window t))

(setq speedbar-use-images t)
(setq speedbar-directory-unshown-regexp "^$")


;; Scroll the compilation buffer to follow output
(setq compilation-scroll-output t)

;; Change prefilled compile command
(setq compile-command "")

;; Disable backups and lock files for remote files.
(add-to-list 'backup-directory-alist (cons tramp-file-name-regexp nil))
(setq remote-file-name-inhibit-locks t)

;; Let ~/.ssh/config ControlMaster settings apply instead of TRAMP's own.
(setq tramp-use-connection-share nil)

(setq ido-enable-flex-matching t)
(setq ido-everywhere t)
(ido-mode 1)
