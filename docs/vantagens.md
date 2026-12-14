# Vantagens da Arquitetura

## Por que combinar Python 3 e Bash neste repositório

1. **Isolamento por projeto com ponto de entrada único:** cada projeto mantém suas próprias dependências em `requirements.txt` e ambiente virtual isolado (`.venv/`), evitando conflitos entre bibliotecas como `scapy`, `evdev`, `customtkinter` e `cryptography`. O script `sec-suite.sh` centraliza listagem, instalação, validação e limpeza.
2. **Qualidade verificável de forma reproduzível:** um único comando (`./sec-suite.sh verificar`) valida sintaxe Bash (`bash -n`), boas práticas (`shellcheck -x`), compilação Python (`py_compile`) e lint (`ruff`).
3. **Validação sem privilégios nem rede real:** as checagens de sintaxe e lint funcionam em qualquer máquina Linux ou pipeline de CI sem exigir `sudo` ou acesso à internet.
4. **Segurança operacional por padrão:**
   - `.gitignore` global bloqueia acidentalmente o versionamento de logs (`*.log`, `keylog*.txt`), chaves (`*.pem`, `*.key`), relatórios HTML e ambientes virtuais.
   - Operações destrutivas (`./sec-suite.sh limpar`) listam os arquivos encontrados e exigem confirmação explícita antes da remoção.
5. **Portabilidade e manutenção:** projetos que dependem apenas da biblioteca padrão (Projetos 01, 02, 06 e 07) funcionam imediatamente sem instalar pacotes de terceiros, enquanto os demais têm dependências explícitas e documentadas.
