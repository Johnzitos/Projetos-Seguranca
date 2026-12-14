# Instalação

## 1. Clonar o repositório

```bash
git clone https://github.com/Johnzitos/Projetos-Seguranca.git
cd Projetos-Seguranca
```

## 2. Instalação automatizada com `sec-suite.sh` (recomendado)

Liste os projetos disponíveis e seus requisitos:

```bash
./sec-suite.sh listar
```

Instale as dependências de um projeto específico em um ambiente virtual isolado (`.venv/` dentro da pasta do projeto):

```bash
./sec-suite.sh instalar 05
```

Ou instale as dependências de todos os projetos de uma vez:

```bash
./sec-suite.sh instalar todos
```

> O comando `instalar` é idempotente: se o ambiente virtual já existir, ele será reutilizado e atualizado com `pip install -r requirements.txt`.

### Variáveis de ambiente úteis na instalação

- `SEC_SUITE_PYTHON`: define qual binário Python usar (padrão: `python3`).
- `SEC_SUITE_VENV_NOME`: define o nome da pasta do ambiente virtual (padrão: `.venv`).

Exemplo usando um ambiente virtual chamado `myenv`:

```bash
SEC_SUITE_VENV_NOME=myenv ./sec-suite.sh instalar 03
```

## 3. Instalação manual de um projeto

Caso prefira configurar manualmente sem usar o `sec-suite.sh`:

```bash
cd Projeto-05-VulnScanner
python3 -m venv .venv
./.venv/bin/pip install -r requirements.txt
```

## 4. Validar a instalação

Execute o verificador local na raiz do repositório:

```bash
./sec-suite.sh verificar
```
