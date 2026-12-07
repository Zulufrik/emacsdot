;;; early-init.el --- Early init for Emacs 30.2 (rexim/dotfiles style) ;;;

;; Disable package activation at startup, before package-initialize
(setq package-enable-at-startup nil)

;; Startup rápido: menos GC e sem handlers de arquivo durante o boot.
;; Tudo é restaurado em `emacs-startup-hook' (depois do init).
(defvar dotfiles--startup-gc-cons-threshold gc-cons-threshold)
(defvar dotfiles--startup-file-name-handler-alist file-name-handler-alist)
(setq gc-cons-threshold (* 256 1024 1024)
      file-name-handler-alist nil)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold dotfiles--startup-gc-cons-threshold
                  file-name-handler-alist dotfiles--startup-file-name-handler-alist)))

;; Package archives: gnu, melpa, elpa (nongnu)
(setq package-archives '(("gnu" . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")
                         ("elpa" . "https://elpa.nongnu.org/nongnu/packages/")))

(package-initialize)

;; Bootstrap use-package (install from MELPA if missing)
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

;;; early-init.el ends here
