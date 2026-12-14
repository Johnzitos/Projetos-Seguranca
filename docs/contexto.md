# Contexto do Projeto

## Visão Geral

O repositório **Projetos-Seguranca** reúne um portfólio público de ferramentas práticas de Segurança da Informação desenvolvidas em **Python 3** e orquestradas por uma camada de automação em **Bash**. O conjunto cobre disciplinas complementares de **Blue Team** (defesa, monitoramento, forense e conformidade) e **Red Team** (reconhecimento e análise de superfície de ataque).

## Motivação

Estudar segurança apenas de forma teórica cria lacunas sobre como protocolos de rede, subsistemas do kernel Linux e algoritmos criptográficos se comportam na prática. Cada diretório (`Projeto-01` a `Projeto-09`) isola um conceito específico:

- **GRC e Compliance (Projeto 01):** tradução de políticas de senha em regras de validação e entropia de Shannon.
- **Redes e Reconhecimento (Projetos 02, 04 e 09):** sockets TCP nativos, inspeção passiva (DNS, HTTP, TLS/SNI) e detecção de anomalias volumétricas/SYN Flood.
- **Internals de SO e Endpoints (Projeto 03):** leitura de eventos de entrada no Linux (`/dev/input/`) e hooks de teclado no Windows.
- **Segurança Web (Projeto 05):** auditoria dinâmica (DAST) de cabeçalhos, arquivos expostos e formulários.
- **Forense Digital (Projeto 06):** análise de *Magic Bytes* para identificar falsificação de extensão (*Extension Spoofing*).
- **Criptografia e Criptoanálise (Projetos 07 e 08):** análise de frequência estatística em PT-BR e criptografia híbrida (RSA-2048 + Fernet/AES + assinatura RSA-PSS).

## Escopo Ético

Todas as ferramentas existem para estudo, laboratório controlado e auditorias com autorização explícita. Consulte [SECURITY.md](../SECURITY.md) para diretrizes de uso responsável e gestão de dados gerados.
