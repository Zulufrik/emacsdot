;;; gruber-dark-blue-theme.el --- Gruber Dark with blue accents -*- lexical-binding: t; -*-

;;; Commentary:
;;
;; Variante do gruber-darker (rexim) com acentos azuis.
;; Base: fundo #181818, texto branco puro #ffffff.
;;
;;   #ffffff   texto normal
;;   #696969   comentarios
;;   #9a64ff   constantes/bools
;;   #3bffff   funcoes
;;   #179cec   azul principal  (builtins, diretorios, prompt)
;;   #A1FF54   verde-limao     (mode-line, success/diff)
;;   #ffc13c   ambar           (palavras-chave, em italico)
;;   #4fb8f5   azul claro      (realces de UI, buffer-id, argumento do eldoc)
;;   #ff5d54   tipos
;;   #A1FF54   verde-limao     (strings)
;;   #7f9bb8   azul-cinza      (pre-processador, mode-line inativo, metadados)
;;   #696969   numeros de linha inativos
;;   #484848   selecao (region)
;;   #333333   linha atual (hl-line)
;;
;; Uso:
;;   M-x load-theme RET gruber-dark-blue RET
;;   M-: (dotfiles/apply-theme 'gruber-dark-blue) RET

;;; Code:

(deftheme gruber-dark-blue
  "Gruber Dark com acentos azuis (#179cec).")

(let ((bg         "#181818")
      (bg-1       "#101010")
      (bg+1       "#282828")
      (bg+2       "#2a3a48")
      (bg+3       "#34495c")
      (bg+4       "#4a5a6a")
      (ml         "#A1FF54")
      (line-dim   "#696969")
      (fg         "#ffffff")
      (white      "#ffffff")
      (black      "#000000")
      (red-1      "#c85e37")
      (red        "#c85e37")
      (red+1      "#c85e37")
      (green      "#A1FF54")
      (yellow     "#ffdd33")
      (amber      "#ffc13c")
      (brown      "#cc8c3c")
      (blue       "#179cec")
      (blue+1     "#4fb8f5")
      (blue-strong "#37C8A6")
      (blue-1     "#0d6fb0")
      (blue-2     "#0a4f7f")
      (sky        "#ff5d54")
      (cyan       "#3fc6d4")
      (cyan-1     "#2a9aa8")
      (str        "#A1FF54")
      (periwinkle "#9aa7e8")
      (bool       "#C83759")
      (comment     "#696969")
      (blue-grey  "#7f9bb8")
      (blue-bg    "#24455c")
      (selection  "#484848")
      (hl         "#333333")
      (ml         "#A1FF54"))

  (custom-theme-set-variables
   'gruber-dark-blue
   '(frame-background-mode 'dark))

  (custom-theme-set-faces
   'gruber-dark-blue

   ;; ---------------------------------------------------------------- Basic
   `(default ((t (:foreground ,fg :background ,bg))))
   `(cursor ((t (:background ,fg))))
   `(border ((t (:background ,bg-1 :foreground ,bg+3))))
   `(fringe ((t (:background nil :foreground ,bg+4))))
   `(vertical-border ((t (:foreground ,bg+3))))
   `(window-divider ((t (:foreground ,bg+3))))
   `(window-divider-first-pixel ((t (:foreground ,bg+3))))
   `(window-divider-last-pixel ((t (:foreground ,bg+3))))
   `(link ((t (:foreground ,blue :underline t))))
   `(link-visited ((t (:foreground ,periwinkle :underline t))))
   `(match ((t (:background ,blue-bg))))
   `(shadow ((t (:foreground ,bg+4))))
   `(minibuffer-prompt ((t (:foreground ,blue :weight bold))))
   `(region ((t (:background ,selection :foreground nil :extend t))))
   `(secondary-selection ((t (:background ,selection :foreground nil :extend t))))
   `(trailing-whitespace ((t (:foreground ,black :background ,red))))
   `(tooltip ((t (:background ,bg+1 :foreground ,white))))
   `(header-line ((t (:background ,bg+1 :foreground ,fg))))
   `(error ((t (:foreground ,red+1 :weight bold))))
   `(warning ((t (:foreground ,yellow :weight bold))))
   `(success ((t (:foreground ,green :weight bold))))
   `(escape-glyph ((t (:foreground ,blue+1))))
   `(highlight ((t (:background ,hl :foreground nil :extend t))))
   `(hl-line ((t (:background ,hl :foreground nil :extend t))))
   `(completions-annotations ((t (:inherit shadow))))
   `(completions-common-part ((t (:foreground ,ml))))
   `(completions-first-difference ((t (:foreground ,ml :weight bold))))
   `(file-name-shadow ((t (:foreground ,line-dim))))

   ;; ------------------------------------------------------------ Mode line
   `(mode-line ((t (:background ,bg+1 :foreground ,white))))
   `(mode-line-buffer-id ((t (:foreground ,ml :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,ml :weight bold))))
   `(mode-line-highlight ((t (:background ,ml :foreground ,bg))))
   `(mode-line-inactive ((t (:background ,bg-1 :foreground ,blue-grey))))

   ;; --------------------------------------------------------- Line numbers
   `(line-number ((t (:inherit default :foreground ,line-dim))))
   `(line-number-current-line ((t (:inherit line-number :foreground ,white :weight bold))))

   ;; --------------------------------------------------------------- Search
   `(isearch ((t (:foreground ,black :background ,blue :weight bold))))
   `(isearch-fail ((t (:foreground ,black :background ,red))))
   `(lazy-highlight ((t (:foreground ,white :background ,blue-1))))
   `(isearch-lazy-highlight-face ((t (:foreground ,white :background ,blue-1))))

   ;; ----------------------------------------------------------- Show paren
   `(show-paren-match ((t (:background ,blue-1 :foreground ,white :weight bold))))
   `(show-paren-match-face ((t (:background ,blue-1 :foreground ,white :weight bold))))
   `(show-paren-mismatch ((t (:background ,red-1 :foreground ,white))))
   `(show-paren-mismatch-face ((t (:background ,red-1 :foreground ,white))))

   ;; ------------------------------------------------------------ Font lock
   `(font-lock-builtin-face ((t (:foreground ,blue))))
   `(font-lock-comment-face ((t (:foreground ,comment))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,comment))))
   `(font-lock-constant-face ((t (:foreground ,bool))))
   `(font-lock-doc-face ((t (:foreground ,cyan-1))))
   `(font-lock-doc-string-face ((t (:foreground ,cyan-1))))
   `(font-lock-function-name-face ((t (:foreground ,blue-strong))))
   `(font-lock-keyword-face ((t (:foreground ,amber :slant italic))))
   `(font-lock-preprocessor-face ((t (:foreground ,blue-grey))))
   `(font-lock-reference-face ((t (:foreground ,blue-grey))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,blue-grey :weight bold))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,blue+1 :weight bold))))
   `(font-lock-string-face ((t (:foreground ,str))))
   `(font-lock-type-face ((t (:foreground ,sky))))
   `(font-lock-variable-name-face ((t (:foreground ,sky))))
   `(font-lock-warning-face ((t (:foreground ,yellow))))
   `(font-lock-negation-char-face ((t (:foreground ,blue-grey))))
   `(font-lock-escape-face ((t (:foreground ,blue+1))))

   ;; ---------------------------------------------------------- Compilation
   `(compilation-info ((t (:foreground ,green :inherit unspecified))))
   `(compilation-warning ((t (:foreground ,yellow :weight bold :inherit unspecified))))
   `(compilation-error ((t (:foreground ,red+1))))
   `(compilation-line-number ((t (:foreground ,blue-grey))))
   `(compilation-column-number ((t (:foreground ,blue-grey))))
   `(compilation-mode-line-fail ((t (:foreground ,red :weight bold :inherit unspecified))))
   `(compilation-mode-line-exit ((t (:foreground ,green :weight bold :inherit unspecified))))

   ;; -------------------------------------------------------------- Flymake
   `(flymake-error ((t (:underline (:style wave :color ,red)))))
   `(flymake-warning ((t (:underline (:style wave :color ,yellow)))))
   `(flymake-note ((t (:underline (:style wave :color ,blue)))))
   `(flymake-errline ((t (:underline (:style wave :color ,red)))))
   `(flymake-warnline ((t (:underline (:style wave :color ,yellow)))))
   `(flymake-infoline ((t (:underline (:style wave :color ,blue)))))

   ;; ------------------------------------------------------------- Flycheck
   `(flycheck-error ((t (:underline (:style wave :color ,red)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,yellow)))))
   `(flycheck-info ((t (:underline (:style wave :color ,blue)))))
   `(flycheck-fringe-error ((t (:foreground ,red))))
   `(flycheck-fringe-warning ((t (:foreground ,yellow))))
   `(flycheck-fringe-info ((t (:foreground ,blue))))

   ;; ------------------------------------------------------------- Flyspell
   `(flyspell-incorrect ((t (:underline (:style wave :color ,red)))))
   `(flyspell-duplicate ((t (:underline (:style wave :color ,yellow)))))

   ;; -------------------------------------------------------------- Company
   `(company-tooltip ((t (:foreground ,fg :background ,bg+1))))
   `(company-tooltip-annotation ((t (:foreground ,brown :background ,bg+1))))
   `(company-tooltip-annotation-selection ((t (:foreground ,brown :background ,bg-1))))
   `(company-tooltip-selection ((t (:foreground ,white :background ,blue-bg))))
   `(company-tooltip-mouse ((t (:background ,blue-bg))))
   `(company-tooltip-common ((t (:foreground ,blue))))
   `(company-tooltip-common-selection ((t (:foreground ,blue+1 :background ,blue-bg))))
   `(company-scrollbar-fg ((t (:background ,blue-1))))
   `(company-scrollbar-bg ((t (:background ,bg+2))))
   `(company-preview ((t (:background ,blue-bg))))
   `(company-preview-common ((t (:foreground ,blue :background ,bg+1))))

   ;; --------------------------------------------------------- Eglot / Eldoc
   `(eglot-mode-line ((t (:foreground ,blue :weight bold))))
   `(eglot-highlight-symbol-face ((t (:background ,blue-bg))))
   `(eldoc-highlight-function-argument ((t (:foreground ,blue+1 :weight bold))))

   ;; ------------------------------------------------------------- Which-key
   `(which-key-key-face ((t (:foreground ,blue))))
   `(which-key-command-description-face ((t (:foreground ,fg))))
   `(which-key-separator-face ((t (:foreground ,blue-grey))))
   `(which-key-group-description-face ((t (:foreground ,blue+1))))

   ;; ---------------------------------------------------------------- Magit
   `(magit-branch ((t (:foreground ,blue))))
   `(magit-branch-local ((t (:foreground ,blue))))
   `(magit-branch-remote ((t (:foreground ,cyan))))
   `(magit-tag ((t (:foreground ,yellow))))
   `(magit-section-heading ((t (:foreground ,blue+1 :weight bold))))
   `(magit-section-highlight ((t (:background ,bg+1))))
   `(magit-item-highlight ((t (:background ,bg+1))))
   `(magit-diff-hunk-header ((t (:background ,bg+2))))
   `(magit-diff-file-header ((t (:background ,bg+4))))
   `(magit-diff-added ((t (:foreground ,green))))
   `(magit-diff-removed ((t (:foreground ,red+1))))
   `(magit-diff-added-highlight ((t (:foreground ,green :background ,bg+1))))
   `(magit-diff-removed-highlight ((t (:foreground ,red+1 :background ,bg+1))))
   `(magit-log-sha1 ((t (:foreground ,red+1))))
   `(magit-log-author ((t (:foreground ,brown))))
   `(magit-log-date ((t (:foreground ,blue-grey))))
   `(magit-log-head-label-local ((t (:foreground ,blue :background ,bg+1))))
   `(magit-log-head-label-remote ((t (:foreground ,green :background ,bg+1))))
   `(magit-log-head-label-tags ((t (:foreground ,yellow :background ,bg+1))))
   `(magit-log-head-label-head ((t (:foreground ,fg :background ,bg+1))))
   `(magit-blame-heading ((t (:background ,bg+1 :foreground ,fg))))

   ;; ----------------------------------------------------------------- Diff
   `(diff-added ((t (:foreground ,green :background nil))))
   `(diff-removed ((t (:foreground ,red+1 :background nil))))
   `(diff-changed ((t (:foreground ,yellow :background nil))))
   `(diff-refine-added ((t (:foreground ,green :weight bold))))
   `(diff-refine-removed ((t (:foreground ,red+1 :weight bold))))

   ;; ---------------------------------------------------------------- Dired
   `(dired-directory ((t (:foreground ,ml :weight bold))))
   `(dired-symlink ((t (:foreground ,cyan))))
   `(dired-header ((t (:foreground ,blue+1 :weight bold))))
   `(dired-ignored ((t (:foreground ,blue-grey))))
   `(dired-marked ((t (:foreground ,yellow))))
   `(dired-flagged ((t (:foreground ,red))))

   ;; ------------------------------------------------------------- EShell
   `(eshell-ls-directory ((t (:foreground ,ml :weight bold))))
   `(eshell-ls-executable ((t (:foreground ,green))))
   `(eshell-ls-symlink ((t (:foreground ,cyan))))
   `(eshell-ls-backup ((t (:foreground ,blue-grey))))

   ;; ----------------------------------------------------------------- Info
   `(info-xref ((t (:foreground ,blue))))
   `(info-visited ((t (:foreground ,periwinkle))))

   ;; ------------------------------------------------------------------ Org
   `(org-level-1 ((t (:foreground ,blue+1 :weight bold))))
   `(org-level-2 ((t (:foreground ,cyan :weight bold))))
   `(org-level-3 ((t (:foreground ,periwinkle :weight bold))))
   `(org-level-4 ((t (:foreground ,brown :weight bold))))
   `(org-document-title ((t (:foreground ,blue :weight bold))))
   `(org-link ((t (:foreground ,blue :underline t))))
   `(org-todo ((t (:foreground ,red :weight bold))))
   `(org-done ((t (:foreground ,green :weight bold))))
   `(org-agenda-structure ((t (:foreground ,blue))))
   `(org-upcoming-deadline ((t (:foreground ,yellow))))
   `(org-column ((t (:background ,bg-1))))
   `(org-column-title ((t (:background ,bg-1 :underline t :weight bold))))

   ;; -------------------------------------------------------------- Tab bar
   `(tab-bar ((t (:background ,bg+1 :foreground ,blue-grey))))
   `(tab-bar-tab ((t (:background ,bg :foreground ,blue :weight bold))))
   `(tab-bar-tab-inactive ((t (:background ,bg+1 :foreground ,blue-grey))))

   ;; -------------------------------------------------------- Terminal ANSI
   `(term-color-black ((t (:foreground ,bg+3 :background ,bg+3))))
   `(term-color-red ((t (:foreground ,red :background ,red))))
   `(term-color-green ((t (:foreground ,green :background ,green))))
   `(term-color-yellow ((t (:foreground ,yellow :background ,yellow))))
   `(term-color-blue ((t (:foreground ,blue :background ,blue))))
   `(term-color-magenta ((t (:foreground ,periwinkle :background ,periwinkle))))
   `(term-color-cyan ((t (:foreground ,cyan :background ,cyan))))
   `(term-color-white ((t (:foreground ,fg :background ,white))))

   ;; ------------------------------------------------------------ Orderless
   `(orderless-match-face-0 ((t (:foreground ,blue))))
   `(orderless-match-face-1 ((t (:foreground ,cyan))))
   `(orderless-match-face-2 ((t (:foreground ,brown))))
   `(orderless-match-face-3 ((t (:foreground ,periwinkle))))))

(provide-theme 'gruber-dark-blue)

;; Local Variables:
;; no-byte-compile: t
;; indent-tabs-mode: nil
;; End:

;;; gruber-dark-blue-theme.el ends here
