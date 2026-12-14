#!/usr/bin/env bash
# ==============================================================================
# Arquivo: lib/common.sh
# Descrição: Biblioteca de funções reutilizáveis para scripts Bash do
#            repositório Projetos-Seguranca (logs, validações e confirmações).
# Uso: Deve ser importada com `source` por outros scripts (não executar direto).
# Dependências: bash (>= 4.0)
# Variáveis de ambiente:
#   SEC_SUITE_DEBUG  - Se "1", exibe mensagens de depuração (padrão: "0")
#   NO_COLOR         - Se definido, desativa cores ANSI na saída
# Códigos de saída:
#   0 - Sucesso
#   1 - Erro genérico / dependência ausente / validação falhou
# ==============================================================================

set -Eeuo pipefail

# Evita recarregamento duplo da biblioteca
if [[ -n "${_SEC_SUITE_COMMON_LOADED:-}" ]]; then
  return 0
fi
readonly _SEC_SUITE_COMMON_LOADED=1

# Definição de cores (desativadas se NO_COLOR estiver definido ou sem TTY)
if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  readonly _COR_AZUL=$'\033[0;34m'
  readonly _COR_AMARELO=$'\033[0;33m'
  readonly _COR_VERMELHO=$'\033[0;31m'
  readonly _COR_VERDE=$'\033[0;32m'
  readonly _COR_RESET=$'\033[0m'
else
  readonly _COR_AZUL=""
  readonly _COR_AMARELO=""
  readonly _COR_VERMELHO=""
  readonly _COR_VERDE=""
  readonly _COR_RESET=""
fi

info() {
  local mensagem="${1:-}"
  printf '%s[INFO]%s %s\n' "${_COR_AZUL}" "${_COR_RESET}" "${mensagem}"
}

sucesso() {
  local mensagem="${1:-}"
  printf '%s[OK]%s %s\n' "${_COR_VERDE}" "${_COR_RESET}" "${mensagem}"
}

aviso() {
  local mensagem="${1:-}"
  printf '%s[AVISO]%s %s\n' "${_COR_AMARELO}" "${_COR_RESET}" "${mensagem}" >&2
}

erro() {
  local mensagem="${1:-}"
  printf '%s[ERRO]%s %s\n' "${_COR_VERMELHO}" "${_COR_RESET}" "${mensagem}" >&2
}

debug() {
  local mensagem="${1:-}"
  if [[ "${SEC_SUITE_DEBUG:-0}" == "1" ]]; then
    printf '[DEBUG] %s\n' "${mensagem}" >&2
  fi
}

verificar_dependencia() {
  local comando="${1:?Nome do comando é obrigatório}"
  local dica="${2:-Instale o pacote correspondente antes de continuar.}"

  if ! command -v "${comando}" >/dev/null 2>&1; then
    erro "Dependência obrigatória ausente: '${comando}'. ${dica}"
    return 1
  fi
  debug "Dependência encontrada: ${comando}"
  return 0
}

confirmar_acao() {
  local pergunta="${1:?Pergunta de confirmação é obrigatória}"
  local resposta=""

  if [[ "${SEC_SUITE_ASSUMIR_SIM:-0}" == "1" ]]; then
    return 0
  fi

  if [[ ! -t 0 ]]; then
    erro "Confirmação necessária em modo não interativo. Use --sim para confirmar."
    return 1
  fi

  printf '%s [s/N]: ' "${pergunta}" >&2
  IFS= read -r resposta || return 1

  case "${resposta}" in
    s|S|sim|SIM)
      return 0
      ;;
    *)
      aviso "Operação cancelada pelo usuário."
      return 1
      ;;
  esac
}

resolver_diretorio_projeto() {
  local raiz="${1:?Diretório raiz é obrigatório}"
  local identificador="${2:?Identificador do projeto é obrigatório}"
  local candidato=""

  case "${identificador}" in
    01|1|Projeto-01-Auditor-Senha)
      candidato="Projeto-01-Auditor-Senha"
      ;;
    02|2|Projeto-02-PortScanner)
      candidato="Projeto-02-PortScanner"
      ;;
    03|3|Projeto-03-Keylogger)
      candidato="Projeto-03-Keylogger"
      ;;
    04|4|Projeto-04-Sniffer)
      candidato="Projeto-04-Sniffer"
      ;;
    05|5|Projeto-05-VulnScanner)
      candidato="Projeto-05-VulnScanner"
      ;;
    06|6|Projeto-06-FileSigScanner)
      candidato="Projeto-06-FileSigScanner"
      ;;
    07|7|Projeto-07-CaesarBreaker)
      candidato="Projeto-07-CaesarBreaker"
      ;;
    08|8|Projeto-08-IntegrityGuard)
      candidato="Projeto-08-IntegrityGuard"
      ;;
    09|9|Projeto-09-SentinelaDoS)
      candidato="Projeto-09-SentinelaDoS"
      ;;
    *)
      erro "Projeto desconhecido: '${identificador}'. Use 'listar' para ver os IDs válidos (01 a 09)."
      return 1
      ;;
  esac

  if [[ ! -d "${raiz}/${candidato}" ]]; then
    erro "Diretório do projeto não encontrado: ${raiz}/${candidato}"
    return 1
  fi

  printf '%s\n' "${raiz}/${candidato}"
}
