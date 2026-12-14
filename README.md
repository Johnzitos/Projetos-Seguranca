# Projetos-Seguranca

> Portfólio técnico de ferramentas de Segurança da Informação (Red Team e Blue Team) em Python 3, com CLI de automação em Bash e CI.

[![CI](https://github.com/Johnzitos/Projetos-Seguranca/actions/workflows/ci.yml/badge.svg)](https://github.com/Johnzitos/Projetos-Seguranca/actions/workflows/ci.yml)
[![Licença: MIT](https://img.shields.io/badge/Licen%C3%A7a-MIT-green.svg)](LICENSE)
[![Linguagens](https://img.shields.io/badge/Linguagens-Python%203%20%7C%20Bash-blue.svg)](#requisitos)
[![Plataforma](https://img.shields.io/badge/Plataforma-Debian%20%7C%20Kali%20Linux-red.svg)](docs/requisitos.md)

## Descrição

Este repositório reúne 9 projetos práticos de cibersegurança cobrindo auditoria de senhas, varredura de portas, monitoramento de entrada, análise passiva de tráfego, scanner web DAST, forense de arquivos, criptoanálise, criptografia híbrida e detecção de DoS, gerenciados por um utilitário CLI em Bash (`sec-suite.sh`).

## Estado do Projeto

**Em evolução ativa (Beta / Portfólio público).** Os projetos principais possuem validação automatizada via CI; projetos marcados como em desenvolvimento continuam recebendo melhorias incrementais.

## Funcionalidades

- **CLI unificado (`sec-suite.sh`):** lista projetos, cria ambientes virtuais isolados, roda verificações de qualidade/testes e remove logs temporários com confirmação explícita.
- **01 — [Auditor de Compliance de Senhas](Projeto-01-Auditor-Senha):** valida regras corporativas e calcula entropia de Shannon.
- **02 — [Network Port Scanner](Projeto-02-PortScanner):** varredura TCP de portas comuns com sockets nativos e CLI opcional.
- **03 — [Keylogger Multi-Plataforma](Projeto-03-Keylogger):** estudo de captura de entrada no Linux (`evdev`) e Windows (`pynput`).
- **04 — [Network Packet Sniffer](Projeto-04-Sniffer):** análise passiva de DNS, HTTP e TLS/SNI com Scapy.
- **05 — [Web Vuln Scanner](Projeto-05-VulnScanner):** scanner DAST (headers, fuzzing, crawler, formulários e relatório HTML).
- **06 — [Forensic File Scanner](Projeto-06-FileSigScanner):** detecção de *Extension Spoofing* via *Magic Bytes*.
- **07 — [Caesar Cipher Breaker](Projeto-07-CaesarBreaker):** quebra estatística de Cifra de César baseada em frequência PT-BR.
- **08 — [IntegrityGuard](Projeto-08-IntegrityGuard):** GUI para assinatura RSA-2048 e criptografia híbrida Fernet + RSA-OAEP.
- **09 — [Sentinela DoS Detector](Projeto-09-SentinelaDoS):** monitoramento de tráfego volumétrico e SYN Flood em janelas de tempo.

## Requisitos

Plataforma principal: **Linux (Debian/Kali)** com Bash 4+ e Python 3.10+.

```bash
sudo apt update
sudo apt install -y bash python3 python3-venv python3-pip shellcheck
```

Dependências específicas por projeto (como `python3-tk` e `libpcap-dev`) estão detalhadas em [docs/requisitos.md](docs/requisitos.md).

## Início Rápido

```bash
# 1. Clonar o repositório
git clone https://github.com/Johnzitos/Projetos-Seguranca.git
cd Projetos-Seguranca

# 2. Listar os projetos e requisitos
./sec-suite.sh listar

# 3. Instalar dependências de um projeto (ex.: Projeto 05)
./sec-suite.sh instalar 05

# 4. Executar um projeto sem dependências externas (ex.: Projeto 07)
python3 Projeto-07-CaesarBreaker/caesar_breaker.py "R odwr urhx d urxsd gr uhl gh Urpd"

# 5. Validar sintaxe e lint localmente
./sec-suite.sh verificar
```

## Estrutura do Repositório

```text
.
├── sec-suite.sh                  # CLI principal em Bash (listar, instalar, verificar, limpar)
├── lib/
│   └── common.sh                 # Funções Bash reutilizáveis (log, validação, confirmação)
├── docs/                         # Documentação técnica detalhada e fluxograma Mermaid
├── .github/                      # Workflow de CI e templates de Issue/PR
├── Projeto-01-Auditor-Senha/     # GRC / Auditoria de senhas
├── Projeto-02-PortScanner/       # Recon / Scanner TCP
├── Projeto-03-Keylogger/         # Estudo de captura de entrada (Linux/Windows)
├── Projeto-04-Sniffer/           # Análise passiva de rede (Scapy)
├── Projeto-05-VulnScanner/       # Scanner Web DAST
├── Projeto-06-FileSigScanner/    # Forense de assinaturas hexadecimais
├── Projeto-07-CaesarBreaker/     # Criptoanálise estatística (PT-BR)
├── Projeto-08-IntegrityGuard/    # Assinatura RSA e criptografia híbrida (GUI)
├── Projeto-09-SentinelaDoS/      # Detector de anomalias DoS / SYN Flood
├── CHANGELOG.md                  # Histórico de versões (Keep a Changelog + SemVer)
├── CONTRIBUTING.md               # Guia de contribuição e Conventional Commits
├── SECURITY.md                   # Política de segurança, uso ético e privacidade
└── LICENSE                       # Licença MIT
```

## Documentação

- [Contexto e escopo](docs/contexto.md)
- [Vantagens da arquitetura](docs/vantagens.md)
- [Requisitos de sistema e bibliotecas](docs/requisitos.md)
- [Guia de instalação](docs/instalacao.md)
- [Guia de utilização](docs/utilizacao.md)
- [Fluxo de trabalho (Mermaid)](docs/fluxo-de-trabalho.md)
- [Problemas comuns](docs/problemas-comuns.md)

## Verificações e CI

Para executar as checagens localmente (sem necessidade de rede, hardware real ou `sudo`):

```bash
./sec-suite.sh verificar
```

O workflow de CI em [.github/workflows/ci.yml](.github/workflows/ci.yml) executa automaticamente a cada `push` e `pull_request`:
- `bash -n` e `shellcheck -x` em todos os scripts Bash;
- `python3 -m py_compile` e `ruff check` nos scripts Python.

## Segurança e Privacidade

**Uso exclusivamente educacional e em ambientes autorizados.**

Nunca versione nem publique arquivos gerados durante testes locais, especialmente:
- logs de teclas (`keylog*.txt`) e logs de rede (`*.log`, `*.pcap`);
- chaves criptográficas (`*.pem`, `*.key`), assinaturas (`*.sig`) e arquivos cifrados (`*.enc`);
- relatórios de varredura (`scan_report_*.html`) e arquivos `.env`.

Para detalhes sobre onde esses arquivos ficam, como removê-los com segurança e como reportar vulnerabilidades, consulte [SECURITY.md](SECURITY.md).

## Roteiro

- [x] Unificar governança, `.gitignore` global, documentação em `docs/` e licença MIT.
- [x] Implementar CLI Bash (`sec-suite.sh`) com `lib/common.sh`.
- [x] Corrigir bugs identificados nos projetos Python e configurar CI no GitHub Actions.
- [ ] Adicionar empacotamento opcional (`pyproject.toml`) para execução centralizada via `pip`.
- [ ] Adicionar suporte a senha opcional (passphrase) na exportação de chaves privadas do Projeto 08.
- [ ] Expandir base de assinaturas forenses no Projeto 06 e incluir testes com capturas PCAP sintéticas nos Projetos 04 e 09.

## Como Contribuir e Licença

Leia [CONTRIBUTING.md](CONTRIBUTING.md) e [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) antes de abrir um Pull Request.

Distribuído sob a licença **MIT**. Veja [LICENSE](LICENSE) para mais detalhes.
