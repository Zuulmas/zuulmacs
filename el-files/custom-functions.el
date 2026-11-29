;;; -*- lexical-binding: t; -*-

(defun my/font-available (font-name &optional frame)
  "Checks if a specifc font is installed, and which frame is being used"
  (member font-name (font-family-list frame)))

(defun my/setup-nerd-icons (&optional frame)
  "Ensure nerd-icons fonts are rendered when a frame is created in emacsclient."
  (when (and (display-graphic-p frame)
			 (my/font-available "JetBrains Mono" frame))
	(set-fontset-font t 'unicode (font-spec :family "JetBrains Mono") nil 'prepend)))

(add-hook 'after-make-frame-functions 'my/setup-nerd-icons)
(add-hook 'after-init-hook 'my/setup-nerd-icons)

(defvar my/dired-open-alist
  (cond
   ((eq system-type 'gnu/linux)
    '(("gif" . "imv")
      ("jpg" . "imv")
      ("png" . "imv")
      ("mkv" . "mpv")
      ("mp4" . "mpv")
      ("mp3" . "mpv")))
   ((eq system-type 'darwin)
    '(("gif" . "open")
      ("jpg" . "open")
      ("png" . "open")
      ("mkv" . "iina")
      ("mp4" . "iina")
      ("mp3" . "iina")))))

(defun my/dired-open ()
  ;; Open the file at point in Dired with an external program
  (interactive)
  (let* ((file (dired-get-filename nil t))
         (ext  (and file
                    (not (file-directory-p file))
                    (file-name-extension file)))
         (prog (and ext
                    (cdr (assoc (downcase ext) my/dired-open-alist)))))
    (if prog
	(start-process prog nil prog file)
      (dired-find-file))))

(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "RET") 'my/dired-open))

(defun my/reload-config ()
  "Reloads GNU Emacs config file"
  (interactive)
  (let ((config user-init-file))
    (if (file-exists-p config)
	(and (load-file config)
	     (message "Config has loaded"))
      (message "No config file found"))))

(defun my/kill-buffs ()
  "Kill all open buffers (except *Messages*)"
  (interactive)
  (when (yes-or-no-p "Kill all buffers?")
    (dolist (buf (buffer-list))
      (unless (eq buf (current-buffer))
	(kill-buffer buf)
	(message "Buffers killed")))))

(defun my/delete-backup-files ()
  "Delete backup and autosave files"
  (interactive)
  (when (yes-or-no-p "Delete backup and autosaves?")
    (let ((dir (expand-file-name "~/.cache/emacs/saves/")))
      (dolist (file (directory-files dir t "^[^.]"))
	(when (file-regular-p file)
	  (delete-file file)))
      (message "Files in %s deleted" dir))))

(defun my/delete-auctex-auto ()
  "Delete AucTeX auto files"
  (interactive)
  (when (yes-or-no-p "Delete AucTeX auto files?")
    (let ((dir (expand-file-name "~/.cache/emacs/auctex-auto/")))
      (dolist (file (directory-files dir t "^[^.]"))
	(when (file-regular-p file)
	  (delete-file file)))
      (message "Files in %s deleted" dir))))

(defun my/delete-eww-cache ()
  "Delete eww cache folder"
  (interactive)
  (when (yes-or-no-p "Delete eww cache folder?")
    (let ((dir (expand-file-name "~/.config/emacs/url")))
      (if (file-directory-p dir)
	  (progn
	    (delete-directory dir t)
	    (message "eww cache deleted"))
	(message "No eww cache folder found - already deleted")))))

(defun my/delete-docview-cache ()                                                                              
  "Delete DocView cache files"                                                                                               
  (interactive)                                                            
  (when (yes-or-no-p "Delete Docview cache folder?")                                                                       
    (let ((dir (expand-file-name "~/.cache/emacs/docview")))                                                                    
      (if (file-directory-p dir)                                                                              
	  (progn                                                                                                                
	    (delete-directory dir t)                                                                                            
	    (message "Docview cache deleted"))                                                                                  
	(message "No cache folder found - already deleted")))))


(defun my/venv-activate ()
  "Make this buffer use the nearest .venv, if there is one."
  (let* ((root (locate-dominating-file default-directory ".venv"))
	 (venv (and root (expand-file-name ".venv" root)))
	 (bin  (and venv (expand-file-name "bin" venv))))
    (when (and bin (file-directory-p bin))
      ;; Buffer-local, so other projects aren't affected.
      (setq-local exec-path (cons bin exec-path))
      (setq-local process-environment
		  (append (list (concat "VIRTUAL_ENV=" venv)
				(concat "PATH=" bin path-separator (getenv "PATH")))
			  process-environment))
      (setq-local python-shell-interpreter (expand-file-name "python" bin)))))

;; Depth -10 runs this before `eglot-ensure', so the server starts
;; with the venv already in its environment.
(add-hook 'python-base-mode-hook 'my/venv-activate -10)

(defun my/ansi-term-zsh ()
  (interactive)
  (ansi-term (executable-find "zsh")))

;; Disable line numbers in ansi-term 
(add-hook 'term-mode-hook (lambda () (display-line-numbers-mode -1)))

(defun my/toggle-eshell ()
  (interactive)
  (if (derived-mode-p 'eshell-mode)
      (previous-buffer)
    (eshell)))
