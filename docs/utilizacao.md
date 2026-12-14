# Guia de Utilização

## CLI Principal (`sec-suite.sh`)

```bash
./sec-suite.sh --help              # Exibe ajuda completa
./sec-suite.sh --version           # Exibe versão do script
./sec-suite.sh listar              # Lista os 9 projetos e requisitos
./sec-suite.sh instalar <01..09>   # Cria .venv e instala dependências
./sec-suite.sh verificar           # Roda bash -n, shellcheck, py_compile, ruff e testes
./sec-suite.sh limpar              # Lista e remove logs/artefatos temporários (com confirmação)
```

---

## Execução de cada projeto

### Projeto 01 — Auditor de Compliance de Senhas
```bash
python3 Projeto-01-Auditor-Senha/verificador.py
# Modo com entrada visível (opcional):
python3 Projeto-01-Auditor-Senha/verificador.py --mostrar-entrada
```

### Projeto 02 — Network Port Scanner (TCP)
```bash
# Modo interativo:
python3 Projeto-02-PortScanner/scanner.py
# Modo CLI (somente em alvos autorizados):
python3 Projeto-02-PortScanner/scanner.py --target 127.0.0.1 --timeout 0.5
```

### Projeto 03 — Keylogger Multi-Plataforma
No Linux, é necessário executar com `sudo` usando o Python do ambiente virtual (pois o `sudo` redefine o `PATH`):
```bash
sudo Projeto-03-Keylogger/.venv/bin/python Projeto-03-Keylogger/keylogger_linux.py
```
No Windows:
```powershell
python Projeto-03-Keylogger\keylogger_windows.py
```

### Projeto 04 — Network Packet Sniffer
Requer `sudo` para captura em modo promíscuo:
```bash
sudo Projeto-04-Sniffer/.venv/bin/python Projeto-04-Sniffer/sniffer.py -i eth0
# Personalizando arquivo de log:
sudo Projeto-04-Sniffer/.venv/bin/python Projeto-04-Sniffer/sniffer.py -i eth0 --log /tmp/auditoria.log
```

### Projeto 05 — Web Vulnerability Scanner (DAST)
Execute apenas contra ambientes próprios ou autorizados:
```bash
Projeto-05-VulnScanner/.venv/bin/python Projeto-05-VulnScanner/scanner.py -u http://localhost:8000
```

### Projeto 06 — Forensic File Signature Scanner
Funciona a partir de qualquer diretório (resolve `signatures.json` automaticamente):
```bash
python3 Projeto-06-FileSigScanner/sig_scanner.py --tutorial
python3 Projeto-06-FileSigScanner/sig_scanner.py ./arquivo_suspeito.pdf
```

### Projeto 07 — Caesar Cipher Frequency Breaker
```bash
python3 Projeto-07-CaesarBreaker/caesar_breaker.py --tutorial
python3 Projeto-07-CaesarBreaker/caesar_breaker.py "R odwr urhx d urxsd gr uhl gh Urpd"
```

### Projeto 08 — IntegrityGuard (GUI)
Requer ambiente gráfico e `python3-tk`:
```bash
Projeto-08-IntegrityGuard/.venv/bin/python Projeto-08-IntegrityGuard/IntegrityGuard.py
```

### Projeto 09 — Sentinela (Detector de DoS)
Requer `sudo` para captura de pacotes:
```bash
sudo Projeto-09-SentinelaDoS/.venv/bin/python Projeto-09-SentinelaDoS/sentinela.py -i eth0 --threshold-pkt 2000 --threshold-syn 200 --window 10
```
Também aceita variáveis de ambiente: `SENTINELA_INTERFACE`, `SENTINELA_THRESHOLD_PKT`, `SENTINELA_THRESHOLD_SYN`, `SENTINELA_WINDOW` e `SENTINELA_LOG`.
