;;; gruber-dark-forest-theme.el --- Gruber dark forest theme -*- lexical-binding: t; -*-

;;; Commentary:
;; Variante do gruber-dark-moon focada no verde #30572B.
;; Fundo #0E1A10, texto #EFF1E1.
;;
;;   #30572B   verde floresta  (selection, modeline)
;;   #6FAE63   verde folha     (keywords)
;;   #9AD98F   verde broto     (builtins)
;;   #4FC3A1   verde riacho    (funções)
;;   #D9B85C   dourado         (tipos, avisos)
;;   #AFBE74   verde-oliva     (strings)
;;   #E07A86   rosa fruta      (bools/constantes, erros)
;;   #C98F4E   cobre           (números, escapes)
;;   #9DB3A0   cinza-verde     (variáveis, docs)
;;   #7E9C82   verde musgo     (comentários)
;;   #0E1A10   fundo
;;
;; Usado por: dirs, tipos, strings, variáveis, comentários, modeline ativa.

;;; Code:

(deftheme gruber-dark-forest
  "Gruber dark forest theme (#30572B on #0E1A10).")

(let ((bg          "#0E1A10")
      (bg-1        "#08110A")
      (bg+1        "#16261A")
      (bg+2        "#1F3424")
      (bg+3        "#2A4630")
      (bg+4        "#3A5C41")
      (fg          "#EFF1E1")
      (white       "#ffffff")
      (black       "#000000")
      (forest       "#30572B")
      (forest-fg    "#6FAE63")
      (forest-light "#5A8055")
      (forest-dim   "#223C1E")
      (fern         "#9AD98F")
      (teal         "#4FC3A1")
      (gold         "#D9B85C")
      (leaf         "#AFBE74")
      (leaf-pale    "#C6CB7F")
      (berry        "#E07A86")
      (copper       "#C98F4E")
      (sage         "#9DB3A0")
      (pine         "#7E9C82")
      (amber        "#A0A863")
      (selection   "#30572B")
      (hl          "#17291B")
      (line-dim    "#4F7356"))

  (custom-theme-set-variables
   'gruber-dark-forest
   '(frame-background-mode 'dark))

  (custom-theme-set-faces
   'gruber-dark-forest

   ;; Base / UI
   `(default ((t (:foreground ,fg :background ,bg))))
   `(cursor ((t (:background ,fg))))
   `(border ((t (:background ,bg-1 :foreground ,bg+3))))
   `(fringe ((t (:background nil :foreground ,bg+4))))
   `(vertical-border ((t (:foreground ,bg+3))))
   `(window-divider ((t (:foreground ,bg+3))))
   `(window-divider-first-pixel ((t (:foreground ,bg+3))))
   `(window-divider-last-pixel ((t (:foreground ,bg+3))))
   `(link ((t (:foreground ,teal :underline t))))
   `(link-visited ((t (:foreground ,sage :underline t))))
   `(match ((t (:background ,forest))))
   `(shadow ((t (:foreground ,bg+4))))
   `(minibuffer-prompt ((t (:foreground ,forest-fg :weight bold))))
   `(region ((t (:background ,selection :foreground nil :extend t))))
   `(secondary-selection ((t (:background ,bg+2 :foreground nil :extend t))))
   `(trailing-whitespace ((t (:foreground ,black :background ,amber))))
   `(tooltip ((t (:background ,bg+1 :foreground ,white))))
   `(header-line ((t (:background ,bg+1 :foreground ,fg))))
   `(error ((t (:foreground ,berry :weight bold))))
   `(warning ((t (:foreground ,gold :weight bold))))
   `(success ((t (:foreground ,leaf :weight bold))))
   `(escape-glyph ((t (:foreground ,copper))))
   `(highlight ((t (:background ,hl :foreground nil :extend t))))
   `(hl-line ((t (:background ,hl :foreground nil :extend t))))
   `(completions-annotations ((t (:inherit shadow))))
   `(completions-common-part ((t (:foreground ,forest-fg))))
   `(completions-first-difference ((t (:foreground ,leaf :weight bold))))
   `(file-name-shadow ((t (:foreground ,line-dim))))

   ;; Mode line
   `(mode-line ((t (:background ,forest :foreground ,fg))))
   `(mode-line-buffer-id ((t (:foreground ,fg :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,fg :weight bold))))
   `(mode-line-highlight ((t (:background ,forest-light :foreground ,bg))))
   `(mode-line-inactive ((t (:background ,bg-1 :foreground ,line-dim))))

   ;; Line numbers
   `(line-number ((t (:inherit default :foreground ,line-dim))))
   `(line-number-current-line ((t (:inherit line-number :foreground ,white :weight bold))))

   ;; Search
   `(isearch ((t (:foreground ,black :background ,forest :weight bold))))
   `(isearch-fail ((t (:foreground ,black :background ,berry))))
   `(lazy-highlight ((t (:foreground ,white :background ,forest-light))))
   `(isearch-lazy-highlight-face ((t (:foreground ,white :background ,forest-light))))

   ;; Show paren
   `(show-paren-match ((t (:background ,forest-light :foreground ,white :weight bold))))
   `(show-paren-match-face ((t (:background ,forest-light :foreground ,white :weight bold))))
   `(show-paren-mismatch ((t (:background ,berry :foreground ,black :weight bold))))
   `(show-paren-mismatch-face ((t (:background ,berry :foreground ,black :weight bold))))

   ;; Syntax
   `(font-lock-builtin-face ((t (:foreground ,fern))))
   `(font-lock-comment-face ((t (:foreground ,pine))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,pine))))
   `(font-lock-constant-face ((t (:foreground ,berry))))
   `(font-lock-doc-face ((t (:foreground ,sage))))
   `(font-lock-doc-string-face ((t (:foreground ,sage))))
   `(font-lock-function-name-face ((t (:foreground ,teal))))
   `(font-lock-keyword-face ((t (:foreground ,forest-fg :weight bold))))
   `(font-lock-number-face ((t (:foreground ,copper))))
   `(font-lock-preprocessor-face ((t (:foreground ,sage))))
   `(font-lock-reference-face ((t (:foreground ,sage))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,gold :weight bold))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,leaf :weight bold))))
   `(font-lock-string-face ((t (:foreground ,leaf))))
   `(font-lock-type-face ((t (:foreground ,gold))))
   `(font-lock-variable-name-face ((t (:foreground ,sage))))
   `(font-lock-warning-face ((t (:foreground ,gold))))
   `(font-lock-negation-char-face ((t (:foreground ,teal))))
   `(font-lock-escape-face ((t (:foreground ,copper))))

   ;; Compilation
   `(compilation-info ((t (:foreground ,leaf :inherit unspecified))))
   `(compilation-warning ((t (:foreground ,gold :weight bold :inherit unspecified))))
   `(compilation-error ((t (:foreground ,berry))))
   `(compilation-line-number ((t (:foreground ,line-dim))))
   `(compilation-column-number ((t (:foreground ,line-dim))))
   `(compilation-mode-line-fail ((t (:foreground ,berry :weight bold))))
   `(compilation-mode-line-exit ((t (:foreground ,leaf :weight bold))))

   ;; Diagnostics
   `(flymake-error ((t (:underline (:style wave :color ,berry)))))
   `(flymake-warning ((t (:underline (:style wave :color ,gold)))))
   `(flymake-note ((t (:underline (:style wave :color ,teal)))))
   `(flycheck-error ((t (:underline (:style wave :color ,berry)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,gold)))))
   `(flycheck-info ((t (:underline (:style wave :color ,teal)))))
   `(flycheck-fringe-error ((t (:foreground ,berry))))
   `(flycheck-fringe-warning ((t (:foreground ,gold))))
   `(flycheck-fringe-info ((t (:foreground ,teal))))

   ;; Company
   `(company-tooltip ((t (:foreground ,fg :background ,bg+1))))
   `(company-tooltip-selection ((t (:foreground ,white :background ,forest))))
   `(company-tooltip-common ((t (:foreground ,sage))))
   `(company-tooltip-common-selection ((t (:foreground ,sage :background ,forest))))
   `(company-tooltip-annotation ((t (:foreground ,leaf :background ,bg+1))))
   `(company-tooltip-annotation-selection ((t (:foreground ,leaf-pale :background ,forest))))
   `(company-scrollbar-fg ((t (:background ,forest))))
   `(company-scrollbar-bg ((t (:background ,bg+2))))
   `(company-preview ((t (:background ,forest))))
   `(company-preview-common ((t (:foreground ,sage :background ,bg+1))))

   ;; Magit / diff
   `(magit-branch ((t (:foreground ,fern))))
   `(magit-branch-local ((t (:foreground ,fern))))
   `(magit-branch-remote ((t (:foreground ,leaf))))
   `(magit-tag ((t (:foreground ,forest-fg))))
   `(magit-section-heading ((t (:foreground ,leaf :weight bold))))
   `(magit-section-highlight ((t (:background ,bg+1))))
   `(magit-item-highlight ((t (:background ,bg+1))))
   `(magit-diff-hunk-header ((t (:background ,bg+2))))
   `(magit-diff-file-header ((t (:background ,bg+3))))
   `(magit-diff-added ((t (:foreground ,leaf))))
   `(magit-diff-removed ((t (:foreground ,berry))))
   `(magit-diff-added-highlight ((t (:foreground ,leaf :background ,bg+1))))
   `(magit-diff-removed-highlight ((t (:foreground ,berry :background ,bg+1))))
   `(diff-added ((t (:foreground ,leaf :background nil))))
   `(diff-removed ((t (:foreground ,berry :background nil))))
   `(diff-changed ((t (:foreground ,gold :background nil))))

   ;; Dired / Eshell / Org
   `(dired-directory ((t (:foreground ,forest-fg :weight bold))))
   `(dired-symlink ((t (:foreground ,leaf))))
   `(dired-header ((t (:foreground ,sage :weight bold))))
   `(dired-ignored ((t (:foreground ,line-dim))))
   `(dired-marked ((t (:foreground ,teal))))
   `(dired-flagged ((t (:foreground ,berry))))
   `(eshell-ls-directory ((t (:foreground ,forest-fg :weight bold))))
   `(eshell-ls-executable ((t (:foreground ,leaf))))
   `(eshell-ls-symlink ((t (:foreground ,sage))))
   `(eshell-ls-backup ((t (:foreground ,line-dim))))
   `(org-level-1 ((t (:foreground ,forest-fg :weight bold))))
   `(org-level-2 ((t (:foreground ,leaf :weight bold))))
   `(org-level-3 ((t (:foreground ,sage :weight bold))))
   `(org-level-4 ((t (:foreground ,gold :weight bold))))
   `(org-link ((t (:foreground ,teal :underline t))))
   `(org-todo ((t (:foreground ,berry :weight bold))))
   `(org-done ((t (:foreground ,leaf :weight bold))))

   ;; Tab / terminal / Orderless
   `(tab-bar ((t (:background ,bg+1 :foreground ,line-dim))))
   `(tab-bar-tab ((t (:background ,bg :foreground ,forest-fg :weight bold))))
   `(tab-bar-tab-inactive ((t (:background ,bg+1 :foreground ,line-dim))))
   `(term-color-black ((t (:foreground ,bg+3 :background ,bg+3))))
   `(term-color-red ((t (:foreground ,berry :background ,berry))))
   `(term-color-green ((t (:foreground ,leaf :background ,leaf))))
   `(term-color-yellow ((t (:foreground ,gold :background ,gold))))
   `(term-color-blue ((t (:foreground ,forest-fg :background ,forest-fg))))
   `(term-color-magenta ((t (:foreground ,copper :background ,copper))))
   `(term-color-cyan ((t (:foreground ,teal :background ,teal))))
   `(term-color-white ((t (:foreground ,fg :background ,white))))
   `(orderless-match-face-0 ((t (:foreground ,teal))))
   `(orderless-match-face-1 ((t (:foreground ,leaf))))
   `(orderless-match-face-2 ((t (:foreground ,gold))))
   `(orderless-match-face-3 ((t (:foreground ,sage))))))

(provide-theme 'gruber-dark-forest)

;; Local Variables:
;; no-byte-compile: t
;; indent-tabs-mode: nil
;; End:

;;; gruber-dark-forest-theme.el ends here
