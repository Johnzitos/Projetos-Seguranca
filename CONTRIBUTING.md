# Guia de Contribuição

Contribuições são bem-vindas, desde que respeitem o foco educacional e ético deste portfólio.

## Configuração do Ambiente

### Requisitos mínimos (Debian / Kali Linux)

```bash
sudo apt update
sudo apt install -y python3 python3-venv python3-pip python3-tk shellcheck
```

### Ferramentas de qualidade e testes (opcional para desenvolvimento local)

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install pytest ruff
```

## Padrão de Commits

Este repositório utiliza **Conventional Commits** em português do Brasil:

- `feat:` nova funcionalidade (ex.: `feat(sentinela): adiciona suporte a flag --interface`)
- `fix:` correção de bug (ex.: `fix(auditor): ativa validação de letra minúscula`)
- `docs:` alterações de documentação (ex.: `docs: adiciona guia de problemas comuns`)
- `test:` adição ou ajuste de testes (ex.: `test: adiciona testes unitários para projetos Python`)
- `refactor:` refatoração sem alteração de comportamento
- `chore:` tarefas de manutenção, CI ou dependências

## Padrões de Código

- **Scripts Bash:** `#!/usr/bin/env bash`, `set -Eeuo pipefail`, variáveis entre aspas, zero warnings em `shellcheck -x`.
- **Scripts Python:** Python 3.10+, sem credenciais ou caminhos pessoais fixos no código, compatível com `ruff check`.

## Como Rodar os Testes Localmente

Execute o verificador unificado na raiz do repositório:

```bash
./sec-suite.sh verificar
```

Ou execute as checagens individualmente:

```bash
bash -n sec-suite.sh lib/common.sh
shellcheck -x sec-suite.sh lib/common.sh
find . -maxdepth 3 -type f -name '*.py' -not -path './.git/*' -print0 | xargs -0 python3 -m py_compile
```

## Checklist antes de abrir um Pull Request

- [ ] Código segue os padrões do repositório (Bash e/ou Python).
- [ ] `./sec-suite.sh verificar` passa sem erros ou warnings.
- [ ] Nenhum arquivo sensível (`.log`, `keylog*.txt`, `*.pem`, `*.key`, `.env`) foi incluído no commit.
- [ ] Documentação em `README.md`, `docs/` e `CHANGELOG.md` atualizada quando aplicável.
- [ ] Commits seguem Conventional Commits.
