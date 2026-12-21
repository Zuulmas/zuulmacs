;;; -*- lexical-binding: t; -*-

;; Shift+arrow, to move between windows
(windmove-default-keybindings) 

;; ansi-term
(global-set-key (kbd "C-c t") 'my/ansi-term-zsh)

;; eshell
(global-set-key (kbd "C-c e") 'my/toggle-eshell)

;; Magit -- More to be added
(global-set-key (kbd "C-c g s") 'magit-status)
(global-set-key (kbd "C-c g d") 'magit-diff)
(global-set-key (kbd "C-c g p") 'magit-pull)

;; Multiple cursors
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;; Reload config
(global-set-key (kbd "C-c r") 'my/reload-config)

;; Open speedbar
(global-set-key (kbd "C-c p") 'speedbar)

;; Kill all buffers
(global-set-key (kbd "C-c k a") 'my/kill-buffs)

;; Compile 
(global-set-key (kbd "C-c c") 'compile)

;; Async-shell command
(global-set-key (kbd "C-c s") 'async-shell-command)

;; Delete backupfiles
(global-set-key (kbd "C-c d b") 'my/delete-backup-files)

;;Delete eww cache folder
(global-set-key (kbd "C-c d e") 'my/delete-eww-cache)

;; Delete AucTeX auto files
(global-set-key (kbd "C-c d a") 'my/delete-auctex-auto)

;; Delete DocView cache
(global-set-key (kbd "C-c d d") 'my/delete-docview-cache)

;; Copy string from above
(global-set-key (kbd "C-,") 'copy-from-above-command)

(which-key-mode 1)
(which-key-setup-side-window-bottom)
