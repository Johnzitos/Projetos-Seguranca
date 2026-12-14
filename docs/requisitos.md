# Requisitos

## Plataforma Alvo

- **Principal:** Linux (Debian 12/13, Kali Linux, Ubuntu 22.04+).
- **Compatibilidade parcial com Windows:** Projetos 01, 02, 03 (`keylogger_windows.py`), 05, 06, 07 e 08.

## Dependências de Sistema (Debian / Kali Linux)

```bash
sudo apt update
sudo apt install -y bash python3 python3-venv python3-pip
```

### Dependências opcionais por projeto ou desenvolvimento

| Pacote / Ferramenta | Necessário para | Comando de instalação (Debian/Kali) |
| :--- | :--- | :--- |
| `python3-tk` | Projeto 08 (`IntegrityGuard.py` — GUI) | `sudo apt install -y python3-tk` |
| `libpcap-dev` | Projetos 04 e 09 (captura de pacotes com `scapy`) | `sudo apt install -y libpcap-dev` |
| `linux-headers-$(uname -r)` / `gcc` | Projeto 03 (compilação do wheel `evdev`) | `sudo apt install -y build-essential python3-dev` |
| `shellcheck` | Validação estática dos scripts Bash | `sudo apt install -y shellcheck` |
| `ruff` / `pytest` | Lint e runner alternativo de testes Python | `pip install ruff pytest` |

## Dependências Python por Projeto

| Projeto | Dependências externas | Arquivo |
| :--- | :--- | :--- |
| 01 — Auditor de Senha | Nenhuma (Stdlib) | — |
| 02 — PortScanner | Nenhuma (Stdlib) | — |
| 03 — Keylogger | `evdev`, `pynput`, `python-xlib`, `six` | `Projeto-03-Keylogger/requirements.txt` |
| 04 — Sniffer | `scapy` | `Projeto-04-Sniffer/requirements.txt` |
| 05 — VulnScanner | `requests`, `beautifulsoup4` | `Projeto-05-VulnScanner/requirements.txt` |
| 06 — FileSigScanner | Nenhuma (Stdlib) | — |
| 07 — CaesarBreaker | Nenhuma (Stdlib) | — |
| 08 — IntegrityGuard | `customtkinter`, `cryptography` | `Projeto-08-IntegrityGuard/requirements.txt` |
| 09 — SentinelaDoS | `scapy` | `Projeto-09-SentinelaDoS/requirements.txt` |
