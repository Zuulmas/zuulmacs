;;; -*- lexical-binding: t; -*-

(when (eq system-type 'darwin)
  (setq mac-option-modifier 'nil)
  (setq mac-command-modifier 'meta)
  (setq mac-right-command-modifier 'super))

;; Fix transparency not working on macOS and bigger windows size
(when (eq system-type 'darwin)
  (setq doc-view-resolution 200)
  (add-to-list 'default-frame-alist '(width . 120))
  (add-to-list 'default-frame-alist '(height . 120)))

(when (eq system-type 'darwin)
  (defvar my/mac-ui-scale 1.1
    "Text scale factor applied to UI elements on macOS.")
  
  (set-face-attribute 'minibuffer-prompt nil :height my/mac-ui-scale)
  
  (add-hook 'minibuffer-setup-hook
	    (lambda () (face-remap-add-relative 'default :height my/mac-ui-scale)))
  
  (add-hook 'completion-list-mode-hook
	    (lambda () (face-remap-add-relative 'default :height my/mac-ui-scale)))
  
  (setq max-mini-window-height my/mac-ui-scale)
  (setq nerd-icons-scale-factor my/mac-ui-scale)
  
  (with-eval-after-load 'doom-modeline
    (setq doom-modeline-height 20))
  
  (with-eval-after-load 'doom-themes
    (custom-theme-set-faces
     'user
     `(mode-line ((t (:height ,my/mac-ui-scale))))
     `(mode-line-inactive ((t (:height ,my/mac-ui-scale)))))))

(when (eq system-type 'darwin)
  (add-to-list 'default-frame-alist '(alpha . 95)))

