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
  :config
  (general-evil-setup)

  (general-create-definer my-leader-def
    :states '(normal insert visual emacs)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "C-SPC") ;; access leader in insert mode

  (my-leader-def
    "f"  '(:ignore t :wk "files")
    "ff" '(find-file :wk "find file")
    "fs" '(save-buffer :wk "save file"))

  (my-leader-def
    "b"  '(:ignore t :wk "buffers")
    "bb" '(switch-to-buffer :wk "switch buffer")
    "bk" '(kill-buffer :wk "kill buffer"))

)

(which-key-mode 1)
(which-key-setup-side-window-right-bottom)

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

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  (doom-themes-visual-bell-config)
  (doom-themes-org-config))

(load-theme 'doom-nord t)
