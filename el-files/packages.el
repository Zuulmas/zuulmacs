;;; -*- lexical-binding: t; -*-

(use-package nerd-icons
  :if (my/font-available "JetBrains Mono")
  :ensure t)

(when (eq system-type 'darwin)
  (use-package exec-path-from-shell
    :ensure t
    :config
    (exec-path-from-shell-initialize)))

(use-package doom-themes
  :ensure t
  :custom
  (doom-themes-enable-bold t)
  (doom-themes-enable-italic t)
  :config
  (load-theme 'doom-tokyo-night t)
  (doom-themes-visual-bell-config)
  (doom-themes-org-config))

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1))

(use-package toc-org
  :ensure t
  :hook (org-mode . toc-org-enable))

(use-package flycheck
  :ensure t
  :defer t
  :init (global-flycheck-mode))

(use-package company
  :ensure t
  :config
  (global-company-mode t))

(use-package rust-mode
  :ensure t)

(use-package eshell-syntax-highlighting
  :ensure t
  :after eshell
  :config
  (eshell-syntax-highlighting-global-mode +1))

(use-package magit
  :ensure t)

(use-package diff-hl
  :ensure t
  :hook ((prog-mode . diff-hl-mode)
         (org-mode . diff-hl-mode)
         (magit-pre-refresh . diff-hl-magit-pre-refresh)
         (magit-post-refresh . diff-hl-magit-post-refresh)
		 (focus-in . diff-hl-update)))

(use-package multiple-cursors
  :ensure t)

(use-package sql-indent
  :ensure t
  :defer t
  :hook (sql-mode . sqlind-minor-mode))

(use-package auctex
  :ensure t
  :hook (LaTeX-mode . visual-line-mode)
  :hook (LaTeX-mode . flyspell-mode)
  :init
  (setq TeX-auto-save t
	TeX-parse-self t
	TeX-master nil
	TeX-auto-local (expand-file-name "auctex-auto/" "~/.cache/emacs/")))

(use-package company-auctex
  :ensure t
  :after  (company auctex)
  :config (company-auctex-init))

(use-package company-bibtex
  :ensure t
  :after company)

(use-package cmake-mode
  :ensure t
  :mode ("CMakeLists\\.txt\\'" "\\.cmake\\'"))

(use-package smex
  :ensure t
  :config
  (smex-initialize)
  :bind
  ("M-x" . smex)
  ("M-X" . smex-major-mode-commands)
  ("C-c C-c M-x" . execute-extended-command))

(use-package rainbow-mode
  :ensure t
  :hook (find-file . rainbow-mode))

(use-package csv-mode
  :ensure t
  :hook (csv-mode . csv-align-mode))

(use-package markdown-mode
  :ensure t
  :mode ("README\\.md\\'" . gfm-mode)
  :init (setq markdown-command "multimarkdown"))

;;; packages.el ends here
