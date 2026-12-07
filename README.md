# dotemacs

Configuração do Emacs 30.2 no estilo rexim/dotfiles (Tsoding): Emacs Lisp
direto, use-package, keybinds nativos (sem evil-mode), foco em Java, Python,
Go, JSON e Rust, com compile integrado e LSP via Eglot.

## Arquivos rastreáveis

| Arquivo | Papel |
|---------|-------|
| `init.el` | Configuração principal |
| `early-init.el` | Boot: arquivos de pacote, GC alto e handlers de arquivo desligados durante a inicialização |
| `*-theme.el` | Temas locais (gruber-* e claude-terminal) |
| `README.md` | Este arquivo |
| `.gitignore` | Ignora `elpa/`, caches e estado de sessão |

## Pré-requisitos

- Emacs 30+ (testado com 30.2)
- ripgrep (`rg`)
- Python 3 (compile/run/test e `json.tool`)
- Go (`go` e `gopls`)
- Rust (`rustc`, `cargo`, `rust-analyzer` e `rustfmt`; opcionais para arquivo solto)
- Java (JDK 17+; `jdtls` opcional para LSP, `javac`/Maven/Gradle para compile)
- `emacs-vterm` (pacote do sistema, fornece o módulo do vterm)

## Como instalar

1. Adicione `~/go/bin` e `~/.cargo/bin` ao PATH (o `init.el` já faz isso).
2. Copie os arquivos para `~/.emacs.d/` e reinicie o Emacs.
3. Na primeira inicialização o `use-package` e os pacotes do MELPA são baixados.

## Estrutura

- `use-package` com `:defer` para não travar o boot.
- `company`, `projectile`, `magit`, `which-key` e temas carregados sob demanda.
- Completion no minibuffer: `vertico` + `orderless` + `marginalia` (leve, sem
  Ivy/Helm). O `company` continua cuidando do completion dentro do buffer.
- Flycheck global com a ponte `global-flycheck-eglot-mode` (Flymake desligado
  nos buffers gerenciados pelo Eglot, sem diagnóstico duplicado). Erros no ponto
  via `flycheck-posframe` e popup de company via `company-box`.
- `desktop-save-mode` restaura buffers/frames; o tema é reaplicado depois.
- Tema inicial = `custom-enabled-themes` salvo pelo Customize (sem fallback
  fixo). Para trocar manualmente, use `M-x load-theme`.

## Comandos de apoio (sem keybind; chame por `M-x`)

Nenhum destes altera atalhos: são comandos para experimentar antes de decidir
um keybind. Adaptados das ideias da Spacemacs.

| Comando | O que faz |
|---------|-----------|
| `dotfiles/rename-file-and-buffer` | renomeia arquivo e buffer juntos |
| `dotfiles/delete-file-and-buffer` | manda o arquivo pra lixeira e mata o buffer |
| `dotfiles/copy-file-name` | copia o caminho do arquivo atual |
| `dotfiles/alternate-buffer` | pula pro buffer anterior nesta janela |
| `dotfiles/toggle-maximize-buffer` | maximiza/restaura a janela atual |
| `dotfiles/duplicate-line-or-region` | duplica linha ou região |
| `dotfiles/smart-open-line` | abre linha abaixo e indenta |
| `dotfiles/join-lines` | junta a linha atual com a próxima |
| `dotfiles/switch-to-scratch-buffer` | vai pro `*scratch*` |
| `dotfiles/switch-to-messages-buffer` | vai pro `*Messages*` |
| `er/expand-region` | seleção semântica crescente |
| `iedit-mode` | edita todas as ocorrências |
| `string-inflection-all-cycle` | cicla camel/snake/kebab/UPPER |
| `goto-last-change` | volta à última edição |
| `move-text-up` / `move-text-down` | move linha/região |
| `ace-window` | pula de janela por letra |
| `helpful-at-point` | ajuda detalhada do símbolo |
| `sudo-edit` / `restart-emacs` | editar como root / reiniciar limpo |

## Keybinds principais

| Keybind | Comando |
|---------|---------|
| `C-c c` | compile |
| `C-c k` | kill-compilation |
| `C-c n` | next-error |
| `C-c p` | previous-error |
| `C-c f` | projectile-find-file |
| `C-c s` | projectile-regexp (ou grep-find sem rg) |
| `C-c v` | vterm no projeto |
| `C-c V` | vterm no diretório atual |
| `C-c C-t` | test |
| `C-c C-e` | run |
| `C-c C-f` | format |
| `C-c j s` | alternar teste Java (main ⇄ test) |
| `C-c m` | set-mark-command |
| `C-SPC` | forward-char |
| `C-M-<left>` | backward-char |
| `C-<right>` / `C-<left>` | palavra smart (fim da atual / início da próxima) |
| `M-<up>` / `M-<down>` | pular N linhas |
| `C-=` / `C--` / `C-0` | zoom (aumentar / diminuir / resetar) |
| `C-u` | universal-argument |
| `C-c <left>` / `C-c <right>` | desfazer/refazer layout de janelas (winner) |
| `C-x u` | repetir undo/outros comandos (repeat-mode) |

## Compile / test / run por modo

| Modo | compile (`C-c c`) | test (`C-c C-t`) | run (`C-c C-e`) | format (`C-c C-f`) |
|------|-------------------|------------------|-----------------|--------------------|
| Python | `python3 -m py_compile` | `pytest -q` | `python3 arquivo` | `black` |
| Go | `go build ./...` | `go test ./...` | `go run arquivo` | `gofmt` |
| Java | Maven/Gradle ou `javac` | runner Maven/Gradle | `main` do projeto | `eglot-format-buffer` (jdtls) |
| JSON | `python3 -m json.tool` | — | — | — |
| Rust (Cargo) | `cargo build` | `cargo test` | `cargo run` | `cargo fmt` |
| Rust (solto) | `rustc arquivo -o bin` | `rustc --test` + bin | `rustc` + bin | `rustfmt` |

## Rust

- `.rs` abre em `rust-ts-mode` (built-in no Emacs 30).
- Eglot/rust-analyzer só liga quando existe um `Cargo.toml` acima do arquivo.
- O perfil do rust-analyzer é enxuto (`check` desligado, sem build scripts,
  sem proc macros, sem cache priming, `numThreads 2`, `lruCapacity 32`) para
  não estourar a RAM em crates grandes.
- Arquivo `.rs` solto continua compilando/rodando/testando via `rustc`.

## Servidores LSP (instale conforme precisar)

- Python: `pip install python-lsp-server` (fornece `pylsp`)
- Go: `gopls` (já em `~/go/bin/gopls`)
- JSON: `vscode-json-language-server` ou equivalente
- Java: JDK 17+ e `jdtls`
- Rust: `rust-analyzer` (via `rustup component add rust-analyzer`)

## Primeira inicialização

A primeira abertura pode demorar: o `use-package` é baixado do MELPA e os
demais pacotes são instalados automaticamente.
