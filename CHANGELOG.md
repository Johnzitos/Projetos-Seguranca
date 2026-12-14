# Changelog

Todas as mudanças relevantes deste repositório são documentadas neste arquivo.

O formato segue o [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e este projeto adere ao [Versionamento Semântico (SemVer)](https://semver.org/lang/pt-BR/).

## [Não lançado]

### Adicionado
- CLI principal em Bash (`sec-suite.sh`) e biblioteca comum (`lib/common.sh`) para listar projetos, instalar dependências em venvs isolados, rodar verificações e limpar artefatos temporários.
- Documentação estruturada em `docs/` (`contexto.md`, `vantagens.md`, `requisitos.md`, `instalacao.md`, `utilizacao.md`, `fluxo-de-trabalho.md`, `problemas-comuns.md`).
- Pipeline de CI no GitHub Actions (`.github/workflows/ci.yml`) com `shellcheck -x`, `bash -n`, `ruff` e `py_compile`.
- Arquivos de governança e segurança na raiz: `.gitignore`, `.editorconfig`, `LICENSE` (MIT), `SECURITY.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md` e templates de Issue/PR.
- Arquivos `requirements.txt` faltantes nos Projetos 04 (`Sniffer`) e 05 (`VulnScanner`) e `.gitignore` no Projeto 09 (`SentinelaDoS`).

### Alterado
- `README.md` raiz reestruturado com badges, início rápido, árvore comentada, links para `docs/`, seção de testes, segurança e roteiro.
- `Projeto-07-CaesarBreaker/screamshot/` renomeado para `screenshots/`.
- Blocos Markdown/Mermaid fechados e padronizados nos READMEs dos projetos.

### Corrigido
- **Projeto 01 (`verificador.py`):** ativada validação de `requer_minuscula` definida na política e adicionada opção de mascaramento/CLI.
- **Projeto 02 (`scanner.py`):** uso de context manager para sockets, `settimeout()` por socket, exceção específica em `obter_servico` e flags CLI opcionais.
- **Projeto 03 (`keylogger_linux.py` / `keylogger_windows.py`):** suporte a variáveis de ambiente e flags CLI para dispositivo e arquivo de log, e `os.path.join` no Windows.
- **Projeto 04 (`sniffer.py`):** suporte a configuração de log via CLI/variável de ambiente e redação parcial de payloads suspeitos.
- **Projeto 05 (`scanner.py`):** proteção contra resposta `None` em `audit_headers()`, escape HTML de `self.target` no relatório e tratamento de `requests.RequestException`.
- **Projeto 06 (`sig_scanner.py`):** resolução de `signatures.json` relativa ao diretório do script e tratamento explícito de erros de leitura/JSON.
- **Projeto 07 (`caesar_breaker.py`):** rotação restrita ao alfabeto ASCII `A-Z`/`a-z`, preservando letras acentuadas do português.
- **Projeto 08 (`IntegrityGuard.py`):** tratamento de exceção em `load_dest_pub_key()` e uso seguro de `removesuffix(".enc")`.
- **Projeto 09 (`sentinela.py`):** suporte a CLI (`argparse`) e variáveis de ambiente para interface, limiares, janela de tempo e arquivo de log.

## [1.0.0] - 2026-12-14

### Adicionado
- Versão inicial do portfólio com 9 projetos de segurança em Python:
  - Projeto 01: Auditor de Compliance de Senhas
  - Projeto 02: Network Port Scanner (TCP)
  - Projeto 03: Keylogger Multi-Plataforma (Linux/Windows)
  - Projeto 04: Network Packet Sniffer Passivo
  - Projeto 05: Web Vulnerability Scanner (DAST)
  - Projeto 06: Forensic File Signature Scanner
  - Projeto 07: Caesar Cipher Frequency Breaker
  - Projeto 08: IntegrityGuard (RSA + AES/Fernet)
  - Projeto 09: Sentinela (Detector de DoS / SYN Flood)
