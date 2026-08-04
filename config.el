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

(defvar my-leader-map (make-sparse-keymap)
  "Keymap for leader-key (SPC) commands.")

(evil-define-key '(normal visual) 'global (kbd "SPC") my-leader-map)
(evil-define-key 'insert 'global (kbd "C-SPC") my-leader-map)

;; M-x
(define-key my-leader-map (kbd ":") #'execute-extended-command)
(which-key-add-key-based-replacements "SPC :" "M-x")

;; Files
(define-key my-leader-map (kbd "f f") #'find-file)
(define-key my-leader-map (kbd "f s") #'save-buffer)
(which-key-add-key-based-replacements
  "SPC f"   "Files"
  "SPC f f" "Find file"
  "SPC f s" "Save file")

;; Buffers
(define-key my-leader-map (kbd "b b") #'switch-to-buffer)
(define-key my-leader-map (kbd "b k") #'kill-buffer)
(define-key my-leader-map (kbd "b p") #'previous-buffer)
(which-key-add-key-based-replacements
  "SPC b"   "buffers"
  "SPC b b" "Switch buffer"
  "SPC b k" "Kill buffer"
  "SPC b p" "Previous buffer")

;; Dired
(define-key my-leader-map (kbd "d d") #'dired)
(which-key-add-key-based-replacements
  "SPC d"   "Dired"
  "SPC d d" "open dired")

;; Windows
(define-key my-leader-map (kbd "w s") #'evil-window-split)
(define-key my-leader-map (kbd "w v") #'evil-window-vsplit)
(define-key my-leader-map (kbd "w h") #'evil-window-left)
(define-key my-leader-map (kbd "w j") #'evil-window-down)
(define-key my-leader-map (kbd "w k") #'evil-window-up)
(define-key my-leader-map (kbd "w l") #'evil-window-right)
(define-key my-leader-map (kbd "w w") #'evil-window-next)
(define-key my-leader-map (kbd "w q") #'evil-window-delete)
(which-key-add-key-based-replacements
  "SPC w"   "Windows"
  "SPC w s" "Horizontal split window"
  "SPC w v" "Vertical split window"
  "SPC w h" "Window left"
  "SPC w j" "Window down"
  "SPC w k" "Window up"
  "SPC w l" "Window right"
  "SPC w w" "Goto next window"
  "SPC w q" "Delete window")

;; Quit
(define-key my-leader-map (kbd "q q") #'save-buffers-kill-terminal)
(which-key-add-key-based-replacements
  "SPC q"   "Quit"
  "SPC q q" "Quit Emacs")

;; Help
(define-key my-leader-map (kbd "h a") #'about-emacs)
(define-key my-leader-map (kbd "h m") #'view-emacs-news)
(which-key-add-key-based-replacements
  "SPC h"   "Help"
  "SPC h a" "About Emacs"
  "SPC h m" "View Emacs manuel")

;; Open
(define-key my-leader-map (kbd "o t") #'vterm-toggle)
(define-key my-leader-map (kbd "o p") #'treemacs-toggle)
(which-key-add-key-based-replacements
  "SPC o"   "Open"
  "SPC o t" "Open vterm"
  "SPC o p" "Open treemacs")

;; Git
(define-key my-leader-map (kbd "g s") #'magit-status)
(which-key-add-key-based-replacements
  "SPC g"   "Git"
  "SPC g s" "Magit status")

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
(setq make-backup-files nil) ;; No ~ backup files
(setq auto-save-default nil) ;; No #...# auto-save files

(electric-pair-mode 1)       ;; Inserts matching closing characters

(use-package toc-org
  :ensure t
  :hook (org-mode . toc-org-enable))

(setq org-hide-leading-stars t)

(setq org-startup-indented t)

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

(use-package magit
  :ensure t)

(use-package diff-hl
 :ensure t
 :hook ((prog-mode . diff-hl-mode)
        (org-mode . diff-hl-mode)
        (magit-pre-refresh . diff-hl-magit-pre-refresh)
        (magit-post-refresh . diff-hl-magit-post-refresh)
	 (focus-in . diff-hl-update)))

(use-package treemacs
  :ensure t
  :defer t
  :init
  (with-eval-after-load 'winum
    (define-key winum-keymap (kbd "M-0") #'treemacs-select-window))
  :config
  (progn
    (setq treemacs-buffer-name-function            #'treemacs-default-buffer-name
          treemacs-buffer-name-prefix              " *Treemacs-Buffer-"
          treemacs-collapse-dirs                   (if treemacs-python-executable 3 0)
          treemacs-deferred-git-apply-delay        0.5
          treemacs-directory-name-transformer      #'identity
          treemacs-display-in-side-window          t
          treemacs-eldoc-display                   'simple
          treemacs-file-event-delay                2000
          treemacs-file-extension-regex            treemacs-last-period-regex-value
          treemacs-file-follow-delay               0.2
          treemacs-file-name-transformer           #'identity
          treemacs-follow-after-init               t
          treemacs-expand-after-init               t
          treemacs-find-workspace-method           'find-for-file-or-pick-first
          treemacs-git-command-pipe                ""
          treemacs-goto-tag-strategy               'refetch-index
          treemacs-header-scroll-indicators        '(nil . "^^^^^^")
          treemacs-hide-dot-git-directory          t
          treemacs-hide-dot-jj-directory           t
          treemacs-indentation                     2
          treemacs-indentation-string              " "
          treemacs-is-never-other-window           nil
          treemacs-max-git-entries                 5000
          treemacs-missing-project-action          'ask
          treemacs-move-files-by-mouse-dragging    t
          treemacs-move-forward-on-expand          nil
          treemacs-no-png-images                   nil
          treemacs-no-delete-other-windows         t
          treemacs-project-follow-cleanup          nil
          treemacs-persist-file                    (expand-file-name ".cache/treemacs-persist" user-emacs-directory)
          treemacs-position                        'left
          treemacs-read-string-input               'from-child-frame
          treemacs-recenter-distance               0.1
          treemacs-recenter-after-file-follow      nil
          treemacs-recenter-after-tag-follow       nil
          treemacs-recenter-after-project-jump     'always
          treemacs-recenter-after-project-expand   'on-distance
          treemacs-litter-directories              '("/node_modules" "/.venv" "/.cask")
          treemacs-project-follow-into-home        nil
          treemacs-show-cursor                     nil
          treemacs-show-hidden-files               t
          treemacs-silent-filewatch                nil
          treemacs-silent-refresh                  nil
          treemacs-sorting                         'alphabetic-asc
          treemacs-select-when-already-in-treemacs 'move-back
          treemacs-space-between-root-nodes        t
          treemacs-tag-follow-cleanup              t
          treemacs-tag-follow-delay                1.5
          treemacs-text-scale                      nil
          treemacs-user-mode-line-format           nil
          treemacs-user-header-line-format         nil
          treemacs-wide-toggle-width               70
          treemacs-width                           35
          treemacs-width-increment                 1
          treemacs-width-is-initially-locked       t
          treemacs-workspace-switch-cleanup        nil)

    ;; The default width and height of the icons is 22 pixels. If you are
    ;; using a Hi-DPI display, uncomment this to double the icon size.
    ;;(treemacs-resize-icons 44)

    (treemacs-follow-mode t)
    (treemacs-filewatch-mode t)
    (treemacs-fringe-indicator-mode 'always)
    (when treemacs-python-executable
      (treemacs-git-commit-diff-mode t))

    (pcase (cons (not (null (executable-find "git")))
                 (not (null treemacs-python-executable)))
      (`(t . t)
       (treemacs-git-mode 'deferred))
      (`(t . _)
       (treemacs-git-mode 'simple)))

    (treemacs-hide-gitignored-files-mode nil))
  :bind
  (:map global-map
        ("M-0"       . treemacs-select-window)
        ("C-x t 1"   . treemacs-delete-other-windows)
        ("C-x t t"   . treemacs)
        ("C-x t d"   . treemacs-select-directory)
        ("C-x t B"   . treemacs-bookmark)
        ("C-x t C-t" . treemacs-find-file)
        ("C-x t M-t" . treemacs-find-tag)))

(use-package treemacs-evil
  :after (treemacs evil)
  :ensure t)

(use-package treemacs-projectile
  :after (treemacs projectile)
  :ensure t)

(use-package treemacs-icons-dired
  :hook (dired-mode . treemacs-icons-dired-enable-once)
  :ensure t)

(use-package treemacs-magit
  :after (treemacs magit)
  :ensure t)

(use-package treemacs-persp ;;treemacs-perspective if you use perspective.el vs. persp-mode
  :after (treemacs persp-mode) ;;or perspective vs. persp-mode
  :ensure t
  :config (treemacs-set-scope-type 'Perspectives))

(use-package treemacs-tab-bar ;;treemacs-tab-bar if you use tab-bar-mode
  :after (treemacs)
  :ensure t
  :config (treemacs-set-scope-type 'Tabs))


(defun treemacs-toggle () ;; Toggle treemacs. If open close it
  (interactive)
  (require 'treemacs)
  (if (treemacs-get-local-window)
      (delete-window (treemacs-get-local-window))
    (treemacs-add-and-display-current-project-exclusively)))
