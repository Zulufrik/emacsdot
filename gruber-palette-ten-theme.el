;;; gruber-palette-ten-theme.el --- Gruber dark theme from a ten-color palette -*- lexical-binding: t; -*-

;;; Commentary:
;; Gruber-inspired dark theme built around this palette:
;; #BE5500 #009699 #008EF4 #CE5F00 #007272
;; #0068C8 #B74400 #00BBB4 #5EA2FF #E46200

;;; Code:

(deftheme gruber-palette-ten
  "Gruber dark theme built from ten warm and cool palette colors.")

(let ((bg          "#181818")
      (bg-1        "#101010")
      (bg+1        "#282828")
      (bg+2        "#303030")
      (bg+3        "#484848")
      (bg+4        "#696969")
      (fg          "#f5f5f5")
      (white       "#ffffff")
      (black       "#000000")
      (orange      "#BE5500")
      (teal        "#009699")
      (blue        "#008EF4")
      (amber       "#CE5F00")
      (deep-teal   "#007272")
      (deep-blue   "#0068C8")
      (rust        "#B74400")
      (cyan        "#00BBB4")
      (light-blue  "#5EA2FF")
      (warm-orange "#E46200")
      (selection   "#484848")
      (hl          "#333333")
      (line-dim    "#696969"))

  (custom-theme-set-variables
   'gruber-palette-ten
   '(frame-background-mode 'dark))

  (custom-theme-set-faces
   'gruber-palette-ten

   ;; Base/interface
   `(default ((t (:foreground ,fg :background ,bg))))
   `(cursor ((t (:background ,white))))
   `(border ((t (:background ,bg-1 :foreground ,bg+3))))
   `(fringe ((t (:background nil :foreground ,bg+4))))
   `(vertical-border ((t (:foreground ,bg+3))))
   `(window-divider ((t (:foreground ,bg+3))))
   `(window-divider-first-pixel ((t (:foreground ,bg+3))))
   `(window-divider-last-pixel ((t (:foreground ,bg+3))))
   `(link ((t (:foreground ,light-blue :underline t))))
   `(link-visited ((t (:foreground ,teal :underline t))))
   `(match ((t (:background ,orange :foreground ,black))))
   `(shadow ((t (:foreground ,bg+4))))
   `(minibuffer-prompt ((t (:foreground ,orange :weight bold))))
   `(region ((t (:background ,selection :foreground nil :extend t))))
   `(secondary-selection ((t (:background ,bg+2 :foreground nil :extend t))))
   `(trailing-whitespace ((t (:foreground ,black :background ,rust))))
   `(tooltip ((t (:background ,bg+1 :foreground ,white))))
   `(header-line ((t (:background ,bg+1 :foreground ,fg))))
   `(error ((t (:foreground ,rust :weight bold))))
   `(warning ((t (:foreground ,warm-orange :weight bold))))
   `(success ((t (:foreground ,cyan :weight bold))))
   `(escape-glyph ((t (:foreground ,light-blue))))
   `(highlight ((t (:background ,hl :foreground nil :extend t))))
   `(hl-line ((t (:background ,hl :foreground nil :extend t))))
   `(completions-annotations ((t (:inherit shadow))))
   `(completions-common-part ((t (:foreground ,blue))))
   `(completions-first-difference ((t (:foreground ,cyan :weight bold))))
   `(file-name-shadow ((t (:foreground ,line-dim))))

   ;; Modeline
   `(mode-line ((t (:background ,bg+1 :foreground ,white))))
   `(mode-line-buffer-id ((t (:foreground ,light-blue :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,cyan :weight bold))))
   `(mode-line-highlight ((t (:background ,light-blue :foreground ,black))))
   `(mode-line-inactive ((t (:background ,bg-1 :foreground ,line-dim))))

   ;; Numbers and search
   `(line-number ((t (:inherit default :foreground ,line-dim))))
   `(line-number-current-line ((t (:inherit line-number :foreground ,white :weight bold))))
   `(isearch ((t (:foreground ,black :background ,cyan :weight bold))))
   `(isearch-fail ((t (:foreground ,white :background ,rust))))
   `(lazy-highlight ((t (:foreground ,white :background ,deep-blue))))
   `(isearch-lazy-highlight-face ((t (:foreground ,white :background ,deep-blue))))

   `(show-paren-match ((t (:background ,teal :foreground ,white :weight bold))))
   `(show-paren-match-face ((t (:background ,teal :foreground ,white :weight bold))))
   `(show-paren-mismatch ((t (:background ,rust :foreground ,white :weight bold))))
   `(show-paren-mismatch-face ((t (:background ,rust :foreground ,white :weight bold))))

   ;; Syntax
   `(font-lock-builtin-face ((t (:foreground ,deep-blue))))
   `(font-lock-comment-face ((t (:foreground ,deep-teal))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,deep-teal))))
   `(font-lock-constant-face ((t (:foreground ,amber))))
   `(font-lock-doc-face ((t (:foreground ,teal))))
   `(font-lock-doc-string-face ((t (:foreground ,teal))))
   `(font-lock-function-name-face ((t (:foreground ,blue))))
   `(font-lock-keyword-face ((t (:foreground ,orange :weight bold))))
   `(font-lock-preprocessor-face ((t (:foreground ,warm-orange))))
   `(font-lock-reference-face ((t (:foreground ,teal))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,amber :weight bold))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,light-blue :weight bold))))
   `(font-lock-string-face ((t (:foreground ,light-blue))))
   `(font-lock-type-face ((t (:foreground ,cyan))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-warning-face ((t (:foreground ,warm-orange))))
   `(font-lock-negation-char-face ((t (:foreground ,orange))))
   `(font-lock-escape-face ((t (:foreground ,teal))))

   ;; Compilation and diagnostics
   `(compilation-info ((t (:foreground ,cyan :inherit unspecified))))
   `(compilation-warning ((t (:foreground ,warm-orange :weight bold :inherit unspecified))))
   `(compilation-error ((t (:foreground ,rust))))
   `(compilation-line-number ((t (:foreground ,line-dim))))
   `(compilation-column-number ((t (:foreground ,line-dim))))
   `(compilation-mode-line-fail ((t (:foreground ,rust :weight bold))))
   `(compilation-mode-line-exit ((t (:foreground ,cyan :weight bold))))

   `(flymake-error ((t (:underline (:style wave :color ,rust)))))
   `(flymake-warning ((t (:underline (:style wave :color ,warm-orange)))))
   `(flymake-note ((t (:underline (:style wave :color ,cyan)))))
   `(flycheck-error ((t (:underline (:style wave :color ,rust)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,warm-orange)))))
   `(flycheck-info ((t (:underline (:style wave :color ,cyan)))))
   `(flycheck-fringe-error ((t (:foreground ,rust))))
   `(flycheck-fringe-warning ((t (:foreground ,warm-orange))))
   `(flycheck-fringe-info ((t (:foreground ,cyan))))

   ;; Completion
   `(company-tooltip ((t (:foreground ,fg :background ,bg+1))))
   `(company-tooltip-selection ((t (:foreground ,white :background ,deep-blue))))
   `(company-tooltip-common ((t (:foreground ,cyan))))
   `(company-tooltip-common-selection ((t (:foreground ,cyan :background ,deep-blue))))
   `(company-tooltip-annotation ((t (:foreground ,amber :background ,bg+1))))
   `(company-tooltip-annotation-selection ((t (:foreground ,warm-orange :background ,deep-blue))))
   `(company-scrollbar-fg ((t (:background ,blue))))
   `(company-scrollbar-bg ((t (:background ,bg+2))))
   `(company-preview ((t (:background ,deep-blue))))
   `(company-preview-common ((t (:foreground ,cyan :background ,bg+1))))

   ;; Magit and diff
   `(magit-branch ((t (:foreground ,light-blue))))
   `(magit-branch-local ((t (:foreground ,light-blue))))
   `(magit-branch-remote ((t (:foreground ,cyan))))
   `(magit-tag ((t (:foreground ,orange))))
   `(magit-section-heading ((t (:foreground ,cyan :weight bold))))
   `(magit-section-highlight ((t (:background ,bg+1))))
   `(magit-item-highlight ((t (:background ,bg+1))))
   `(magit-diff-hunk-header ((t (:background ,bg+2))))
   `(magit-diff-file-header ((t (:background ,bg+3))))
   `(magit-diff-added ((t (:foreground ,cyan))))
   `(magit-diff-removed ((t (:foreground ,rust))))
   `(magit-diff-added-highlight ((t (:foreground ,cyan :background ,bg+1))))
   `(magit-diff-removed-highlight ((t (:foreground ,rust :background ,bg+1))))
   `(diff-added ((t (:foreground ,cyan :background nil))))
   `(diff-removed ((t (:foreground ,rust :background nil))))
   `(diff-changed ((t (:foreground ,warm-orange :background nil))))

   ;; Dired, Eshell, Org
   `(dired-directory ((t (:foreground ,blue :weight bold))))
   `(dired-symlink ((t (:foreground ,cyan))))
   `(dired-header ((t (:foreground ,light-blue :weight bold))))
   `(dired-ignored ((t (:foreground ,line-dim))))
   `(dired-marked ((t (:foreground ,orange))))
   `(dired-flagged ((t (:foreground ,rust))))
   `(eshell-ls-directory ((t (:foreground ,blue :weight bold))))
   `(eshell-ls-executable ((t (:foreground ,cyan))))
   `(eshell-ls-symlink ((t (:foreground ,light-blue))))
   `(org-level-1 ((t (:foreground ,orange :weight bold))))
   `(org-level-2 ((t (:foreground ,cyan :weight bold))))
   `(org-level-3 ((t (:foreground ,light-blue :weight bold))))
   `(org-level-4 ((t (:foreground ,warm-orange :weight bold))))
   `(org-link ((t (:foreground ,light-blue :underline t))))
   `(org-todo ((t (:foreground ,rust :weight bold))))
   `(org-done ((t (:foreground ,cyan :weight bold))))

   ;; Tab/terminal/Orderless
   `(tab-bar ((t (:background ,bg+1 :foreground ,line-dim))))
   `(tab-bar-tab ((t (:background ,bg :foreground ,cyan :weight bold))))
   `(tab-bar-tab-inactive ((t (:background ,bg+1 :foreground ,line-dim))))
   `(term-color-black ((t (:foreground ,bg+3 :background ,bg+3))))
   `(term-color-red ((t (:foreground ,rust :background ,rust))))
   `(term-color-green ((t (:foreground ,cyan :background ,cyan))))
   `(term-color-yellow ((t (:foreground ,warm-orange :background ,warm-orange))))
   `(term-color-blue ((t (:foreground ,blue :background ,blue))))
   `(term-color-magenta ((t (:foreground ,amber :background ,amber))))
   `(term-color-cyan ((t (:foreground ,teal :background ,teal))))
   `(term-color-white ((t (:foreground ,fg :background ,white))))
   `(orderless-match-face-0 ((t (:foreground ,orange))))
   `(orderless-match-face-1 ((t (:foreground ,cyan))))
   `(orderless-match-face-2 ((t (:foreground ,warm-orange))))
   `(orderless-match-face-3 ((t (:foreground ,light-blue))))))

(provide-theme 'gruber-palette-ten)

;;; gruber-palette-ten-theme.el ends here
