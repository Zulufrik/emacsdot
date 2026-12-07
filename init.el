;;; init.el --- Emacs 30.2 init (rexim/dotfiles style)  -*- lexical-binding: t; -*-

(require 'use-package)

;;; Make sure user binaries are reachable (go, pylsp, cargo, etc.)
(add-to-list 'exec-path "/home/zulu/go/bin")
(add-to-list 'exec-path "/home/zulu/.local/bin")
(add-to-list 'exec-path "/home/zulu/.cargo/bin")
(setenv "PATH" (concat "/home/zulu/.cargo/bin:/home/zulu/.local/bin:"
                       (getenv "PATH")))


;;; Corrigir TERM para evitar avisos de pyrepl/dumb no shell do Emacs
(setenv "TERM" "xterm-256color")

;;; Evitar aviso do pyrepl no run-python / python-shell
(setq python-shell-completion-native-enable nil)
(setq python-shell-interpreter "python3")

;;; Global editor settings

(setq inhibit-startup-screen t
      visible-bell nil
      ring-bell-function 'ignore
      indent-tabs-mode nil
      tab-width 4
      compile-command "make")

(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(fringe-mode 0)

;;; Números de linha relativos (estilo Vim) em todos os buffers
(global-display-line-numbers-mode t)
(setq display-line-numbers-type 'relative)
(column-number-mode t)
(global-hl-line-mode t)

;;; Garante contraste dos números de linha no tema tango-dark
(set-face-attribute 'line-number nil :foreground "gray70")

;;; Quality of life

(which-function-mode t)
(save-place-mode t)
(recentf-mode t)
(setq recentf-max-saved-items 100)

;; Nomes de buffer desambiguados pelo caminho, sem virar "pasta/arquivo" gigante
(setq uniquify-buffer-name-style 'forward
      uniquify-after-kill-buffer-p t)

;; Espaços no fim da linha só em código (vterm/compilation ficam limpos)
(defun dotfiles/enable-trailing-whitespace ()
  "Destaca espaços em branco no fim da linha no buffer atual."
  (setq show-trailing-whitespace t))

(add-hook 'prog-mode-hook #'dotfiles/enable-trailing-whitespace)
(add-hook 'conf-mode-hook #'dotfiles/enable-trailing-whitespace)

;; LSP fala muito; buffers maiores reduzem idas e voltas no processo
(setq read-process-output-max (* 1024 1024))

;;; Salvar sessão entre reinicializações (buffers abertos, posições, frames)
;; desktop-path padrão já grava em ~/.emacs.d/.emacs.desktop
(desktop-save-mode 1)

;;; Elementos do estilo Tsoding (sem tocar em tema ou keybinds)

;;; Destaque de parênteses (show-paren-mode)
(show-paren-mode t)

;;; Fechamento automático de pares () [] {} e aspas
;; Digitar o abre insere o fecha; digitar o fecha em cima de um par pula por cima.
(electric-pair-mode t)

;;; Ergonomia nativa (sem packages)

;; Histórico de minibuffer (M-x, isearch, find-file) entre sessões
(savehist-mode t)

;; Recarrega arquivos alterados no disco (útil ao trocar de branch)
(global-auto-revert-mode t)
(setq auto-revert-verbose nil
      global-auto-revert-non-file-buffers t)

;; C-c <left>/<right> desfaz/refaz o layout de janelas
(winner-mode t)

;; Repetição com uma tecla: C-x u u u, C-x o o o, M-g n n
(repeat-mode t)
(setq repeat-exit-timeout 1)

;; Par correspondente no echo area quando sai da tela
(setq show-paren-context-when-offscreen t)

;; Busca mostra "3/17"
(setq isearch-lazy-count t)

;; Um `]` acidental numa busca (ex.: "ja]") fica salvo no `search-ring'
;; pelo savehist e volta como pré-preenchimento do `C-s', fazendo toda
;; busca seguinte falhar. Descarta essas entradas ao iniciar.
(defun dotfiles/sanitize-search-ring ()
  "Remove do `search-ring' entradas com `]' (quase sempre digitadas por engano)."
  (setq search-ring
        (seq-filter (lambda (s)
                      (not (and (stringp s) (string-match-p "\\]" s))))
                    search-ring)))
(add-hook 'after-init-hook #'dotfiles/sanitize-search-ring)

;; Rolagem mais previsível
(setq scroll-conservatively 101
      scroll-margin 3
      scroll-preserve-screen-position t)

;; Menu de contexto no botão direito (GUI)
(context-menu-mode t)

;; Buffers de ajuda no tamanho do conteúdo
(temp-buffer-resize-mode t)

;; Kill ring sem duplicatas e sem perder o clipboard do sistema
(setq kill-do-not-save-duplicates t)
(setq save-interprogram-paste-before-kill t)

;; Java: M-f/M-b/M-d andam por camelCase
(add-hook 'java-mode-hook #'subword-mode)
(add-hook 'java-ts-mode-hook #'subword-mode)
(add-hook 'rust-mode-hook #'subword-mode)
(add-hook 'rust-ts-mode-hook #'subword-mode)

;;; Não criar arquivos de backup *~ (menos bagunça no diretório)
(setq make-backup-files nil)
(setq auto-save-default nil)

;;; Confirmação simples ao sair do Emacs
(setq confirm-kill-emacs 'y-or-n-p)

;;; CUA mode: C-x/C-c/C-v para cut/copy/paste e seleção com Shift
(cua-mode t)

;;; Keybinds de zoom rápido (C-u restaurado ao universal-argument nativo)
(global-set-key (kbd "C-=") #'text-scale-increase)
(global-set-key (kbd "C--") #'text-scale-decrease)
(global-set-key (kbd "C-0") #'text-scale-set)

;;; Theme

;; Tema local: variante do gruber-darker com acentos azuis (#179cec).
;; Arquivo: ~/.emacs.d/gruber-dark-blue-theme.el
;;
;; Pacotes de tema (MELPA), disponíveis para `load-theme'.
(use-package monokai-theme   :ensure t :defer t)
(use-package doom-themes     :ensure t :defer t)
(use-package dracula-theme   :ensure t :defer t)
(use-package gruvbox-theme   :ensure t :defer t)
(use-package nord-theme      :ensure t :defer t)
(use-package zenburn-theme   :ensure t :defer t)
(use-package solarized-theme :ensure t :defer t)
(use-package kaolin-themes   :ensure t :defer t)
(use-package idea-darkula-theme    :ensure t :defer t)
(use-package jetbrains-darcula-theme :ensure t :defer t)
(use-package eclipse-theme         :ensure t :defer t)
(use-package spacemacs-theme       :ensure t :defer t)

(defun dotfiles/color-luminance (color)
  "Luminância 0..1 de COLOR (\"#RRGGBB\" ou nome de cor), ou nil."
  (when (stringp color)
    (if (string-match "\\`#\\([0-9a-fA-F]\\{2\\}\\)\\([0-9a-fA-F]\\{2\\}\\)\\([0-9a-fA-F]\\{2\\}\\)\\'" color)
        (let ((r (/ (string-to-number (match-string 1 color) 16) 255.0))
              (g (/ (string-to-number (match-string 2 color) 16) 255.0))
              (b (/ (string-to-number (match-string 3 color) 16) 255.0)))
          (+ (* 0.2126 r) (* 0.7152 g) (* 0.0722 b)))
      (let ((rgb (ignore-errors (color-name-to-rgb color))))
        (when rgb
          (+ (* 0.2126 (nth 0 rgb))
             (* 0.7152 (nth 1 rgb))
             (* 0.0722 (nth 2 rgb))))))))

(defun dotfiles/theme-default-bg (theme)
  "Cor de fundo que THEME declara para a face `default', ou nil."
  (catch 'bg
    (dolist (s (get theme 'theme-settings))
      (when (and (eq (car-safe s) 'theme-face)
                 (eq (nth 1 s) 'default))
        (let ((specs (nth 3 s)))
          (when (consp specs)
            (dolist (entry specs)
              ;; o spec pode ser (DISPLAY . PLIST) ou (DISPLAY PLIST)
              (let ((bg (or (plist-get (cdr entry) :background)
                            (and (consp (cdr entry))
                                 (plist-get (cadr entry) :background)))))
                (when bg (throw 'bg bg))))))))))

(defun dotfiles/theme-light-p (&optional theme)
  "Non-nil se THEME (padrão: tema atual) tem fundo claro."
  (let* ((theme (or theme (car custom-enabled-themes)))
         (bg (or (and theme (dotfiles/theme-default-bg theme))
                 (face-attribute 'default :background (selected-frame) t)))
         (lum (dotfiles/color-luminance bg)))
    (and lum (> lum 0.5))))

(defun dotfiles/sync-frame-colors ()
  "Alinha as cores dos frames com as faces do tema atual.
Desktops/framesets antigos podem restaurar cores de outro tema."
  (dolist (frame (frame-list))
    (let ((bg (face-attribute 'default :background frame))
          (fg (face-attribute 'default :foreground frame))
          (border (face-attribute 'border :background frame))
          (cursor (face-attribute 'cursor :background frame)))
      (modify-frame-parameters
       frame
       `((background-color . ,bg)
         (foreground-color . ,fg)
         ,@(when (stringp border) `((border-color . ,border)))
         ,@(when (stringp cursor) `((cursor-color . ,cursor))))))))

(defun dotfiles/align-background-mode (mode)
  "Alinha `frame-background-mode' e o parâmetro de todos os frames com MODE.
`frame-background-mode' manda no `frame-set-background-mode'; se ficar em
`dark', temas claros casam os specs errados e caem em cores fallback."
  (setq frame-background-mode mode)
  (dolist (frame (frame-list))
    (set-frame-parameter frame 'background-mode mode)))

(defun dotfiles/apply-theme (theme)
  "Carrega THEME (desabilitando o anterior) e ajusta o background-mode.
Se o tema não estiver disponível, cai para tango-dark."
  (condition-case err
      (progn
        ;; load-theme não desabilita o tema atual: sem isso os temas se misturam
        (dolist (old (copy-sequence custom-enabled-themes))
          (disable-theme old))
        (load-theme theme t)
        (let ((mode (if (dotfiles/theme-light-p theme) 'light 'dark)))
          ;; `frame-background-mode' (fixado em `dark' pelo Customize) manda no
          ;; `frame-set-background-mode'. Sem alinhar a variável, temas claros
          ;; (eclipse, modus-operandi, tango) casam com os specs `dark' e caem
          ;; em cores fallback (Cyan1/LightSalmon). Alinhe antes do reload.
          (setq frame-background-mode mode)
          (unless (eq (frame-parameter nil 'background-mode) mode)
            (set-frame-parameter nil 'background-mode mode)
            ;; Recarrega para aplicar os specs de claro/escuro do tema
            (disable-theme theme)
            (load-theme theme t))
          ;; `disable-theme'/`load-theme' voltam `frame-background-mode' para
          ;; `dark'; se ficar assim, o `sync-frame-colors' abaixo (que chama
          ;; `frame-set-background-mode') reverte o frame para dark. Realinhe
          ;; a variável e todos os frames antes do sync; frames novos herdam.
          (dotfiles/align-background-mode mode))
        (dotfiles/sync-frame-colors)
        theme)
    (error
     ;; Limpa um tema parcialmente carregado antes de cair no fallback
     (dolist (old (copy-sequence custom-enabled-themes))
       (disable-theme old))
     (message "Tema %s indisponível (%s); usando tango-dark"
              theme (error-message-string err))
     (load-theme 'tango-dark t)
     ;; Alinhe o background-mode do fallback (tango-dark tem fundo #222)
     (dotfiles/align-background-mode
      (if (dotfiles/theme-light-p 'tango-dark) 'light 'dark))
     (dotfiles/sync-frame-colors)
     'tango-dark)))

;; Tema inicial: o que estiver salvo em `custom-enabled-themes' (Customize).
;; Sem tema salvo, nenhum é forçado (fica o padrão do Emacs).
(defun dotfiles/apply-saved-theme ()
  "Aplica o tema salvo em `custom-enabled-themes', se houver."
  (let ((theme (car custom-enabled-themes)))
    (when theme
      (dotfiles/apply-theme theme))))

(add-hook 'after-init-hook #'dotfiles/apply-saved-theme)

;; O desktop restaura frames com as cores de quando foi salvo; reaplica o tema
(defun dotfiles/reapply-theme-after-desktop ()
  "Reaplica o tema atual depois que o desktop restaura os frames."
  (let ((theme (car custom-enabled-themes)))
    (when theme
      (dotfiles/apply-theme theme))))

(add-hook 'desktop-after-read-hook #'dotfiles/reapply-theme-after-desktop)

;;; use-package declarations

(use-package which-key
  :ensure t
  :defer t
  :hook (after-init . which-key-mode)
  :config
  ;; Deixa os prefixos existentes mais legíveis, sem criar/alterar keybinds.
  (setq which-key-separator " → "
        which-key-prefix-prefix "+"
        which-key-max-description-length 40
        which-key-allow-imprecise-window-fit t
        which-key-sort-uppercase-first nil)
  (which-key-add-key-based-replacements
    "C-c j" "java"))

(use-package projectile
  :ensure t
  :defer 1
  :config
  (setq projectile-completion-system 'default)
  (projectile-mode +1))

(use-package company
  :ensure t
  :defer t
  :hook (after-init . global-company-mode)
  :config
  (setq company-idle-delay 0.2
        company-minimum-prefix-length 1))

(use-package flycheck
  :ensure t
  :defer t
  :hook (after-init . global-flycheck-mode)
  :config
  ;; Diagnóstico do Eglot via Flycheck; desliga o Flymake no buffer (sem duplicar)
  (global-flycheck-eglot-mode 1))

(use-package magit
  :ensure t
  :defer t)

;;; Completion no minibuffer (sem keybinds novos)
(use-package vertico
  :ensure t
  :hook (after-init . vertico-mode)
  :config
  (setq vertico-cycle t
        vertico-count 15
        vertico-resize t))

(use-package orderless
  :ensure t
  :config
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :ensure t
  :hook (after-init . marginalia-mode))

;;; Comandos de apoio (chame por M-x; nenhum keybind foi alterado)
(use-package helpful
  :ensure t
  :defer t)

(use-package expand-region
  :ensure t
  :defer t)

(use-package iedit
  :ensure t
  :defer t)

(use-package string-inflection
  :ensure t
  :defer t)

(use-package goto-chg
  :ensure t
  :defer t)

(use-package move-text
  :ensure t
  :defer t)

(use-package ace-window
  :ensure t
  :defer t
  :config
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)
        aw-scope 'frame))

;;; Polimento visual
(use-package flycheck-posframe
  :ensure t
  :defer t
  :hook (flycheck-mode . flycheck-posframe-mode)
  :config
  (setq flycheck-posframe-border-width 1))

(use-package company-box
  :ensure t
  :defer t
  :hook (company-mode . company-box-mode))

;;; Utilidades
(use-package sudo-edit
  :ensure t
  :defer t)

(use-package restart-emacs
  :ensure t
  :defer t)

(use-package go-mode
  :ensure t
  :mode "\\.go\\'")

(use-package eglot
  :ensure nil  ;; built-in no Emacs 30
  :defer t
  :init
  ;; Registre os hooks antes do eglot carregar (`eglot-ensure' é autoload).
  ;; Só liga nos modos cujo servidor está realmente instalado.
  (when (executable-find "pylsp")
    (dolist (h '(python-mode-hook python-ts-mode-hook))
      (add-hook h #'eglot-ensure)))
  (when (executable-find "gopls")
    (dolist (h '(go-mode-hook go-ts-mode-hook))
      (add-hook h #'eglot-ensure)))
  (when (seq-some #'executable-find
                  '("vscode-json-language-server" "vscode-json-languageserver"
                    "json-languageserver"))
    (dolist (h '(json-mode-hook json-ts-mode-hook))
      (add-hook h #'eglot-ensure)))
  (when (executable-find "jdtls")
    (dolist (h '(java-mode-hook java-ts-mode-hook))
      (add-hook h #'eglot-ensure)))
  :config
  ;; NÃO sobrescreva `eglot-server-programs': o eglot já traz ~52 entradas
  ;; (C/C++, JS/TS, HTML/CSS, YAML, Dockerfile, ...). Só prependamos o Rust
  ;; com initializationOptions enxutos; o resto fica no default.
  ;;
  ;; Por que enxuto: rust-analyzer com `cargo check' no save, build scripts,
  ;; proc macros e cache priming chegava a 4+ GiB de RSS num crate de 421
  ;; arquivos. `:noDefaultFeatures t' ainda tira a feature `big-math' da
  ;; análise (src/big_integer é todo `#![cfg(feature = "big-math")]').
  (when (executable-find "rust-analyzer")
    (dolist (m '(rust-mode rust-ts-mode))
      (add-to-list 'eglot-server-programs
                   `(,m . ("rust-analyzer"
                           :initializationOptions
                           (:check (:command "off")
                            :checkOnSave :json-false
                            :cargo (:buildScripts (:enable :json-false)
                                    :noDefaultFeatures t)
                            :procMacro (:enable :json-false)
                            :cachePriming (:enable :json-false)
                            :numThreads 2
                            :lruCapacity 32)))))))

;;; Terminal de verdade: vterm (emulador VT100, roda htop/vim/tmux)
;; Já vem instalado no sistema (emacs-vterm + vterm-module.so).
(use-package vterm
  :ensure nil
  :config
  (setq vterm-max-scrollback 50000)
  (defun dotfiles/vterm-here (&optional arg)
    "Abre um vterm no diretório do projeto.
Com prefixo (C-u), usa o diretório do buffer atual."
    (interactive "P")
    (let* ((dir (if arg
                    (file-name-directory (or buffer-file-name default-directory))
                  (dotfiles/project-dir)))
           (default-directory (file-name-as-directory dir))
           (name (format "vterm %s"
                         (abbreviate-file-name
                          (directory-file-name default-directory)))))
      (vterm name)))
  (global-set-key (kbd "C-c v") #'dotfiles/vterm-here)  ; vterm no projeto
  (global-set-key (kbd "C-c V") #'vterm))               ; vterm no dir atual

;; .rs abre em rust-ts-mode (built-in no Emacs 30)
(add-to-list 'auto-mode-alist '("\\.rs\\'" . rust-ts-mode))
;; Se algum pacote mapear .rs para rust-mode, remapeia para rust-ts-mode
(add-to-list 'major-mode-remap-alist '(rust-mode . rust-ts-mode))

;; Os modos `*-ts-mode' já ligam o font-lock do tree-sitter sozinhos; não
;; precisa de hook (o antigo `treesit-font-lock-mode' nem existe no Emacs 30).

;;; Variáveis também nos usos (java-mode / python-mode)
;;
;; O font-lock padrão só aplica `font-lock-variable-name-face' na declaração.
;; Esta regra aproxima: pinta identificadores minúsculos que parecem variáveis,
;; fora de strings/comentários, keywords, chamadas, atributos e decorators.

(defconst dotfiles/font-lock-nonvariable-words
  '("abstract" "assert" "boolean" "break" "byte" "case" "catch" "char"
    "class" "const" "continue" "default" "do" "double" "else" "enum"
    "extends" "false" "final" "finally" "float" "for" "goto" "if"
    "implements" "import" "instanceof" "int" "interface" "long" "native"
    "new" "null" "package" "private" "protected" "public" "return"
    "short" "static" "strictfp" "super" "switch" "synchronized" "this"
    "throw" "throws" "transient" "true" "try" "var" "void" "volatile"
    "while" "record" "sealed" "permits" "yield"
    ;; Python
    "and" "as" "async" "await" "def" "del" "elif" "except" "from"
    "global" "in" "is" "lambda" "nonlocal" "not" "or" "pass" "raise"
    "with" "match" "case")
  "Palavras que nunca devem receber a face de variável.")

(defun dotfiles/font-lock-variable-p (limit)
  "Matcher: aponta o próximo identificador que parece variável até LIMIT.
Precisa avançar o point e deixar o match data válido: o font-lock depende
disso. `syntax-ppss' move o point para o POS pedido, então as checagens
ficam dentro de `save-excursion'."
  (let ((case-fold-search nil)   ; `A' não é variável, `x' é
        found beg end)
    (while (and (not found)
                (re-search-forward "\\_<[a-z_][A-Za-z0-9_]*\\_>" limit t))
      (let ((b (match-beginning 0))
            (e (match-end 0))
            (word (match-string-no-properties 0)))
        (if (save-excursion
              (or (member word dotfiles/font-lock-nonvariable-words)
                  ;; string ou comentário
                  (let ((ppss (syntax-ppss b)))
                    (or (nth 3 ppss) (nth 4 ppss)))
                  ;; chamada/definição de função: seguido de "("
                  (progn (goto-char e)
                         (looking-at-p "[ \t]*("))
                  ;; acesso a atributo/campo: precedido de "." ou "@"
                  (progn (goto-char b)
                         (skip-chars-backward " \t")
                         (memq (char-before) '(?. ?@)))
                  ;; linhas de import/package/from
                  (progn (goto-char b)
                         (beginning-of-line)
                         (looking-at-p "[ \t]*\\(import\\|package\\|from\\)\\_>"))))
            (goto-char e)          ; ignora esta palavra e continua
          (setq found t beg b end e))))
    (when found
      (set-match-data (list beg end))
      (goto-char end))
    found))

(defun dotfiles/enable-variable-uses-font-lock ()
  "Pinta usos de variáveis com `font-lock-variable-name-face'.
Idempotente: não duplica a regra se `eval-buffer' rodar de novo."
  (unless (assq 'dotfiles/font-lock-variable-p font-lock-keywords)
    (font-lock-add-keywords
     nil
     '((dotfiles/font-lock-variable-p (0 'font-lock-variable-name-face)))
     nil)))

(add-hook 'java-mode-hook #'dotfiles/enable-variable-uses-font-lock)
(add-hook 'java-ts-mode-hook #'dotfiles/enable-variable-uses-font-lock)
(add-hook 'python-mode-hook #'dotfiles/enable-variable-uses-font-lock)
(add-hook 'python-ts-mode-hook #'dotfiles/enable-variable-uses-font-lock)

;;; Keybinds (native, no evil-mode)

;; jump: Alt+↑/↓ pergunta quantas linhas; SPC ou RET confirmam (vazio = 1)
(defun dotfiles/jump-lines (n)
  "Move N linhas: positivo desce, negativo sobe, mantendo a coluna."
  (interactive "nLinhas (negativo sobe): ")
  (cond ((> n 0) (next-line n))
        ((< n 0) (previous-line (- n)))))

(defvar dotfiles/lines-minibuffer-map
  (let ((map (make-sparse-keymap)))
    (set-keymap-parent map minibuffer-local-map)
    (define-key map (kbd "SPC") #'exit-minibuffer)
    map)
  "Keymap do prompt de linhas: SPC confirma como RET.")

(defun dotfiles/read-lines (prompt)
  "Lê um número de linhas. SPC ou RET confirmam; vazio = 1."
  (let ((s (string-trim
            (read-from-minibuffer prompt nil dotfiles/lines-minibuffer-map))))
    (if (string-empty-p s) 1 (string-to-number s))))

(defun dotfiles/jump-lines-up ()
  "Pergunta quantas linhas e sobe."
  (interactive)
  (dotfiles/jump-lines
   (- (abs (dotfiles/read-lines "Subir quantas linhas (SPC confirma): ")))))

(defun dotfiles/jump-lines-down ()
  "Pergunta quantas linhas e desce."
  (interactive)
  (dotfiles/jump-lines
   (abs (dotfiles/read-lines "Descer quantas linhas (SPC confirma): "))))

(global-set-key (kbd "M-<up>") #'dotfiles/jump-lines-up)
(global-set-key (kbd "M-<down>") #'dotfiles/jump-lines-down)
(global-set-key (kbd "C-c c") #'compile)
(global-set-key (kbd "C-c k") #'kill-compilation)
(global-set-key (kbd "C-c n") #'next-error)
(global-set-key (kbd "C-c p") #'previous-error)  ; M-g p faz o mesmo
(global-set-key (kbd "C-c f") #'projectile-find-file)
(global-set-key (kbd "C-c s") (if (executable-find "rg") #'projectile-regexp #'grep-find))

;; Navegação por caractere (pedido do usuário)
(global-set-key (kbd "C-SPC") #'forward-char)            ; 1 letra pra frente
(global-set-key (kbd "C-M-<left>") #'backward-char)      ; 1 letra pra trás
;; C-SPC costumava ser set-mark-command; movido para C-c m
(global-set-key (kbd "C-c m") #'set-mark-command)

;; Navegação por palavra "inteligente": Ctrl+seta aterrissa primeiro
;; na borda mais próxima no sentido do movimento (fim da palavra atual),
;; e na próxima chamada na borda seguinte (início da próxima palavra).
(defun dotfiles/forward-word-smart ()
  "Avança por palavra, alternando fim-da-atual / início-da-próxima."
  (interactive "^")
  (if (and (< (point) (point-max))
           (eq (char-syntax (char-after)) ?w))
      (forward-word 1)
    (skip-syntax-forward "^w")))

(defun dotfiles/backward-word-smart ()
  "Recua por palavra, alternando início-da-atual / fim-da-anterior."
  (interactive "^")
  (if (and (> (point) (point-min))
           (eq (char-syntax (char-before)) ?w))
      (backward-word 1)
    (progn (backward-word 1) (forward-word 1))))

(global-set-key (kbd "C-<right>") #'dotfiles/forward-word-smart)
(global-set-key (kbd "C-<left>") #'dotfiles/backward-word-smart)

;;; Ações por linguagem (test / run / format / alternar teste Java)
(global-set-key (kbd "C-c C-t") #'dotfiles/test)
(global-set-key (kbd "C-c C-e") #'dotfiles/run)
(global-set-key (kbd "C-c C-f") #'dotfiles/format)
(global-set-key (kbd "C-c j s") #'dotfiles/java-switch-testcase)

;;; Comandos QoL (sem keybinds; chame por M-x)
;;
;; Nenhum global-set-key aqui de propósito: são comandos para experimentar
;; antes de decidir um atalho, sem mexer nos keybinds existentes.

(defvar dotfiles--maximized-window-config nil
  "Layout salvo antes de maximizar a janela atual.")

(defun dotfiles/rename-file-and-buffer ()
  "Renomeia o arquivo visitado e o buffer atual."
  (interactive)
  (let ((old (buffer-file-name)))
    (unless (and old (file-exists-p old))
      (user-error "Buffer não visita um arquivo existente"))
    (let* ((new (expand-file-name
                 (read-file-name "Novo nome: " (file-name-directory old) old))))
      (cond
       ((equal new old)
        (message "Nome mantido: %s" old))
       ((file-exists-p new)
        (user-error "Arquivo já existe: %s" new))
       (t
        (when (buffer-modified-p) (save-buffer))
        (rename-file old new)
        (set-visited-file-name new t)
        (set-buffer-modified-p nil)
        (message "Renomeado: %s → %s"
                 (file-name-nondirectory old)
                 (file-name-nondirectory new)))))))

(defun dotfiles/delete-file-and-buffer ()
  "Apaga o arquivo do buffer (mandando para a lixeira) e mata o buffer."
  (interactive)
  (let ((file (buffer-file-name)))
    (unless file (user-error "Buffer não visita um arquivo"))
    (when (yes-or-no-p (format "Mover %s para a lixeira? " file))
      (delete-file file t)
      (kill-buffer (current-buffer))
      (message "Arquivo movido para a lixeira: %s" file))))

(defun dotfiles/copy-file-name ()
  "Copia o caminho do arquivo atual para o kill ring."
  (interactive)
  (let ((file (or buffer-file-name default-directory)))
    (kill-new file)
    (message "%s" file)))

(defun dotfiles/alternate-buffer ()
  "Troca para o buffer anterior nesta janela."
  (interactive)
  (switch-to-buffer (other-buffer (current-buffer) t)))

(defun dotfiles/toggle-maximize-buffer ()
  "Maximiza a janela atual; repetir restaura o layout anterior."
  (interactive)
  (if (= (length (window-list)) 1)
      (if (window-configuration-p dotfiles--maximized-window-config)
          (progn
            (set-window-configuration dotfiles--maximized-window-config)
            (setq dotfiles--maximized-window-config nil))
        (message "Não há layout salvo para restaurar"))
    (setq dotfiles--maximized-window-config (current-window-configuration))
    (delete-other-windows)))

(defun dotfiles/duplicate-line-or-region ()
  "Duplica a linha atual ou a região selecionada."
  (interactive)
  (if (use-region-p)
      (let ((text (buffer-substring-no-properties (region-beginning) (region-end))))
        (goto-char (region-end))
        (insert text))
    (let ((line (buffer-substring-no-properties
                 (line-beginning-position) (line-end-position))))
      (end-of-line)
      (newline)
      (insert line))))

(defun dotfiles/smart-open-line ()
  "Abre uma nova linha abaixo e indenta."
  (interactive)
  (end-of-line)
  (newline-and-indent))

(defun dotfiles/join-lines ()
  "Junta a linha atual com a próxima, mantendo um espaço."
  (interactive)
  (end-of-line)
  (unless (eobp)
    (delete-char 1)
    (just-one-space)))

(defun dotfiles/switch-to-scratch-buffer ()
  "Vai para o buffer *scratch*."
  (interactive)
  (switch-to-buffer "*scratch*"))

(defun dotfiles/switch-to-messages-buffer ()
  "Vai para o buffer *Messages*."
  (interactive)
  (switch-to-buffer "*Messages*"))

;;; Project helpers -----------------------------------------------------------

(defun dotfiles/find-upward (names)
  "Return the closest ancestor directory containing one of NAMES, or nil."
  (let ((dir (file-name-directory (or buffer-file-name default-directory)))
        found)
    (while (and dir (not found))
      (when (seq-some (lambda (n) (file-exists-p (expand-file-name n dir))) names)
        (setq found dir))
      (let ((parent (file-name-directory (directory-file-name dir))))
        (setq dir (unless (equal parent dir) parent))))
    found))

(defun dotfiles/rust-project-root ()
  "Raiz do projeto Cargo (com barra final), ou nil."
  (dotfiles/find-upward '("Cargo.toml")))

(defun dotfiles/rust-eglot-ensure ()
  "Liga o Eglot em Rust apenas dentro de um projeto Cargo.
Sem `Cargo.toml' o rust-analyzer não carrega workspace e só produz erro;
nesses buffers o arquivo solto continua compilando/rodando via rustc."
  (when (and (executable-find "rust-analyzer")
             (dotfiles/rust-project-root))
    (eglot-ensure)))

(add-hook 'rust-mode-hook #'dotfiles/rust-eglot-ensure)
(add-hook 'rust-ts-mode-hook #'dotfiles/rust-eglot-ensure)

(defun dotfiles/project-dir ()
  "Best-effort project root for the current buffer (with trailing slash)."
  (or (dotfiles/find-upward '(".git" ".hg" "Makefile" "pom.xml"
                              "build.gradle" "build.gradle.kts"
                              "settings.gradle" "settings.gradle.kts"
                              "go.mod" "pyproject.toml" "setup.py"
                              "requirements.txt" "tox.ini" "pytest.ini"
                              "Cargo.toml"))
      (file-name-directory (or buffer-file-name default-directory))))

(defun dotfiles/run-compile (cmd &optional dir)
  "Run CMD as a compilation, from DIR (default: project root)."
  (let ((default-directory (file-name-as-directory (or dir (dotfiles/project-dir)))))
    (compile cmd)))

(defun dotfiles/project-relative-file ()
  "Caminho do arquivo atual relativo à raiz do projeto (ou absoluto)."
  (let* ((file (or buffer-file-name (user-error "Buffer sem arquivo")))
         (root (dotfiles/project-dir)))
    (if (and root (string-prefix-p root file))
        (file-relative-name file root)
      file)))

;;; Java project helpers (inspirados no meghanada-emacs) -----------------------

(defun dotfiles/java-build-tool ()
  "Return (ROOT . TOOL) for the enclosing Maven/Gradle project, or nil.
TOOL is the command to invoke from ROOT, e.g. \"./mvnw\" or \"mvn\"."
  (let ((root (dotfiles/find-upward '("pom.xml" "build.gradle" "build.gradle.kts"
                                      "settings.gradle" "settings.gradle.kts"))))
    (when root
      (cond
       ((file-exists-p (expand-file-name "mvnw" root)) (cons root "./mvnw"))
       ((file-exists-p (expand-file-name "pom.xml" root))
        (cons root (or (executable-find "mvn") "mvn")))
       ((file-exists-p (expand-file-name "gradlew" root)) (cons root "./gradlew"))
       ((or (file-exists-p (expand-file-name "build.gradle" root))
            (file-exists-p (expand-file-name "build.gradle.kts" root)))
        (cons root (or (executable-find "gradle") "gradle")))))))

(defun dotfiles/java-compile-command ()
  "Compile command for the current Java buffer (project build or javac)."
  (let ((bt (dotfiles/java-build-tool)))
    (cond
     ((null bt)
      (if buffer-file-name
          (format "javac %s"
                  (shell-quote-argument (file-name-nondirectory buffer-file-name)))
        "javac"))
     ((string-match-p "mvn" (cdr bt)) (format "%s -q -DskipTests compile" (cdr bt)))
     (t (format "%s -q compileJava" (cdr bt))))))

(defun dotfiles/java-test-class-name ()
  "Classe (FQN) a passar ao runner de teste para o buffer atual.
Num arquivo de src/main, usa a FooTest irmã quando ela existe."
  (let* ((file (or buffer-file-name ""))
         (bt (dotfiles/java-build-tool))
         (root (car-safe bt))
         (rel (and root (file-relative-name file root))))
    (cond
     ;; já estamos num teste
     ((and rel (string-match "\\`src/test/java/\\(.+\\)\\.java\\'" rel))
      (replace-regexp-in-string "/" "." (match-string 1 rel)))
     ;; arquivo de produção: usa a FooTest irmã, se existir
     ((and rel (string-match "\\`src/main/java/\\(.+\\)\\.java\\'" rel))
      (let* ((pkg-path (match-string 1 rel))
             (test-rel (concat "src/test/java/" pkg-path "Test.java")))
        (if (file-exists-p (expand-file-name test-rel root))
            (replace-regexp-in-string "/" "." (concat pkg-path "Test"))
          (file-name-base file))))
     (t (file-name-base file)))))

(defun dotfiles/java-test-command ()
  "Test command for the current Java class, or nil without a build project."
  (let ((bt (dotfiles/java-build-tool)))
    (when bt
      (let ((cls (dotfiles/java-test-class-name)))
        (if (string-match-p "mvn" (cdr bt))
            (format "%s -q test -Dtest=%s" (cdr bt) cls)
          (format "%s -q test --tests %s" (cdr bt) cls))))))

(defun dotfiles/java-class-name ()
  "Fully qualified class name of the current buffer (package + file base)."
  (save-excursion
    (goto-char (point-min))
    (let ((pkg (when (re-search-forward "^\\s-*package\\s-+\\([^;]+\\);" nil t)
                 (string-trim (match-string 1)))))
      (concat (if pkg (concat pkg ".") "")
              (file-name-base (or buffer-file-name ""))))))

(defun dotfiles/java-run-main ()
  "Compile and run the current class' main method."
  (interactive)
  (let* ((bt (dotfiles/java-build-tool))
         (cls (dotfiles/java-class-name)))
    (cond
     ((null bt) (user-error "Sem projeto Maven/Gradle nesta árvore"))
     ((string-match-p "mvn" (cdr bt))
      (dotfiles/run-compile
       (format "%s -q -DskipTests compile exec:java -Dexec.mainClass=%s" (cdr bt) cls)
       (car bt)))
     (t
      (dotfiles/run-compile (format "%s -q run" (cdr bt)) (car bt))))))

(defun dotfiles/java-switch-testcase ()
  "Alterna entre src/main/java e src/test/java para o arquivo atual.
Mapeia Foo.java para FooTest.java (e volta removendo o sufixo de teste)."
  (interactive)
  (let* ((file (or buffer-file-name (user-error "Buffer sem arquivo")))
         (from-main (string-match-p "/src/main/java/" file))
         (target-dir nil)
         (rel nil))
    (cond
     ((string-match "\\`\\(.*\\)/src/main/java/\\(.*\\)\\'" file)
      (setq target-dir (concat (match-string 1 file) "/src/test/java/")
            rel (match-string 2 file)))
     ((string-match "\\`\\(.*\\)/src/test/java/\\(.*\\)\\'" file)
      (setq target-dir (concat (match-string 1 file) "/src/main/java/")
            rel (match-string 2 file)))
     (t (user-error "Arquivo fora de src/main/java ou src/test/java")))
    (let* ((dir (or (file-name-directory rel) ""))
           (base (file-name-base rel))
           (plain (if (string-match "\\`\\(.+\\)\\(Tests?\\|IT\\|ITCase\\|TestCase\\)\\'" base)
                      (match-string 1 base)
                    base))
           (names (if from-main
                      (list (concat plain "Test") plain)
                    (list plain (concat plain "Test"))))
           (candidates (mapcar (lambda (n)
                                 (expand-file-name (concat dir n ".java") target-dir))
                               names))
           (hit (seq-find #'file-exists-p candidates)))
      (if hit
          (find-file hit)
        (user-error "Par source/test não encontrado (%s)"
                    (mapconcat #'file-name-nondirectory candidates " ou "))))))

;;; Per-language setup --------------------------------------------------------

(defun dotfiles/set-compile-command (cmd)
  "Define compile-command substituindo %f pelo nome do arquivo atual."
  (let ((file (if (buffer-file-name)
                  (file-name-nondirectory (buffer-file-name))
                "arquivo.desconhecido")))
    (setq-local compile-command (replace-regexp-in-string "%f" file cmd))))

(defun dotfiles/python-venv-root ()
  "Return the nearest .venv/venv/env directory for the current buffer, or nil."
  (let ((dir (dotfiles/find-upward '(".venv" "venv" "env"))))
    (when dir
      (seq-find #'file-directory-p
                (mapcar (lambda (n) (expand-file-name n dir))
                        '(".venv" "venv" "env"))))))

(defun dotfiles/python-setup ()
  "Python: usa o virtualenv do projeto e define o compile-command.
Tudo numa função só para garantir a ordem (venv antes do comando)."
  (let ((venv (dotfiles/python-venv-root)))
    (when venv
      (setq-local python-shell-virtualenv-root venv)
      (setq-local python-shell-interpreter (expand-file-name "bin/python" venv))))
  (setq-local compile-command
              (if buffer-file-name
                  (format "%s -m py_compile %s"
                          (or python-shell-interpreter "python3")
                          (shell-quote-argument (file-name-nondirectory buffer-file-name)))
                (format "%s -m py_compile" (or python-shell-interpreter "python3")))))

(add-hook 'python-mode-hook #'dotfiles/python-setup)
(add-hook 'python-ts-mode-hook #'dotfiles/python-setup)

(defun dotfiles/go-setup ()
  "Go: build do pacote/projeto."
  (setq-local compile-command
              (format "cd %s && go build ./..."
                      (shell-quote-argument
                       (directory-file-name (dotfiles/project-dir))))))

(add-hook 'go-mode-hook #'dotfiles/go-setup)

(defun dotfiles/rust-standalone-bin ()
  "Caminho do binário temporário para o .rs atual fora de projeto Cargo."
  (let ((file (or buffer-file-name
                  (user-error "Buffer sem arquivo Rust"))))
    (expand-file-name
     (format "dotfiles-rust-%s-%x"
             (file-name-base file)
             (abs (sxhash file)))
     temporary-file-directory)))

(defun dotfiles/rust-standalone-command (&optional test)
  "Comando rustc para o arquivo Rust atual. TEST non-nil usa `--test'."
  (let ((file (or buffer-file-name
                  (user-error "Buffer sem arquivo Rust")))
        (bin (dotfiles/rust-standalone-bin)))
    (format "%s%s %s -o %s"
            (or (executable-find "rustc") "rustc")
            (if test " --test" "")
            (shell-quote-argument file)
            (shell-quote-argument bin))))

(defun dotfiles/rust-setup ()
  "Rust: cargo build no projeto; rustc para um arquivo .rs solto."
  (let ((root (dotfiles/rust-project-root)))
    (setq-local compile-command
                (cond
                 (root
                  (format "cd %s && cargo build"
                          (shell-quote-argument
                           (directory-file-name root))))
                 (buffer-file-name
                  (dotfiles/rust-standalone-command))
                 (t "echo 'Rust: abra um arquivo .rs ou um projeto Cargo'")))))

(add-hook 'rust-ts-mode-hook #'dotfiles/rust-setup)
(add-hook 'rust-mode-hook #'dotfiles/rust-setup)

(defun dotfiles/java-setup ()
  "Java: compile command ciente de Maven/Gradle, senão javac."
  (let ((bt (dotfiles/java-build-tool)))
    (setq-local compile-command
                (if bt
                    (format "cd %s && %s"
                            (shell-quote-argument (directory-file-name (car bt)))
                            (dotfiles/java-compile-command))
                  (dotfiles/java-compile-command)))))

(add-hook 'java-mode-hook #'dotfiles/java-setup)
(add-hook 'java-ts-mode-hook #'dotfiles/java-setup)

(defun dotfiles/json-setup ()
  "JSON: valida o buffer com `json.tool'."
  (dotfiles/set-compile-command "python3 -m json.tool %f"))

(add-hook 'json-mode-hook #'dotfiles/json-setup)
(add-hook 'json-ts-mode-hook #'dotfiles/json-setup)

;;; Test / run / format dispatchers -------------------------------------------

(defun dotfiles/test ()
  "Run tests for the current buffer's language."
  (interactive)
  (pcase major-mode
    ((or 'python-mode 'python-ts-mode)
     (dotfiles/run-compile (format "%s -m pytest -q"
                                   (or python-shell-interpreter "python3"))))
    ((or 'java-mode 'java-ts-mode)
     (let* ((bt (dotfiles/java-build-tool))
            (cmd (dotfiles/java-test-command)))
       (if (and bt cmd)
           (dotfiles/run-compile cmd (car bt))
         (user-error "Sem projeto Maven/Gradle"))))
    ('go-mode (dotfiles/run-compile "go test ./..."))
    ((or 'rust-mode 'rust-ts-mode)
     (let ((root (dotfiles/rust-project-root)))
       (cond
        (root (dotfiles/run-compile "cargo test" root))
        (buffer-file-name
         (dotfiles/run-compile
          (format "%s && %s"
                  (dotfiles/rust-standalone-command t)
                  (shell-quote-argument (dotfiles/rust-standalone-bin)))))
        (t (user-error "Abra um arquivo .rs ou um projeto Cargo")))))
    (_ (user-error "Sem runner de teste para %s" major-mode))))

(defun dotfiles/run ()
  "Run the current buffer's program."
  (interactive)
  (pcase major-mode
    ((or 'python-mode 'python-ts-mode)
     (dotfiles/run-compile
      (format "%s %s" (or python-shell-interpreter "python3")
              (shell-quote-argument (dotfiles/project-relative-file)))))
    ('go-mode
     (dotfiles/run-compile
      (format "go run %s" (shell-quote-argument (dotfiles/project-relative-file)))))
    ((or 'rust-mode 'rust-ts-mode)
     (let ((root (dotfiles/rust-project-root)))
       (cond
        (root (dotfiles/run-compile "cargo run" root))
        (buffer-file-name
         (dotfiles/run-compile
          (format "%s && %s"
                  (dotfiles/rust-standalone-command)
                  (shell-quote-argument (dotfiles/rust-standalone-bin)))))
        (t (user-error "Abra um arquivo .rs ou um projeto Cargo")))))
    ((or 'java-mode 'java-ts-mode) (dotfiles/java-run-main))
    (_ (user-error "Sem runner para %s" major-mode))))

(defun dotfiles/format ()
  "Format the current buffer with the language's formatter."
  (interactive)
  (pcase major-mode
    ((or 'python-mode 'python-ts-mode)
     (if (executable-find "black")
         (dotfiles/run-compile
          (format "black %s" (shell-quote-argument (dotfiles/project-relative-file))))
       (user-error "black não instalado")))
    ((or 'java-mode 'java-ts-mode)
     (if (eglot-managed-p)
         (eglot-format-buffer)
       (user-error "jdtls não conectado; rode M-x eglot")))
    ('go-mode (gofmt))
    ((or 'rust-mode 'rust-ts-mode)
     (cond
      ((dotfiles/find-upward '("Cargo.toml"))
       (dotfiles/run-compile "cargo fmt"))
      ((executable-find "rustfmt")
       (dotfiles/run-compile
        (format "rustfmt %s"
                (shell-quote-argument (dotfiles/project-relative-file)))))
      (t (user-error "rustfmt não instalado"))))
    (_ (indent-region (point-min) (point-max)))))

;;; Regexps de erro para build Maven/javac (adaptado do meghanada-emacs) ------

(require 'compile)  ; garante `compilation-error-regexp-alist' no boot

(defun dotfiles/add-java-error-regexps ()
  "Make next-error understand javac/Maven/Gradle output."
  (dolist (re '(("^\\s-*\\[[^]]*\\]\\s-*\\(.+\\):\\([0-9]+\\):" 1 2)
                ("^\\(\\[ERROR\\] \\)?\\(/[^:]+\\.java\\):\\[\\([0-9]+\\),\\([0-9]+\\)\\]" 2 3 4)
                ("^\\([^:\n]+\\.java\\):\\([0-9]+\\): error:" 1 2)))
    (add-to-list 'compilation-error-regexp-alist re)))

(dotfiles/add-java-error-regexps)

;;; Compile behavior: scroll to first error; keep the output buffer open
(setq compilation-scroll-output 'first-error)
;; Não fecha mais o *compilation* no sucesso: a saída fica visível.
;; O next-error continua funcionando em C-c n / C-c p.

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(column-number-mode t)
 '(cua-mode t)
 '(custom-enabled-themes '(doom-gruvbox))
 '(custom-safe-themes
   '("a6d4a39dc46221c753717faef043efb169d768dc5fccb750b6d142e14a4f9361"
     "9aa753a939d3e81b95f06680656d0d57b22296cbe67a0e938a008b20d2811abb"
     "9b55271bec4b2bae7eca6c96eac974b19f2f6d8cccc8fd34b30ab67220bb19d5"
     "4c92d278dc295b63daf817d668523d442058d6c90728958dc92b6bc976fffd96"
     "7741156073a669a5f9eeed92c6b748d24114686bf57a2c3c4f5ce40563573cb8"
     "7ea17322d7bc77dc01c9396e0a30062c2bf4056b26768ac66397aaaa913844c4"
     "53d41511669f53b455bf2a9f302c2fd14063b6d3a1df399a5d14891b415b6e7d"
     "ba4f725d8e906551cfab8c5f67e71339f60fac11a8815f51051ddb8409ea6e5c"
     "bb0f3ae2f6f6f6dbbbe03df66d74ca0aecefa6723ac1686f421dd1ffe26b71c3"
     "d2ab3d4f005a9ad4fb789a8f65606c72f30ce9d281a9e42da55f7f4b9ef5bfc6"
     "c20728f5c0cb50972b50c929b004a7496d3f2e2ded387bf870f89da25793bb44"
     "daa27dcbe26a280a9425ee90dc7458d85bd540482b93e9fa94d4f43327128077"
     "01f347a923dd21661412d4c5a7c7655bf17fb311b57ddbdbd6fce87bd7e58de6"
     "9af2b1c0728d278281d87dc91ead7f5d9f2287b1ed66ec8941e97ab7a6ab73c0"
     "b3b26dbbd5d713b1202924785a588d3e2eba94f31e56f7063b3dd7036c24685b"
     "24fba8d15d029ca2ed94dc4722459e9b64d679d7ae14b77b61412e2c85b3b641"
     "915ad655a1dd15966d7edde92238997bae06d75aebf88c64d9a1df3257133078"
     "42afa89341823a53ce7804bfe2489a8c2fb18114ac78a45fd9ade79968da1210"
     "a802ecd5b628880cb955da9306ba62bfc17bfea2515afe77b813670e3c23313e"
     "09276f492e8e604d9a0821ef82f27ce58b831f90f49f986b4d93a006c12dbcdb"
     "25e3f1fc8e66c25cb5340487825035c4a1cea2f990df5d081b005fb6798c3893"
     "50ea0aed00bc9d25af0925cba7088b54d93415aec6174ec4cdb162b7a101c965"
     "1ff0e19c6491e945df67d861bf1f132fac3d7261df22e792fbaf8fe2999a6a38"
     "9fb69436c074b82a62b78b8d733e6274d0bd16d156f7b094e2afe4345c040c49"
     "6fc9e40b4375d9d8d0d9521505849ab4d04220ed470db0b78b700230da0a86c1"
     "04aa1c3ccaee1cc2b93b246c6fbcd597f7e6832a97aaeac7e5891e6863236f9f"
     "6bdc4e5f585bb4a500ea38f563ecf126570b9ab3be0598bdf607034bb07a8875"
     "b11edd2e0f97a0a7d5e66a9b82091b44431401ac394478beb44389cf54e6db28"
     "76ddb2e196c6ba8f380c23d169cf2c8f561fd2013ad54b987c516d3cabc00216"
     "c4df9006b9eb32599d758800a32f3487c2cdf13826084511783b47d419024af2"
     "7524429b9671ca0ad0e281dc865717f44f358e417c7b587b57772430fcbe552f"
     "fc5c5ec472d1a97e99bf294efdae866827ff78692530038e4df7b6dfe633263d"
     "bb8587d7e8ba2a39fcd293498140598188c7bd0c8be0360cca36f08c2b7bf5d9"
     "4f1e4cadfd4f998cc23338246bae383a0d3a99a5edea9bcf26922ef054671299"
     "28b9703810da2df6fb8667b681cea47d6fbfa5df6a7f23d5dee41d25acca38ba"
     "02ebb26b9dfabbd0f91fdeb6855e6d7d9dce54ec55e3079c777b25cc758ce082"
     "b9eef919477e11f807eaa93384d1eac4f5021064b2420710d1aeb57dba6dad2c"
     "a2b37a4d57bb6379e9fc2a71e0263b801b7d9450a1c997561032d4da1033f964"
     "d2c28ffc712121daf6cb2a33139c9fbcfb5922b010183c78afd2309e379a88a4"
     "0c7daa2b5691e09816d492de47730db494f25ebadad4b7344f8ab2977f09fc6d"
     "370c9b37137492b76437c0deabdaee52a186f265d4e42d3932d130b4519faeb2"
     "61110b648abe4179d6af3b520069a508fcff15b8a3f2f549b1c780881c877af7"
     "5e243968991901db2e2a78ccd4a5d7e05123fed0bd00a765440671b62e9f6b86"
     "21bd621d2f9ecf35bd796d6fbe7cf7e8ccb11f14f0e26108a84c00126dd09349"
     "83550d0386203f010fa42ad1af064a766cfec06fc2f42eb4f2d89ab646f3ac01"
     "01257c4a99d9881deda410483fc8e78a155346a926465275dbc4505d6bb49b88"
     "19adb5f1e2a377ac263d3092c05b252831f28f04b5b58e26db9fe350dc120ccc"
     "875beba6af5ad0acef9e71de681f75ed0efc94c785718c9b34979bf5e3cf6425"
     "732fc78f093fa459d714ee880278ab5ab4525dc5031858f2a12059d56a3bfa93"
     "47a726365c03bdeff4da7f3e366bde76a94d621473e3749dde9e8858b48cec73"
     "d9a5bf780496ecf14f3bc201ba38f07de5d102468cb126143cdaa643bdb8eee0"
     "833ddce3314a4e28411edf3c6efde468f6f2616fc31e17a62587d6a9255f4633"
     "4699fc4ecd6864097e1d0f7419405a00f978d82c8f97e6891d786d9ef9857262"
     "8cb916406dfe65fef4ba0ebcdac2fbb50b2fe5595069cf21731feede812351cf"
     "df99e47098b49eacb58946aa922a658b2188fad8476a0c52ce63d16c4716b2d6"
     "615d8f3208b19161ada77e155beaca0678a35abb182ceae87e26660ecbca04d5"
     "9e9209fd17023af648e3aaf682255c29beddf5ceb04c3ce7cc883323c2b54901"
     "f1b2549041b43508efd747bed016a804b1b2684f28cc28a2a74931b161739b7b"
     "6bd2c94349db6bc767489f424acdee7cb32c3cdc3ed1c0690934dff670a74e57"
     "71ff2f817f051ea43c04d2d0f209c2445d06355243fe94d7e00007539fbc471b"
     "acf180cd966000b43e3d0c022fb8b40b041936b8e331bfaa70fb956a9eb3265a"
     "d540b201e1dee6f004a4cfef8ada576159a08e5d1b67723a99d2cf069892ea2a"
     "65d07771a02842150802f2bc32393b49d27e74520c9aca0d2897f69712ec4a49"
     "8c3ed94e7048ba43c1f2c455b2f1b4adc0b58c0232c82db29ae80e54aec00cbe"
     "2b0fcc7cc9be4c09ec5c75405260a85e41691abb1ee28d29fcd5521e4fca575b"
     "00445e6f15d31e9afaa23ed0d765850e9cd5e929be5e8e63b114a3346236c44c"
     "b3845e520b1033e181d4889b04821b1b9c95456d0e6dc55cf85035f8408ce65c"
     "1458e0ffb39284e1d13897dba53d882652c5b3985e4917118c4cb55f87c1777a"
     "65171a17106449abc475cf50b08a28e2129a066588b6bfd8d34e13fb20e1b039"
     "67256d7183dc290d2e7b5ab13137774f8d4547a0040986a3a13edb6a208538fa"
     "33f4265457bbb7fb5221af9b390c16b4376c163b9308591d5dedf57fc1f036ff"
     "6bc4a388cb67334b623bbe4d4884b0604faff778e525628fb59184d0477064d0"
     "d4b2d80ad2a37ba2feec0b445a5b90bf379c6d09c1d48c404c16eb2b88fc9d29"
     "f7f98d620ddcbd718f95b7400f7dd0e505150718913cfa95fffb37cbffaab063"
     "62b3f11cf9bcf2f56be51c3ec91e6feb1e7e380967ea4df9434aab589ca41396"
     "7fea145741b3ca719ae45e6533ad1f49b2a43bf199d9afaee5b6135fd9e6f9b8"
     "46433a4be67ff0f415175d0876ef9435d190f3aa57bb00670febd70ba0ba52e1"
     "b1d29d79c6cbcb9106b92100318053ad6108aa63aceb0802b2e2c0a43c9e9746"
     "6255665fce5c7453f55c7cc5e525eb6620ef468f3464d84b1f2d14933a7f23f4"
     "2e084421f37467e232f702d3a5ed13133125cdda038d90c7d630aadb22998cfc"
     "b0a091d11d140cc44c127d761ef9f8cc798f8a96c9030e3b1deae029c634011a"
     "d8f6e4b4a3aed9fba6c80410b386624b0546e871e98c53899b2b15160d8e1877"
     "5a4cdc4365122d1a17a7ad93b6e3370ffe95db87ed17a38a94713f6ffe0d8ceb"
     "8dbbcb2b7ea7e7466ef575b60a92078359ac260c91fe908685b3983ab8e20e3f"
     "3a8520a563ef5719ef22438ceb5f2ba6c43cf6f7103aaf3686a3c3183365ca6f"
     "b2b5e96a5cdda0a5dce3420e0eac37276231a6a5e79816d20040f38075d81fe3"
     "ba7682deadc8cefeeb07a1198ba4b777c9fd1cdab7c7798892a5aab598336baa"
     "606d9e3d98ef969d4e9eba9628ee1ce25934ecfe72cd0a995d31c907cb69dafd"
     "5de3e12da5f2cc8fbf99923964ad4367720e7fcb97e146e067f4db8799a86f5f"
     "69aafaf59656887750bfeeb890d81173d41cca498b362928f5d240be591a0add"
     "ded0cd1b37a2633465fd30dca9b7aa9b5e57dca6d3337bf80d54c9ebd241e755"
     "ca42424bb1ce63edd27fe89d0958bc78a9e8f6032db1c15b45fbb88cfe823ddd"
     "f5823ed842375c0874f876b352f624ef46f00f7ecdcb43d433f248307b3f6b86"
     "866c42bcd430df48c64e86694fa62737fc0eb2bfbbe6f68d7d95dd9f05d63bb3"
     "f7a004e3a1f920d79a02988fd20a9af9f5cedb1491918e1ef247bf7481cbe93b"
     "3afa642b2bfcd45a84b2725a87a88f0063b9787162b067bb8e614e7301be69e1"
     "b094d1a522d3ffa94b09811ae6af217bb01579a1f58d13b4f517306d94e6ea4e"
     "f2f07719428af0572740e5f962677173777b439349ec6abc0db2db8d4ce3de41"
     "2fa3b3b5653887a78045bfff7e641cdb4031faad40dde59b4955c12daf01f383"
     "8840f1e732cfd28309a3f35ccdcc9948df3c5e434c3dc8cda8a39ed7c43cfe83"
     "53b9dd9615039a563a211a7b2437a0af67a0a4bca7323ae6d18ec87606bb8be0"
     "ee72e5586c5a8cc6a83159a1c4282d7e7179b205f4b6c49e114470924f3501fd"
     "6bdac64e63054091f250439eede14920055c25391c139b8e3cf71cac9ead7d71"
     "7dafc13a94124433b68285e3a8860744a02042a40b0105fe4f4af8768676de91"
     "8ca212d6ef076ad444f44bf6e57a9841930cbeb0c3f7d7525a21e20a57a3d7f6"
     "ea16e323f9dddd6c2b265f47be49236b45c446d78bb252e3efc242f011e6c50b"
     "e8bd9bbf6506afca133125b0be48b1f033b1c8647c628652ab7a2fe065c10ef0"
     "e4a702e262c3e3501dfe25091621fe12cd63c7845221687e36a79e17cf3a67e0"
     "b99ff6bfa13f0273ff8d0d0fd17cc44fab71dfdc293c7a8528280e690f084ef0"
     "7c3d62a64bafb2cc95cd2de70f7e4446de85e40098ad314ba2291fc07501b70c"
     "1f292969fc19ba45fbc6542ed54e58ab5ad3dbe41b70d8cb2d1f85c22d07e518"
     "bc877ca134b38b7445bbab8526b97bfb7538ba082dd18cf5911f4fe634d21c63"
     "7771c8496c10162220af0ca7b7e61459cb42d18c35ce272a63461c0fc1336015"
     "5c8a1b64431e03387348270f50470f64e28dfae0084d33108c33a81c1e126ad6"
     "4594d6b9753691142f02e67b8eb0fda7d12f6cc9f1299a49b819312d6addad1d"
     "2d2bdc418a7811a9652729894b3b74679bd8652959e09f1e046081d722d1987e"
     "0d2c5679b6d087686dcfd4d7e57ed8e8aedcccc7f1a478cd69704c02e4ee36fe"
     "0f1341c0096825b1e5d8f2ed90996025a0d013a0978677956a9e61408fcd2c77"
     "d97ac0baa0b67be4f7523795621ea5096939a47e8b46378f79e78846e0e4ad3d"
     "21d2bf8d4d1df4859ff94422b5e41f6f2eeff14dd12f01428fa3cb4cb50ea0fb"
     "f64189544da6f16bab285747d04a92bd57c7e7813d8c24c30f382f087d460a33"
     "0c83e0b50946e39e237769ad368a08f2cd1c854ccbcd1a01d39fdce4d6f86478"
     "93011fe35859772a6766df8a4be817add8bfe105246173206478a0706f88b33d"
     "e14289199861a5db890065fdc5f3d3c22c5bac607e0dbce7f35ce60e6b55fc52"
     "fc3e49bdacf0be94db17e480803d4a59d2ea6501d28ac4183b89085a136033bd"
     "9e5e0ff3a81344c9b1e6bfc9b3dcf9b96d5ec6a60d8de6d4c762ee9e2121dfb2"
     "e8ceeba381ba723b59a9abc4961f41583112fc7dc0e886d9fc36fa1dc37b4079"
     "3061706fa92759264751c64950df09b285e3a2d3a9db771e99bcbb2f9b470037"
     "9d5124bef86c2348d7d4774ca384ae7b6027ff7f6eb3c401378e298ce605f83a"
     "d12b1d9b0498280f60e5ec92e5ecec4b5db5370d05e787bc7cc49eae6fb07bc0"
     "5c7720c63b729140ed88cf35413f36c728ab7c70f8cd8422d9ee1cedeb618de5"
     "b754d3a03c34cfba9ad7991380d26984ebd0761925773530e24d8dd8b6894738"
     "f253a920e076213277eb4cbbdf3ef2062e018016018a941df6931b995c6ff6f6"
     "2f7fa7a92119d9ed63703d12723937e8ba87b6f3876c33d237619ccbd60c96b9"
     "a6920ee8b55c441ada9a19a44e9048be3bfb1338d06fc41bce3819ac22e4b5a1"
     "d481904809c509641a1a1f1b1eb80b94c58c210145effc2631c1a7f2e4a2fdf4"
     "3613617b9953c22fe46ef2b593a2e5bc79ef3cc88770602e7e569bbd71de113b"
     "87fa3605a6501f9b90d337ed4d832213155e3a2e36a512984f83e847102a42f4"
     "42a6583a45e0f413e3197907aa5acca3293ef33b4d3b388f54fa44435a494739"
     "8d3ef5ff6273f2a552152c7febc40eabca26bae05bd12bc85062e2dc224cde9a"
     "be0d9f0e72a4ebc4a59c382168921b082b4dc15844bdaf1353c08157806b3321"
     "e622620e5f31216fd71e492fc1476e1fe7c21b8dc5811bf9e640c4b1fd6cfac1"
     "c07f072a88bed384e51833e09948a8ab7ca88ad0e8b5352334de6d80e502da8c"
     "f6ea954a9544b0174a876d195387f444da441535ee88c7fb0fc346af08b0d228"
     "c9d837f562685309358d8dc7fccb371ed507c0ae19cf3c9ae67875db0c038632"
     "70c88c01b0b5fde9ecf3bb23d542acba45bb4c5ae0c1330b965def2b6ce6fac3"
     "38b43b865e2be4fe80a53d945218318d0075c5e01ddf102e9bec6e90d57e2134"
     "816e33b578954abb2ec70b9b57364d837205301f819c84cbd8298a76bbf69066"
     "088cd6f894494ac3d4ff67b794467c2aa1e3713453805b93a8bcb2d72a0d1b53"
     "fffef514346b2a43900e1c7ea2bc7d84cbdd4aa66c1b51946aade4b8d343b55a"
     "f053f92735d6d238461da8512b9c071a5ce3b9d972501f7a5e6682a90bf29725"
     "ff24d14f5f7d355f47d53fd016565ed128bf3af30eb7ce8cae307ee4fe7f3fd0"
     "f4d1b183465f2d29b7a2e9dbe87ccc20598e79738e5d29fc52ec8fb8c576fcfd"
     "4990532659bb6a285fee01ede3dfa1b1bdf302c5c3c8de9fad9b6bc63a9252f7"
     "2f8af2a3a2fae6b6ea254e7aab6f3a8b5c936428b67869cef647c5f8e7985877"
     "6963de2ec3f8313bb95505f96bf0cf2025e7b07cefdb93e3d2e348720d401425"
     "dd4582661a1c6b865a33b89312c97a13a3885dc95992e2e5fc57456b4c545176"
     "f1e8339b04aef8f145dd4782d03499d9d716fdc0361319411ac2efc603249326"
     "b7a09eb77a1e9b98cafba8ef1bd58871f91958538f6671b22976ea38c2580755"
     "e1df746a4fa8ab920aafb96c39cd0ab0f1bac558eff34532f453bd32c687b9d6"
     "4b88b7ca61eb48bb22e2a4b589be66ba31ba805860db9ed51b4c484f3ef612a7"
     "c3c135e69890de6a85ebf791017d458d3deb3954f81dcb7ac8c430e1620bb0f1"
     "dfb1c8b5bfa040b042b4ef660d0aab48ef2e89ee719a1f24a4629a0c5ed769e8"
     "02d422e5b99f54bd4516d4157060b874d14552fe613ea7047c4a5cfa1288cf4f"
     "8c7e832be864674c220f9a9361c851917a93f921fedb7717b1b5ece47690c098"
     "7ec8fd456c0c117c99e3a3b16aaf09ed3fb91879f6601b1ea0eeaee9c6def5d9"
     "13096a9a6e75c7330c1bc500f30a8f4407bd618431c94aeab55c9855731a95e1"
     "22a0d47fe2e6159e2f15449fcb90bbf2fe1940b185ff143995cc604ead1ea171"
     "599f72b66933ea8ba6fce3ae9e5e0b4e00311c2cbf01a6f46ac789227803dd96"
     "456697e914823ee45365b843c89fbc79191fdbaff471b29aad9dcbe0ee1d5641"
     "5244ba0273a952a536e07abaad1fdf7c90d7ebb3647f36269c23bfd1cf20b0b8"
     "9b9d7a851a8e26f294e778e02c8df25c8a3b15170e6f9fd6965ac5f2544ef2a9"
     "166a2faa9dc5b5b3359f7a31a09127ebf7a7926562710367086fcc8fc72145da"
     "7de64ff2bb2f94d7679a7e9019e23c3bf1a6a04ba54341c36e7cf2d2e56e2bcc"
     "b5fd9c7429d52190235f2383e47d340d7ff769f141cd8f9e7a4629a81abc6b19"
     "19d62171e83f2d4d6f7c31fc0a6f437e8cec4543234f0548bad5d49be8e344cd"
     "aec7b55f2a13307a55517fdf08438863d694550565dee23181d2ebd973ebd6b8"
     "720838034f1dd3b3da66f6bd4d053ee67c93a747b219d1c546c41c4e425daf93"
     "0325a6b5eea7e5febae709dab35ec8648908af12cf2d2b569bedc8da0a3a81c1"
     "df6dfd55673f40364b1970440f0b0cb8ba7149282cf415b81aaad2d98b0f0290"
     "830877f4aab227556548dc0a28bf395d0abe0e3a0ab95455731c9ea5ab5fe4e1"
     "2ab8cb6d21d3aa5b821fa638c118892049796d693d1e6cd88cb0d3d7c3ed07fc"
     "a9eeab09d61fef94084a95f82557e147d9630fbbb82a837f971f83e66e21e5ad"
     "8f5b7d56999c86f00982cfbfd8e6cad9b4d6eb0f561c4f66e89d414ceb3bd29c"
     default))
 '(display-battery-mode t)
 '(display-line-numbers-type 'relative)
 '(dracula-alternate-mode-line-and-minibuffer t)
 '(dracula-bolder-keywords t)
 '(frame-background-mode 'dark)
 '(fringe-mode 0 nil (fringe))
 '(global-display-line-numbers-mode t)
 '(tool-bar-mode nil)
 '(uniquify-buffer-name-style 'forward nil (uniquify)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "JetBrainsMonoNL Nerd Font" :foundry "JB" :slant normal :weight regular :height 158 :width normal)))))

;;; init.el ends here
