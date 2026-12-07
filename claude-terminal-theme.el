;;; claude-terminal-theme.el --- Tema escuro com as cores do terminal do Claude -*- lexical-binding: t; no-byte-compile: t; -*-

;;; Commentary:
;; Tema escuro inspirado no Claude Code (terminal da Anthropic).
;;
;; Paleta:
;;   #141413  preto Anthropic      (fundo)
;;   #1f1e1d  camada de UI         (mode-line, hl-line)
;;   #2a2927  seleção              (region)
;;   #3a3835  bordas / match       (bg+3)
;;   #f0eee6  ivory Anthropic      (texto)
;;   #d97757  laranja Claude       (acento: keywords, prompt, cursor)
;;   #f0a98a  Claude shimmer       (funções)
;;   #b1b9f9  periwinkle           (tipos, permissão)
;;   #4eba65  verde Claude Code    (strings, sucesso)
;;   #ffc107  amarelo              (constantes, avisos)
;;   #ff6b6b  vermelho Claude Code (erro, diff removido)
;;   #6a9bcc  azul Claude Code     (builtins, links)
;;   #6b6b6b  cinza                (comentários)
;;   #91918d  cinza claro          (docs, texto secundário)
;;
;; Uso:
;;   M-x load-theme RET claude-terminal RET
;; ou
;;   M-: (dotfiles/apply-theme 'claude-terminal) RET

;;; Code:

(deftheme claude-terminal
  "Tema escuro com as cores do terminal do Claude (Claude Code).")

(let ((bg          "#141413")
      (bg-1        "#0d0d0c")
      (bg+1        "#1f1e1d")
      (bg+2        "#2a2927")
      (bg+3        "#3a3835")
      (bg+4        "#5a5753")
      (fg          "#f0eee6")
      (white       "#ffffff")
      (black       "#0a0a09")
      (accent      "#d97757")   ; laranja Claude: keywords, prompt, cursor
      (accent-bg   "#d97757")   ; laranja: fundos (isearch, match)
      (fn          "#f0a98a")   ; Claude shimmer: funções (bold)
      (const       "#ffc107")   ; constantes, números, avisos
      (type        "#b1b9f9")   ; periwinkle: tipos, permissão
      (var         "#e8e6dc")   ; variáveis (ivory mais claro)
      (str         "#4eba65")   ; strings, sucesso (verde Claude Code)
      (comment     "#6b6b6b")
      (doc         "#91918d")
      (warn        "#ffc107")
      (err         "#ff6b6b")
      (ok          "#4eba65")
      (blue        "#6a9bcc")   ; builtins, links
      (selection   "#2a2927")
      (hl          "#1f1e1d")
      (line-dim    "#6b6b6b"))

  (custom-theme-set-variables
   'claude-terminal
   '(frame-background-mode 'dark))

  (custom-theme-set-faces
   'claude-terminal

   ;; ---------------------------------------------------------------- Base
   `(default ((t (:foreground ,fg :background ,bg))))
   `(cursor ((t (:background ,accent))))
   `(border ((t (:background ,bg-1 :foreground ,bg+3))))
   `(fringe ((t (:background nil :foreground ,bg+4))))
   `(vertical-border ((t (:foreground ,bg+3))))
   `(window-divider ((t (:foreground ,bg+3))))
   `(window-divider-first-pixel ((t (:foreground ,bg+3))))
   `(window-divider-last-pixel ((t (:foreground ,bg+3))))
   `(link ((t (:foreground ,accent :underline t))))
   `(link-visited ((t (:foreground ,type :underline t))))
   `(match ((t (:background ,accent-bg :foreground ,black))))
   `(shadow ((t (:foreground ,bg+4))))
   `(minibuffer-prompt ((t (:foreground ,accent :weight bold))))
   `(region ((t (:background ,selection :foreground nil :extend t))))
   `(secondary-selection ((t (:background ,bg+2 :foreground nil :extend t))))
   `(trailing-whitespace ((t (:foreground ,black :background ,err))))
   `(tooltip ((t (:background ,bg+1 :foreground ,white))))
   `(header-line ((t (:background ,bg+1 :foreground ,fg))))
   `(error ((t (:foreground ,err :weight bold))))
   `(warning ((t (:foreground ,warn :weight bold))))
   `(success ((t (:foreground ,ok :weight bold))))
   `(escape-glyph ((t (:foreground ,const))))
   `(highlight ((t (:background ,hl :foreground nil :extend t))))
   `(hl-line ((t (:background ,hl :foreground nil :extend t))))
   `(completions-annotations ((t (:inherit shadow))))
   `(completions-common-part ((t (:foreground ,const))))
   `(completions-first-difference ((t (:foreground ,fn :weight bold))))
   `(file-name-shadow ((t (:foreground ,line-dim))))

   ;; ------------------------------------------------------------- Modeline
   `(mode-line ((t (:background ,bg+1 :foreground ,fg))))
   `(mode-line-buffer-id ((t (:foreground ,accent :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,fn :weight bold))))
   `(mode-line-highlight ((t (:background ,accent-bg :foreground ,black))))
   `(mode-line-inactive ((t (:background ,bg-1 :foreground ,line-dim))))

   ;; --------------------------------------------------- Números e busca
   `(line-number ((t (:inherit default :foreground ,line-dim))))
   `(line-number-current-line ((t (:inherit line-number :foreground ,fg :weight bold))))
   `(isearch ((t (:foreground ,black :background ,accent-bg :weight bold))))
   `(isearch-fail ((t (:foreground ,white :background ,err))))
   `(lazy-highlight ((t (:foreground ,white :background ,bg+3))))
   `(isearch-lazy-highlight-face ((t (:foreground ,white :background ,bg+3))))

   `(show-paren-match ((t (:background ,bg+3 :foreground ,white :weight bold))))
   `(show-paren-match-face ((t (:background ,bg+3 :foreground ,white :weight bold))))
   `(show-paren-mismatch ((t (:background ,err :foreground ,white :weight bold))))
   `(show-paren-mismatch-face ((t (:background ,err :foreground ,white :weight bold))))

   ;; -------------------------------------------------------------- Syntax
   `(font-lock-builtin-face ((t (:foreground ,blue))))
   `(font-lock-comment-face ((t (:foreground ,comment))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,comment))))
   `(font-lock-constant-face ((t (:foreground ,const))))
   `(font-lock-doc-face ((t (:foreground ,doc))))
   `(font-lock-doc-string-face ((t (:foreground ,doc))))
   `(font-lock-function-name-face ((t (:foreground ,fn :weight bold))))
   `(font-lock-keyword-face ((t (:foreground ,accent :weight bold))))
   `(font-lock-preprocessor-face ((t (:foreground ,warn))))
   `(font-lock-reference-face ((t (:foreground ,doc))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,const :weight bold))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,accent :weight bold))))
   `(font-lock-string-face ((t (:foreground ,str))))
   `(font-lock-type-face ((t (:foreground ,type))))
   `(font-lock-variable-name-face ((t (:foreground ,var))))
   `(font-lock-warning-face ((t (:foreground ,warn))))
   `(font-lock-negation-char-face ((t (:foreground ,fn))))
   `(font-lock-escape-face ((t (:foreground ,accent))))

   ;; ------------------------------------------ Compilação e diagnósticos
   `(compilation-info ((t (:foreground ,ok :inherit unspecified))))
   `(compilation-warning ((t (:foreground ,warn :weight bold :inherit unspecified))))
   `(compilation-error ((t (:foreground ,err))))
   `(compilation-line-number ((t (:foreground ,line-dim))))
   `(compilation-column-number ((t (:foreground ,line-dim))))
   `(compilation-mode-line-fail ((t (:foreground ,err :weight bold))))
   `(compilation-mode-line-exit ((t (:foreground ,ok :weight bold))))

   `(flymake-error ((t (:underline (:style wave :color ,err)))))
   `(flymake-warning ((t (:underline (:style wave :color ,warn)))))
   `(flymake-note ((t (:underline (:style wave :color ,accent)))))
   `(flycheck-error ((t (:underline (:style wave :color ,err)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,warn)))))
   `(flycheck-info ((t (:underline (:style wave :color ,accent)))))
   `(flycheck-fringe-error ((t (:foreground ,err))))
   `(flycheck-fringe-warning ((t (:foreground ,warn))))
   `(flycheck-fringe-info ((t (:foreground ,accent))))

   ;; ---------------------------------------------------------- Completion
   `(company-tooltip ((t (:foreground ,fg :background ,bg+1))))
   `(company-tooltip-selection ((t (:foreground ,black :background ,accent-bg))))
   `(company-tooltip-common ((t (:foreground ,fn))))
   `(company-tooltip-common-selection ((t (:foreground ,black :background ,accent-bg))))
   `(company-tooltip-annotation ((t (:foreground ,const :background ,bg+1))))
   `(company-tooltip-annotation-selection ((t (:foreground ,black :background ,accent-bg))))
   `(company-scrollbar-fg ((t (:background ,accent-bg))))
   `(company-scrollbar-bg ((t (:background ,bg+2))))
   `(company-preview ((t (:foreground ,black :background ,accent-bg))))
   `(company-preview-common ((t (:foreground ,fn :background ,bg+1))))

   ;; -------------------------------------------------------- Magit/diff
   `(magit-branch ((t (:foreground ,accent))))
   `(magit-branch-local ((t (:foreground ,accent))))
   `(magit-branch-remote ((t (:foreground ,ok))))
   `(magit-tag ((t (:foreground ,const))))
   `(magit-section-heading ((t (:foreground ,accent :weight bold))))
   `(magit-section-highlight ((t (:background ,bg+1))))
   `(magit-item-highlight ((t (:background ,bg+1))))
   `(magit-diff-hunk-header ((t (:background ,bg+2))))
   `(magit-diff-file-header ((t (:background ,bg+3))))
   `(magit-diff-added ((t (:foreground ,ok))))
   `(magit-diff-removed ((t (:foreground ,err))))
   `(magit-diff-added-highlight ((t (:foreground ,ok :background ,bg+1))))
   `(magit-diff-removed-highlight ((t (:foreground ,err :background ,bg+1))))
   `(diff-added ((t (:foreground ,ok :background nil))))
   `(diff-removed ((t (:foreground ,err :background nil))))
   `(diff-changed ((t (:foreground ,warn :background nil))))

   ;; ------------------------------------------------- Dired, Eshell, Org
   `(dired-directory ((t (:foreground ,accent :weight bold))))
   `(dired-symlink ((t (:foreground ,accent))))
   `(dired-header ((t (:foreground ,accent :weight bold))))
   `(dired-ignored ((t (:foreground ,line-dim))))
   `(dired-marked ((t (:foreground ,fn))))
   `(dired-flagged ((t (:foreground ,err))))
   `(eshell-ls-directory ((t (:foreground ,accent :weight bold))))
   `(eshell-ls-executable ((t (:foreground ,ok))))
   `(eshell-ls-symlink ((t (:foreground ,accent))))
   `(org-level-1 ((t (:foreground ,accent :weight bold))))
   `(org-level-2 ((t (:foreground ,fn :weight bold))))
   `(org-level-3 ((t (:foreground ,const :weight bold))))
   `(org-level-4 ((t (:foreground ,type :weight bold))))
   `(org-link ((t (:foreground ,accent :underline t))))
   `(org-todo ((t (:foreground ,err :weight bold))))
   `(org-done ((t (:foreground ,ok :weight bold))))

   ;; ------------------------------------------- Tab, terminal, Orderless
   `(tab-bar ((t (:background ,bg+1 :foreground ,line-dim))))
   `(tab-bar-tab ((t (:background ,bg :foreground ,accent :weight bold))))
   `(tab-bar-tab-inactive ((t (:background ,bg+1 :foreground ,line-dim))))
   `(term-color-black ((t (:foreground ,bg+3 :background ,bg+3))))
   `(term-color-red ((t (:foreground ,err :background ,err))))
   `(term-color-green ((t (:foreground ,ok :background ,ok))))
   `(term-color-yellow ((t (:foreground ,const :background ,const))))
   `(term-color-blue ((t (:foreground ,blue :background ,blue))))
   `(term-color-magenta ((t (:foreground ,fn :background ,fn))))
   `(term-color-cyan ((t (:foreground ,str :background ,str))))
   `(term-color-white ((t (:foreground ,fg :background ,white))))
   `(orderless-match-face-0 ((t (:foreground ,accent))))
   `(orderless-match-face-1 ((t (:foreground ,fn))))
   `(orderless-match-face-2 ((t (:foreground ,type))))
   `(orderless-match-face-3 ((t (:foreground ,const))))))

(provide-theme 'claude-terminal)

;;; claude-terminal-theme.el ends here
