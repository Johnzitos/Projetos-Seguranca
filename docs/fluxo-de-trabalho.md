# Fluxo de Trabalho

O diagrama abaixo representa o fluxo real de execução do ponto de entrada `sec-suite.sh` e suas integrações com `lib/common.sh` e os 9 projetos Python.

```mermaid
flowchart TD
    Inicio(["./sec-suite.sh <comando>"]) --> CarregarLib["Carrega lib/common.sh e configura trap EXIT"]
    CarregarLib --> ParseCmd{"Qual comando?"}

    ParseCmd -->|"listar"| Listar["Exibe tabela com IDs 01..09, categoria, deps e sudo"]
    ParseCmd -->|"instalar <alvo>"| CheckAlvo{"Alvo == todos?"}
    ParseCmd -->|"verificar"| MkTemp["Cria TMP_DIR via mktemp -d"]
    ParseCmd -->|"limpar"| FindLogs["Busca *.log, keylog*.txt, scan_report_*.html e *.pyc"]
    ParseCmd -->|"--help / --version"| Ajuda["Exibe ajuda ou versão"]
    ParseCmd -->|"Inválido"| ErroUso["Mensagem em stderr e exit 2"]

    CheckAlvo -->|"Sim"| LoopAll["Itera projetos 01..09"]
    CheckAlvo -->|"ID único"| ResolveOne["resolver_diretorio_projeto"]
    LoopAll --> CheckReq{"Existe requirements.txt?"}
    ResolveOne --> CheckReq
    CheckReq -->|"Não"| StdlibOk["Informa uso de Stdlib (exit 0)"]
    CheckReq -->|"Sim"| Venv["Cria/reutiliza .venv e roda pip install -r"]

    MkTemp --> ValBash["bash -n + shellcheck -x (se instalado)"]
    ValBash --> ValPy["python3 -m py_compile + ruff (se instalado)"]
    ValPy --> Resultado{"Alguma falha?"}
    Resultado -->|"Sim"| ExitErro["exit 1"]
    Resultado -->|"Não"| ExitOk["exit 0"]

    FindLogs --> TemArq{"Encontrou arquivos?"}
    TemArq -->|"Não"| NadaLimpar["Informa que não há artefatos"]
    TemArq -->|"Sim"| Confirmar{"confirmar_acao [s/N]"}
    Confirmar -->|"Sim ou --sim"| Remover["rm -f nos arquivos listados"]
    Confirmar -->|"Não"| Cancelar["Cancela sem apagar (exit 1)"]
```
