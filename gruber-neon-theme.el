;;; gruber-neon-theme.el --- Gruber dark theme with an earthy palette -*- lexical-binding: t; no-byte-compile: t; -*-

;;; Commentary:
;; Tema escuro no estilo Gruber, montado a partir desta paleta (colorkit):
;;
;;   #302c25   marrom-oliva  (fundo)
;;   #3e3c2c   oliva escuro  (mode-line, camadas de UI)
;;   #625a44   taupe escuro  (bordas, seleção de par)
;;   #8c856e   taupe         (comentários, docs)
;;   #aca994   sálvia        (strings, sucesso)
;;   #aa977a   khaki         (tipos)
;;   #a39581   khaki 30% dessaturado (variáveis)
;;   #a17e5b   tan           (constantes, avisos)
;;   #ecdab1   areia clara   (funções)
;;   #e4daca   creme         (texto)
;;   #3787aa   azul          (acento principal, fundo: isearch/match)
;;   #4ea1c6   azul +10% luz  (acento de texto: keywords, prompt, links)
;;
;; Fundo #302c25. Os tons #3e3c2c e #625a44 viram camadas de fundo. Dois
;; ajustes derivados: o azul sobe 10% de luminosidade quando é texto (sobre
;; #3e3c2c o exato ficava em 2.8:1) e o vermelho de erro #cc6b45 é criado,
;; porque a paleta não tem cor de alarme.
;;
;; Uso:
;;   M-x load-theme RET gruber-neon RET
;; ou
;;   M-: (dotfiles/apply-theme 'gruber-neon) RET

;;; Code:

(deftheme gruber-neon
  "Gruber dark theme built from an earthy ten-color palette.")

(let ((bg          "#302c25")
      (bg-1        "#262219")
      (bg+1        "#3e3c2c")
      (bg+2        "#4a4636")
      (bg+3        "#625a44")
      (bg+4        "#8c856e")
      (fg          "#e4daca")
      (white       "#ecdab1")
      (black       "#1a1712")
      (accent      "#4ea1c6")   ; azul +10% luz: texto (keywords, prompt, links)
      (accent-bg   "#3787aa")   ; azul exato da paleta: fundos (isearch, match)
      (fn          "#ecdab1")   ; funções (bold)
      (const       "#a17e5b")   ; constantes, números, avisos
      (type        "#aa977a")   ; tipos
      (var         "#a39581")   ; tipo 30% dessaturado (variáveis)
      (str         "#aca994")   ; strings, sucesso
      (comment     "#8c856e")   ; comentários
      (doc         "#8c856e")   ; docs
      (warn        "#a17e5b")
      (err         "#cc6b45")   ; derivado: a paleta não tem vermelho
      (ok          "#aca994")
      (selection   "#4a4636")
      (hl          "#3a362b")
      (line-dim    "#8c856e"))

  (custom-theme-set-variables
   'gruber-neon
   '(frame-background-mode 'dark))

  (custom-theme-set-faces
   'gruber-neon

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
   `(link-visited ((t (:foreground ,const :underline t))))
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
   `(font-lock-builtin-face ((t (:foreground ,accent))))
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
   `(term-color-blue ((t (:foreground ,accent :background ,accent-bg))))
   `(term-color-magenta ((t (:foreground ,fn :background ,fn))))
   `(term-color-cyan ((t (:foreground ,str :background ,str))))
   `(term-color-white ((t (:foreground ,fg :background ,white))))
   `(orderless-match-face-0 ((t (:foreground ,accent))))
   `(orderless-match-face-1 ((t (:foreground ,fn))))
   `(orderless-match-face-2 ((t (:foreground ,type))))
   `(orderless-match-face-3 ((t (:foreground ,const))))))

(provide-theme 'gruber-neon)

;;; gruber-neon-theme.el ends here
