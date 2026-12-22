;;; -*- lexical-binding: t; -*-

(require 'eglot)

(add-to-list 'eglot-server-programs
	     '((c++-mode c-mode) . ("clangd")))

(add-hook 'c-mode-hook 'eglot-ensure)
(add-hook 'c++-mode-hook 'eglot-ensure)
(add-hook 'c-ts-mode-hook 'eglot-ensure)
(add-hook 'c++-ts-mode-hook 'eglot-ensure)

(add-to-list 'eglot-server-programs
	     '((lua-mode lua-ts-mode) . ("lua-language-server")))

(add-hook 'lua-mode-hook 'eglot-ensure)
(add-hook 'lua-ts-mode-hook 'eglot-ensure)

;; https://docs.basedpyright.com/latest/configuration/language-server-settings/
(add-to-list 'eglot-server-programs
             '((python-mode python-ts-mode)
               . ("basedpyright-langserver" "--stdio")))

(setq-default eglot-workspace-configuration
              '(:basedpyright
                (:typeCheckingMode "standard")))

(add-hook 'python-mode-hook 'eglot-ensure)
(add-hook 'python-ts-mode-hook 'eglot-ensure)

(add-to-list 'eglot-server-programs
	     '((rust-ts-mode rust-mode) .
	       ("rust-analyzer" :initializationOptions (:check (:command "clippy")))))

(add-hook 'rust-mode-hook 'eglot-ensure)
(add-hook 'rust-ts-mode-hook 'eglot-ensure)

