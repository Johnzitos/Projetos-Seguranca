# Problemas Comuns

Guia de diagnóstico no formato **sintoma → causa → solução**.

---

## `ModuleNotFoundError` ao rodar script com `sudo` mesmo com o venv ativado

- **Sintoma:** `sudo python keylogger_linux.py` ou `sudo python sniffer.py` falha com `ModuleNotFoundError: No module named 'evdev'` (ou `'scapy'`), mesmo com `(myenv)` ou `(.venv)` ativo no terminal.
- **Causa:** Por segurança (`env_reset`), o `sudo` redefine a variável `PATH` e executa o Python do sistema (`/usr/bin/python3`) em vez do Python do ambiente virtual.
- **Solução:** Passe o caminho explícito do executável Python dentro do ambiente virtual:
  ```bash
  sudo ./Projeto-03-Keylogger/.venv/bin/python Projeto-03-Keylogger/keylogger_linux.py
  ```

---

## `PermissionError` ao executar Keylogger (Linux), Sniffer ou SentinelaDoS

- **Sintoma:** Erro de permissão ao abrir `/dev/input/event0` ou iniciar captura de pacotes no Scapy.
- **Causa:** Acesso direto a dispositivos de entrada do kernel e sockets em modo promíscuo exige privilégios administrativos.
- **Solução:** Execute apenas o comando que precisa de privilégio com `sudo` apontando para o Python do venv. No caso do `evdev`, alternativamente adicione o usuário ao grupo `input` (`sudo usermod -aG input "$USER"` e reinicie a sessão).

---

## `FileNotFoundError: /dev/input/event0` ou nenhuma tecla capturada no Projeto 03

- **Sintoma:** O `keylogger_linux.py` não encontra `/dev/input/event0` ou não registra teclas digitadas.
- **Causa:** Em cada máquina Linux o teclado pode estar mapeado em outro índice (`event1`, `event3`, etc.).
- **Solução:** Liste os dispositivos de entrada (`ls -l /dev/input/by-path/` ou `cat /proc/bus/input/devices`) e ajuste o dispositivo correspondente no script.

---

## Erro de interface inexistente (`wlan0`) no Projeto 09 (`SentinelaDoS`)

- **Sintoma:** `sentinela.py` falha ao iniciar captura porque a interface `wlan0` não existe (ex.: máquinas cabeadas com `eth0` ou `enp0s3`).
- **Causa:** A interface padrão é `wlan0`.
- **Solução:** Informe a interface correta pela flag `-i` ou pela variável de ambiente `SENTINELA_INTERFACE`:
  ```bash
  ip -br link
  sudo Projeto-09-SentinelaDoS/.venv/bin/python Projeto-09-SentinelaDoS/sentinela.py -i eth0
  ```

---

## `ModuleNotFoundError: No module named 'tkinter'` no Projeto 08 (`IntegrityGuard`)

- **Sintoma:** `IntegrityGuard.py` falha ao importar `tkinter` no Linux.
- **Causa:** Em distribuições Debian/Ubuntu/Kali, o módulo `tkinter` é distribuído em pacote de sistema separado.
- **Solução:** Instale o pacote do sistema:
  ```bash
  sudo apt install -y python3-tk
  ```

---

## `shellcheck` ou `ruff` ignorados no `./sec-suite.sh verificar`

- **Sintoma:** O comando exibe aviso informando que `shellcheck` ou `ruff` não foi encontrado no `PATH`.
- **Causa:** As ferramentas opcionais de lint não estão instaladas na máquina local.
- **Solução:** Instale-as localmente (`sudo apt install -y shellcheck` e `pip install ruff`) para obter a mesma validação executada no GitHub Actions.
