#!/usr/bin/env bash
# ==============================================================================
# Arquivo: sec-suite.sh
# Descrição: Ponto de entrada CLI em Bash para gerenciar o portfólio
#            Projetos-Seguranca: listar projetos, instalar dependências em
#            ambientes virtuais isolados, rodar verificações de qualidade/testes
#            e limpar artefatos/logs temporários com confirmação explícita.
#
# Uso:
#   ./sec-suite.sh listar
#   ./sec-suite.sh instalar <01..09|todos>
#   ./sec-suite.sh verificar
#   ./sec-suite.sh limpar [--sim]
#   ./sec-suite.sh --help | --version
#
# Dependências:
#   - bash (>= 4.0)
#   - python3 (com módulo venv para o comando 'instalar')
#   - shellcheck (opcional, recomendado para 'verificar')
#   - ruff (opcional, recomendado para 'verificar')
#
# Variáveis de ambiente:
#   SEC_SUITE_ROOT        - Diretório raiz do repositório (padrão: diretório do script)
#   SEC_SUITE_PYTHON      - Binário Python utilizado (padrão: python3)
#   SEC_SUITE_VENV_NOME   - Nome da pasta de venv por projeto (padrão: .venv)
#   SEC_SUITE_DEBUG       - Se "1", ativa logs de depuração (padrão: 0)
#   SEC_SUITE_ASSUMIR_SIM - Se "1", confirma operações destrutivas automaticamente
#
# Códigos de saída:
#   0 - Sucesso
#   1 - Erro de execução ou falha em verificação
#   2 - Erro de uso / argumentos inválidos
# ==============================================================================

set -Eeuo pipefail
IFS=$'\n\t'

readonly VERSAO="1.1.0"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
readonly SCRIPT_DIR
readonly REPO_ROOT="${SEC_SUITE_ROOT:-${SCRIPT_DIR}}"
readonly PYTHON_BIN="${SEC_SUITE_PYTHON:-python3}"
readonly VENV_NOME="${SEC_SUITE_VENV_NOME:-.venv}"

# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

TMP_DIR=""

limpar_temporarios() {
  if [[ -n "${TMP_DIR}" && -d "${TMP_DIR}" ]]; then
    rm -rf -- "${TMP_DIR}"
  fi
}

trap limpar_temporarios EXIT

readonly -a PROJETOS=(
  "01|Projeto-01-Auditor-Senha|GRC / Blue Team|Stdlib|Não"
  "02|Projeto-02-PortScanner|Recon / Red Team|Stdlib|Não"
  "03|Projeto-03-Keylogger|Malware Dev / Red Team|evdev, pynput|Sim (Linux)"
  "04|Projeto-04-Sniffer|Network / Blue Team|scapy|Sim"
  "05|Projeto-05-VulnScanner|WebSec / Red Team|requests, bs4|Não"
  "06|Projeto-06-FileSigScanner|Forensics / Blue Team|Stdlib|Não"
  "07|Projeto-07-CaesarBreaker|Cryptography|Stdlib|Não"
  "08|Projeto-08-IntegrityGuard|Cryptography / AppSec|customtkinter, cryptography|Não"
  "09|Projeto-09-SentinelaDoS|Network / Blue Team|scapy|Sim"
)

exibir_ajuda() {
  cat <<EOF
Projetos-Seguranca CLI (sec-suite.sh) v${VERSAO}

Uso:
  ./sec-suite.sh <comando> [opções]

Comandos:
  listar                     Lista todos os projetos do repositório e seus requisitos.
  instalar <01..09|todos>    Cria/atualiza venv isolado e instala requirements.txt.
  verificar                  Executa checagens de sintaxe e lint (Bash e Python).
  limpar [--sim]             Remove logs e relatórios temporários (pede confirmação).

Opções globais:
  -h, --help                 Exibe esta mensagem de ajuda.
  -v, --version              Exibe a versão do script.

Variáveis de ambiente:
  SEC_SUITE_ROOT             Diretório raiz do repositório (padrão: diretório do script).
  SEC_SUITE_PYTHON           Executável Python (padrão: python3).
  SEC_SUITE_VENV_NOME        Nome do diretório venv (padrão: .venv).
  SEC_SUITE_DEBUG            Ativa logs de depuração quando igual a 1.
EOF
}

comando_listar() {
  local linha="" id="" pasta="" categoria="" deps="" root_req=""

  printf '%-4s %-28s %-24s %-28s %-12s\n' "ID" "PROJETO" "CATEGORIA" "DEPENDÊNCIAS" "ROOT/SUDO"
  printf '%s\n' "----------------------------------------------------------------------------------------------------"

  for linha in "${PROJETOS[@]}"; do
    IFS='|' read -r id pasta categoria deps root_req <<< "${linha}"
    printf '%-4s %-28s %-24s %-28s %-12s\n' "${id}" "${pasta}" "${categoria}" "${deps}" "${root_req}"
  done
}

instalar_projeto_unico() {
  local dir_projeto="${1:?Diretório do projeto é obrigatório}"
  local nome_projeto=""
  local req_file=""
  local venv_dir=""

  nome_projeto="$(basename -- "${dir_projeto}")"
  req_file="${dir_projeto}/requirements.txt"
  venv_dir="${dir_projeto}/${VENV_NOME}"

  if [[ ! -f "${req_file}" ]]; then
    info "${nome_projeto}: usa apenas biblioteca padrão do Python (sem requirements.txt)."
    return 0
  fi

  verificar_dependencia "${PYTHON_BIN}" "Instale o Python 3 antes de continuar."

  if [[ ! -d "${venv_dir}" ]]; then
    info "${nome_projeto}: criando ambiente virtual em ${venv_dir}..."
    "${PYTHON_BIN}" -m venv "${venv_dir}"
  else
    info "${nome_projeto}: reutilizando ambiente virtual existente em ${venv_dir}."
  fi

  info "${nome_projeto}: instalando dependências de ${req_file}..."
  "${venv_dir}/bin/pip" install -r "${req_file}"
  sucesso "${nome_projeto}: dependências instaladas."
}

comando_instalar() {
  local alvo="${1:-}"
  local linha="" id="" dir_projeto=""

  if [[ -z "${alvo}" ]]; then
    erro "Informe o ID do projeto (01..09) ou 'todos'. Exemplo: ./sec-suite.sh instalar 05"
    return 2
  fi

  if [[ "${EUID}" -eq 0 ]]; then
    aviso "Executando como root. Recomenda-se instalar ambientes virtuais como usuário comum."
  fi

  if [[ "${alvo}" == "todos" ]]; then
    for linha in "${PROJETOS[@]}"; do
      IFS='|' read -r id _ _ _ _ <<< "${linha}"
      dir_projeto="$(resolver_diretorio_projeto "${REPO_ROOT}" "${id}")"
      instalar_projeto_unico "${dir_projeto}"
    done
    return 0
  fi

  dir_projeto="$(resolver_diretorio_projeto "${REPO_ROOT}" "${alvo}")"
  instalar_projeto_unico "${dir_projeto}"
}

verificar_bash() {
  local falhas=0
  local -a scripts_bash=()
  local arquivo=""

  while IFS= read -r -d '' arquivo; do
    scripts_bash+=("${arquivo}")
  done < <(find "${REPO_ROOT}" -maxdepth 3 -type f -name '*.sh' \
    -not -path '*/.git/*' \
    -not -path '*/.venv/*' \
    -not -path '*/venv/*' \
    -not -path '*/myenv/*' \
    -print0)

  if [[ "${#scripts_bash[@]}" -eq 0 ]]; then
    aviso "Nenhum script .sh encontrado para verificação."
    return 0
  fi

  info "Verificando sintaxe Bash (bash -n)..."
  for arquivo in "${scripts_bash[@]}"; do
    if ! bash -n "${arquivo}"; then
      erro "Falha de sintaxe em: ${arquivo}"
      falhas=$((falhas + 1))
    fi
  done

  if command -v shellcheck >/dev/null 2>&1; then
    info "Executando ShellCheck (shellcheck -x)..."
    if ! shellcheck -x "${scripts_bash[@]}"; then
      erro "ShellCheck encontrou problemas."
      falhas=$((falhas + 1))
    else
      sucesso "ShellCheck passou sem warnings."
    fi
  else
    aviso "shellcheck não encontrado no PATH; checagem ignorada localmente (executada no CI)."
  fi

  return "${falhas}"
}

verificar_python() {
  local falhas=0
  local -a scripts_py=()
  local arquivo=""

  verificar_dependencia "${PYTHON_BIN}" "Instale o Python 3 para validar os scripts."

  while IFS= read -r -d '' arquivo; do
    scripts_py+=("${arquivo}")
  done < <(find "${REPO_ROOT}" -maxdepth 3 -type f -name '*.py' \
    -not -path '*/.git/*' \
    -not -path '*/.venv/*' \
    -not -path '*/venv/*' \
    -not -path '*/myenv/*' \
    -print0)

  info "Verificando sintaxe Python (py_compile) em ${#scripts_py[@]} arquivos..."
  for arquivo in "${scripts_py[@]}"; do
    if ! "${PYTHON_BIN}" -m py_compile "${arquivo}"; then
      erro "Erro de sintaxe Python em: ${arquivo}"
      falhas=$((falhas + 1))
    fi
  done

  if command -v ruff >/dev/null 2>&1; then
    info "Executando linter Python (ruff check)..."
    if ! ruff check "${scripts_py[@]}"; then
      erro "ruff encontrou problemas."
      falhas=$((falhas + 1))
    else
      sucesso "ruff passou sem erros."
    fi
  else
    aviso "ruff não encontrado no PATH; checagem ignorada localmente (executada no CI)."
  fi

  return "${falhas}"
}

comando_verificar() {
  local total_falhas=0

  TMP_DIR="$(mktemp -d)"
  debug "Diretório temporário criado em ${TMP_DIR}"

  verificar_bash || total_falhas=$((total_falhas + 1))
  verificar_python || total_falhas=$((total_falhas + 1))

  if [[ "${total_falhas}" -gt 0 ]]; then
    erro "Verificação concluída com ${total_falhas} etapa(s) com falha."
    return 1
  fi

  sucesso "Todas as verificações passaram com sucesso."
  return 0
}

comando_limpar() {
  local -a artefatos=()
  local arquivo=""

  while [[ $# -gt 0 ]]; do
    case "$1" in
      --sim|-y)
        export SEC_SUITE_ASSUMIR_SIM=1
        ;;
      *)
        erro "Opção desconhecida para 'limpar': $1"
        return 2
        ;;
    esac
    shift
  done

  while IFS= read -r -d '' arquivo; do
    artefatos+=("${arquivo}")
  done < <(find "${REPO_ROOT}" -maxdepth 3 -type f \
    \( -name '*.log' -o -name 'keylog*.txt' -o -name 'scan_report_*.html' -o -name '*.pyc' \) \
    -not -path '*/.git/*' \
    -not -path '*/.venv/*' \
    -not -path '*/venv/*' \
    -not -path '*/myenv/*' \
    -print0)

  if [[ "${#artefatos[@]}" -eq 0 ]]; then
    info "Nenhum log ou artefato temporário encontrado para remoção."
    return 0
  fi

  aviso "Arquivos encontrados para remoção (${#artefatos[@]}):"
  for arquivo in "${artefatos[@]}"; do
    printf '  - %s\n' "${arquivo}" >&2
  done

  if ! confirmar_acao "Deseja remover permanentemente os arquivos listados acima?"; then
    return 1
  fi

  for arquivo in "${artefatos[@]}"; do
    rm -f -- "${arquivo}"
  done

  sucesso "Removidos ${#artefatos[@]} arquivo(s) temporário(s)/de log."
}

main() {
  local comando="${1:-}"

  if [[ -z "${comando}" ]]; then
    exibir_ajuda
    return 0
  fi

  shift

  case "${comando}" in
    -h|--help|ajuda)
      exibir_ajuda
      ;;
    -v|--version|versao)
      printf 'sec-suite.sh %s\n' "${VERSAO}"
      ;;
    listar)
      comando_listar
      ;;
    instalar)
      comando_instalar "$@"
      ;;
    verificar)
      comando_verificar
      ;;
    limpar)
      comando_limpar "$@"
      ;;
    *)
      erro "Comando desconhecido: '${comando}'. Use --help para ver as opções."
      return 2
      ;;
  esac
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "$@"
fi
