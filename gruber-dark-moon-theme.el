;;; gruber-dark-moon-theme.el --- Gruber dark with moon palette -*- lexical-binding: t; -*-

;;; Commentary:
;; Palette: #624C82 #EFF1E1 #282345 #AFBE74 #181522 #8A8C4E #49376D #C6CB7F #9A97B9 #A0A863
;;
;; Background  : #181522
;; Foreground  : #EFF1E1
;; Keywords    : #624C82
;; Functions   : #282345
;; Types       : #AFBE74
;; Strings     : #C6CB7F
;; Const/bools : #8A8C4E
;; Variables   : #9A97B9
;; Comments    : #A0A863
;; Errors      : #49376D
;; Warnings    : #A0A863

;;; Code:

(deftheme gruber-dark-moon
  "Gruber dark with moon palette (#181522 background, #EFF1E1 foreground).")

(let ((bg          "#181522")
      (bg-1        "#100c18")
      (bg+1        "#282345")
      (bg+2        "#3a3456")
      (bg+3        "#4c4466")
      (bg+4        "#5e5678")
      (fg          "#EFF1E1")
      (white       "#ffffff")
      (black       "#000000")
      (purple-dark "#624C82")
      (purple-med  "#49376D")
      (purple-light "#9A97B9")
      (green-main  "#AFBE74")
      (green-soft  "#8A8C4E")
      (green-light "#C6CB7F")
      (green-pale  "#A0A863")
      (selection   "#4c4466")
      (hl          "#282345")
      (line-dim    "#5e5678"))

  (custom-theme-set-variables
   'gruber-dark-moon
   '(frame-background-mode 'dark))

  (custom-theme-set-faces
   'gruber-dark-moon

   ;; Base / UI
   `(default ((t (:foreground ,fg :background ,bg))))
   `(cursor ((t (:background ,white))))
   `(border ((t (:background ,bg-1 :foreground ,bg+3))))
   `(fringe ((t (:background nil :foreground ,bg+4))))
   `(vertical-border ((t (:foreground ,bg+3))))
   `(window-divider ((t (:foreground ,bg+3))))
   `(window-divider-first-pixel ((t (:foreground ,bg+3))))
   `(window-divider-last-pixel ((t (:foreground ,bg+3))))
   `(link ((t (:foreground ,purple-light :underline t))))
   `(link-visited ((t (:foreground ,green-light :underline t))))
   `(match ((t (:background ,bg+3))))
   `(shadow ((t (:foreground ,bg+4))))
   `(minibuffer-prompt ((t (:foreground ,purple-dark :weight bold))))
   `(region ((t (:background ,selection :foreground nil :extend t))))
   `(secondary-selection ((t (:background ,bg+2 :foreground nil :extend t))))
   `(trailing-whitespace ((t (:foreground ,black :background ,purple-med))))
   `(tooltip ((t (:background ,bg+1 :foreground ,white))))
   `(header-line ((t (:background ,bg+1 :foreground ,fg))))
   `(error ((t (:foreground ,purple-med :weight bold))))
   `(warning ((t (:foreground ,green-soft :weight bold))))
   `(success ((t (:foreground ,green-main :weight bold))))
   `(escape-glyph ((t (:foreground ,purple-light))))
   `(highlight ((t (:background ,hl :foreground nil :extend t))))
   `(hl-line ((t (:background ,hl :foreground nil :extend t))))
   `(completions-annotations ((t (:inherit shadow))))
   `(completions-common-part ((t (:foreground ,purple-dark))))
   `(completions-first-difference ((t (:foreground ,green-light :weight bold))))
   `(file-name-shadow ((t (:foreground ,line-dim))))

   ;; Mode line
   `(mode-line ((t (:background ,bg+1 :foreground ,white))))
   `(mode-line-buffer-id ((t (:foreground ,green-light :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,green-light :weight bold))))
   `(mode-line-highlight ((t (:background ,green-light :foreground ,bg))))
   `(mode-line-inactive ((t (:background ,bg-1 :foreground ,line-dim))))

   ;; Line numbers
   `(line-number ((t (:inherit default :foreground ,line-dim))))
   `(line-number-current-line ((t (:inherit line-number :foreground ,white :weight bold))))

   ;; Search
   `(isearch ((t (:foreground ,black :background ,green-light :weight bold))))
   `(isearch-fail ((t (:foreground ,white :background ,purple-med))))
   `(lazy-highlight ((t (:foreground ,white :background ,purple-dark))))
   `(isearch-lazy-highlight-face ((t (:foreground ,white :background ,purple-dark))))

   ;; Show paren
   `(show-paren-match ((t (:background ,green-soft :foreground ,white :weight bold))))
   `(show-paren-match-face ((t (:background ,green-soft :foreground ,white :weight bold))))
   `(show-paren-mismatch ((t (:background ,purple-med :foreground ,white :weight bold))))
   `(show-paren-mismatch-face ((t (:background ,purple-med :foreground ,white :weight bold))))

   ;; Syntax
   `(font-lock-builtin-face ((t (:foreground ,purple-dark))))
   `(font-lock-comment-face ((t (:foreground ,green-pale))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,green-pale))))
   `(font-lock-constant-face ((t (:foreground ,green-soft))))
   `(font-lock-doc-face ((t (:foreground ,purple-light))))
   `(font-lock-doc-string-face ((t (:foreground ,purple-light))))
   `(font-lock-function-name-face ((t (:foreground ,purple-med))))
   `(font-lock-keyword-face ((t (:foreground ,purple-dark :weight bold))))
   `(font-lock-preprocessor-face ((t (:foreground ,green-soft))))
   `(font-lock-reference-face ((t (:foreground ,purple-light))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,green-pale :weight bold))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,green-main :weight bold))))
   `(font-lock-string-face ((t (:foreground ,green-light))))
   `(font-lock-type-face ((t (:foreground ,green-main))))
   `(font-lock-variable-name-face ((t (:foreground ,purple-light))))
   `(font-lock-warning-face ((t (:foreground ,green-soft))))
   `(font-lock-negation-char-face ((t (:foreground ,purple-dark))))
   `(font-lock-escape-face ((t (:foreground ,green-light))))

   ;; Compilation
   `(compilation-info ((t (:foreground ,green-main :inherit unspecified))))
   `(compilation-warning ((t (:foreground ,green-soft :weight bold :inherit unspecified))))
   `(compilation-error ((t (:foreground ,purple-med))))
   `(compilation-line-number ((t (:foreground ,line-dim))))
   `(compilation-column-number ((t (:foreground ,line-dim))))
   `(compilation-mode-line-fail ((t (:foreground ,purple-med :weight bold))))
   `(compilation-mode-line-exit ((t (:foreground ,green-main :weight bold))))

   ;; Diagnostics
   `(flymake-error ((t (:underline (:style wave :color ,purple-med)))))
   `(flymake-warning ((t (:underline (:style wave :color ,green-soft)))))
   `(flymake-note ((t (:underline (:style wave :color ,purple-light)))))
   `(flycheck-error ((t (:underline (:style wave :color ,purple-med)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,green-soft)))))
   `(flycheck-info ((t (:underline (:style wave :color ,purple-light)))))
   `(flycheck-fringe-error ((t (:foreground ,purple-med))))
   `(flycheck-fringe-warning ((t (:foreground ,green-soft))))
   `(flycheck-fringe-info ((t (:foreground ,purple-light))))

   ;; Company
   `(company-tooltip ((t (:foreground ,fg :background ,bg+1))))
   `(company-tooltip-selection ((t (:foreground ,white :background ,purple-dark))))
   `(company-tooltip-common ((t (:foreground ,purple-light))))
   `(company-tooltip-common-selection ((t (:foreground ,purple-light :background ,purple-dark))))
   `(company-tooltip-annotation ((t (:foreground ,green-soft :background ,bg+1))))
   `(company-tooltip-annotation-selection ((t (:foreground ,green-pale :background ,purple-dark))))
   `(company-scrollbar-fg ((t (:background ,purple-dark))))
   `(company-scrollbar-bg ((t (:background ,bg+2))))
   `(company-preview ((t (:background ,purple-dark))))
   `(company-preview-common ((t (:foreground ,purple-light :background ,bg+1))))

   ;; Magit / diff
   `(magit-branch ((t (:foreground ,purple-light))))
   `(magit-branch-local ((t (:foreground ,purple-light))))
   `(magit-branch-remote ((t (:foreground ,green-light))))
   `(magit-tag ((t (:foreground ,purple-dark))))
   `(magit-section-heading ((t (:foreground ,green-light :weight bold))))
   `(magit-section-highlight ((t (:background ,bg+1))))
   `(magit-item-highlight ((t (:background ,bg+1))))
   `(magit-diff-hunk-header ((t (:background ,bg+2))))
   `(magit-diff-file-header ((t (:background ,bg+3))))
   `(magit-diff-added ((t (:foreground ,green-main))))
   `(magit-diff-removed ((t (:foreground ,purple-med))))
   `(magit-diff-added-highlight ((t (:foreground ,green-main :background ,bg+1))))
   `(magit-diff-removed-highlight ((t (:foreground ,purple-med :background ,bg+1))))
   `(diff-added ((t (:foreground ,green-main :background nil))))
   `(diff-removed ((t (:foreground ,purple-med :background nil))))
   `(diff-changed ((t (:foreground ,green-soft :background nil))))

   ;; Dired / Eshell / Org
   `(dired-directory ((t (:foreground ,purple-dark :weight bold))))
   `(dired-symlink ((t (:foreground ,green-light))))
   `(dired-header ((t (:foreground ,purple-light :weight bold))))
   `(dired-ignored ((t (:foreground ,line-dim))))
   `(dired-marked ((t (:foreground ,purple-dark))))
   `(dired-flagged ((t (:foreground ,purple-med))))
   `(eshell-ls-directory ((t (:foreground ,purple-dark :weight bold))))
   `(eshell-ls-executable ((t (:foreground ,green-main))))
   `(eshell-ls-symlink ((t (:foreground ,purple-light))))
   `(eshell-ls-backup ((t (:foreground ,line-dim))))
   `(org-level-1 ((t (:foreground ,purple-dark :weight bold))))
   `(org-level-2 ((t (:foreground ,green-main :weight bold))))
   `(org-level-3 ((t (:foreground ,purple-light :weight bold))))
   `(org-level-4 ((t (:foreground ,green-soft :weight bold))))
   `(org-link ((t (:foreground ,purple-light :underline t))))
   `(org-todo ((t (:foreground ,purple-med :weight bold))))
   `(org-done ((t (:foreground ,green-main :weight bold))))

   ;; Tab / terminal / Orderless
   `(tab-bar ((t (:background ,bg+1 :foreground ,line-dim))))
   `(tab-bar-tab ((t (:background ,bg :foreground ,green-light :weight bold))))
   `(tab-bar-tab-inactive ((t (:background ,bg+1 :foreground ,line-dim))))
   `(term-color-black ((t (:foreground ,bg+3 :background ,bg+3))))
   `(term-color-red ((t (:foreground ,purple-med :background ,purple-med))))
   `(term-color-green ((t (:foreground ,green-main :background ,green-main))))
   `(term-color-yellow ((t (:foreground ,green-soft :background ,green-soft))))
   `(term-color-blue ((t (:foreground ,purple-dark :background ,purple-dark))))
   `(term-color-magenta ((t (:foreground ,purple-light :background ,purple-light))))
   `(term-color-cyan ((t (:foreground ,green-light :background ,green-light))))
   `(term-color-white ((t (:foreground ,fg :background ,white))))
   `(orderless-match-face-0 ((t (:foreground ,purple-dark))))
   `(orderless-match-face-1 ((t (:foreground ,green-main))))
   `(orderless-match-face-2 ((t (:foreground ,green-soft))))
   `(orderless-match-face-3 ((t (:foreground ,purple-light))))))

(provide-theme 'gruber-dark-moon)

;; Local Variables:
;; no-byte-compile: t
;; indent-tabs-mode: nil
;; End:

;;; gruber-dark-moon-theme.el ends here
