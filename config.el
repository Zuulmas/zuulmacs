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

(use-package evil
  :ensure t
  :init
  (setq evil-want-integration t)
  (setq evil-want-keybinding nil)
  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :ensure t
  :config
  (evil-collection-init))

(use-package general
  :ensure t
  :config
  (general-evil-setup)

  (general-create-definer my-leader-keys
    :states '(normal insert visual emacs)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "C-SPC") ;; access leader in insert mode

  (my-leader-keys
    ":" '(execute-extended-command :wk "M-x"))

  (my-leader-keys
    "f"  '(:ignore t :wk "Files")
    "ff" '(find-file :wk "Find file")
    "fs" '(save-buffer :wk "Save file"))

  (my-leader-keys
    "b"  '(:ignore t :wk "buffers")
    "bb" '(switch-to-buffer :wk "Switch buffer")
    "bk" '(kill-buffer :wk "Kill buffer")
    "bp" '(previous-buffer :wk "Previous buffer"))

  (my-leader-keys
    "d"  '(:ignore t :wk "Dired")
    "dd" '(dired :wk "open dired"))

  (my-leader-keys
    "w"  '(:ignore t :wk "Windows")
    "ws" '(evil-window-split :wk "Horizontal split window")
    "wv" '(evil-window-vsplit :wk "Vertical split window")
    "wh" '(evil-window-left :wk "Window left")
    "wj" '(evil-window-down :wk "Window down")
    "wk" '(evil-window-up :wk "Window up")
    "wl" '(evil-window-right :wk "Window right")
    "ww" '(evil-window-next :wk "Goto next window")
    "wq" '(evil-window-delete :wk "Delete window"))

  (my-leader-keys
    "q"  '(:ignore t :wk "Quit")
    "qq" '(save-buffers-kill-terminal :wk "Quit Emacs"))


  (my-leader-keys
    "h"  '(:ignore t :wk "Help")
    "ha" '(about-emacs :wk "About Emacs")
    "hm" '(view-emacs-news :wk "View Emacs manuel"))


  (my-leader-keys
    "o"  '(:ignore t :wk "Open")
    "ot" '(vterm-toggle :wk "Open vterm"))



)

(which-key-mode 1)
(which-key-setup-side-window-bottom)

(set-face-attribute 'default nil
  :font "JetBrainsMono Nerd Font"
  :height 110
  :weight 'regular)
(set-face-attribute 'fixed-pitch nil
  :font "JetBrainsMono Nerd Font"
  :height 110
  :weight 'regular)

(menu-bar-mode -1)
(scroll-bar-mode -1)
(tool-bar-mode -1)

(global-display-line-numbers-mode 1)

;;(global-font-lock-mode 1)

(use-package doom-themes
  :ensure t
  :init
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t)
  :config
  (load-theme 'doom-nord t)
  (doom-themes-visual-bell-config)
  (doom-themes-org-config))

(add-to-list 'default-frame-alist '(alpha-background . 90))

(use-package dashboard
  :ensure t
  :init
  (setq initial-buffer-choice 'dashboard-open)
  (setq initial-scratch-message nil)
  (setq dashboard-set-heading-icons t)
  (setq dashboard-set-file-icons t)
  ;;(setq dashboard-startup-banner 'logo) ;; use standard emacs logo as banner
  (setq dashboard-center-content nil) ;; set to 't' for centered content
  (setq dashboard-items '((recents . 5)
                          (projects . 3)))
  :custom
  (dashboard-modify-heading-icons '((recents . "file-text")))
  :config
  (dashboard-setup-startup-hook))

(setq use-file-dialog nil)   ;; No file dialog
(setq use-dialog-box nil)    ;; No dialog box
(setq pop-up-windows nil)    ;; No popup windows
(setq make-backup-files nil) ;; no ~ backup files
(setq auto-save-default nil) ;; no #...# auto-save files

(use-package toc-org
  :ensure t
  :hook (org-mode . toc-org-enable))

(use-package pdf-tools
  :ensure t
  :defer t
  :commands (pdf-loader-install)
  :mode "\\.pdf\\'"
  :init (pdf-loader-install)
  :config (add-to-list 'revert-without-query ".pdf"))

(add-hook 'pdf-view-mode-hook #'(lambda () (interactive) (display-line-numbers-mode -1)
                                                         (blink-cursor-mode -1)))

(use-package flycheck
  :ensure t
  :defer t
  :init (global-flycheck-mode))

(use-package company
  :ensure t
  :config
  (global-company-mode t))

;; More language support will be added..
(use-package lsp-mode
  :ensure t
  :init
  (setq lsp-keymap-prefix "C-c l")
  :hook
  ((c-mode c++-mode) . lsp-deferred)
  :commands lsp lsp-deferred)

(use-package lsp-ui
  :ensure t
  :commands lsp-ui-mode
  :hook (lsp-mode . lsp-ui-mode))
;; C/C++ specific
;; clangd is auto-detected by lsp-mode, no extra config usually needed

(use-package vterm
  :ensure t)

(add-hook 'vterm-mode-hook (lambda () (display-line-numbers-mode -1)))

(use-package vterm-toggle
:ensure t
  :after vterm
  :config
  ;; When running programs in Vterm and in 'normal' mode, make sure that ESC
  ;; kills the program as it would in most standard terminal programs.
  (evil-define-key 'normal vterm-mode-map (kbd "<escape>") 'vterm--self-insert)
  (setq vterm-toggle-fullscreen-p nil)
  (setq vterm-toggle-scope 'project))


(with-eval-after-load 'vterm
  (add-to-list 'display-buffer-alist
               '((lambda (buffer-or-name _)
                   (let ((buffer (get-buffer buffer-or-name)))
                     (with-current-buffer buffer
                       (or (equal major-mode 'vterm-mode)
                           (string-prefix-p vterm-buffer-name (buffer-name buffer))))))
                 (display-buffer-reuse-window display-buffer-below-selected)
                 (reusable-frames . visible))))
