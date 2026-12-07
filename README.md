# dotemacs

Emacs 30.2 config: init.el + early-init.el + temas locais (gruber-*, claude-terminal).
Use-package, sem evil, keybinds nativos. Java, Python, Go, JSON, Rust.

## Arquivos

| Arquivo | Papel |
|---------|-------|
| `init.el` | Config principal |
| `early-init.el` | Boot: GC 256MB, handlers off no início |
| `*-theme.el` | Temas locais (5 gruber + claude-terminal) |
| `.gitignore` | Ignora elpa/, caches, histórico |

## O que tem

- **Completion**: vertico + orderless + marginalia (minibuffer), company (buffer)
- **LSP**: Eglot (Python, Go, JSON, Java via jdtls, Rust via rust-analyzer)
- **Lint**: Flycheck global + ponte flycheck-eglot (sem Flymake duplicado)
- **Projeto**: Projectile
- **Tema**: carrega o salvo em `custom-enabled-themes` (doom-gruvbox), sem ciclo
- **Desktop**: restaura buffers/frames, reaplica tema
- **Boot tuning**: GC 256MB, file-name-handler-alist nil até after-init-hook

## Keybinds (C-c prefixo)

| Key | Comando |
|-----|---------|
| `C-c c` | compile |
| `C-c k` | kill-compilation |
| `C-c n` | next-error |
| `C-c p` | previous-error |
| `C-c f` | projectile-find-file |
| `C-c s` | projectile-regexp / grep-find |
| `C-c v` | vterm (root do projeto) |
| `C-c V` | vterm (dir atual) |
| `C-c C-t` | test |
| `C-c C-e` | run |
| `C-c C-f` | format |
| `C-c j s` | toggle Java main/test |

## Navigation (preservados)

| Key | Comando |
|-----|---------|
| `C-SPC` | forward-char |
| `C-M-<left>` | backward-char |
| `C-<right>` / `C-<left>` | palavra smart |
| `M-<up>` / `M-<down>` | pular N linhas |
| `C-=` / `C--` / `C-0` | zoom |
| `C-u` | universal-argument |

## Comandos extras (M-x)

`dotfiles/rename-file-and-buffer`, `dotfiles/delete-file-and-buffer`, `dotfiles/copy-file-name`, `dotfiles/alternate-buffer`, `dotfiles/toggle-maximize-buffer`, `dotfiles/duplicate-line-or-region`, `dotfiles/smart-open-line`, `dotfiles/join-lines`, `dotfiles/switch-to-scratch-buffer`, `dotfiles/switch-to-messages-buffer`, `er/expand-region`, `iedit-mode`, `string-inflection-all-cycle`, `goto-last-change`, `move-text-up/down`, `ace-window`, `helpful-at-point`, `sudo-edit`, `restart-emacs`

## Rust

- `rust-ts-mode` (built-in 30)
- rust-analyzer só com `Cargo.toml` acima; perfil enxuto (sem check/build-scripts/proc-macros)
- `.rs` solto: compila/roda/testa via `rustc`

## Pré-reqs

Emacs 30+, `rg`, Python 3, Go, Rust (`rustc`/`cargo`/`rust-analyzer`), Java 17+, `emacs-vterm` (sistema)

## Instalação

1. `PATH` com `~/go/bin` e `~/.cargo/bin` (init.el já adiciona)
2. Copie para `~/.emacs.d/`
3. Reinicie — `use-package` baixa pacotes do MELPA na primeira vez