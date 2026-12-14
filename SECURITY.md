# Política de Segurança

## Aviso de Uso Ético e Escopo

Todas as ferramentas deste repositório foram desenvolvidas **exclusivamente para fins educacionais, pesquisa de segurança e auditorias devidamente autorizadas**.

- Nunca execute scanners de portas, scanners web, sniffers ou detectores de rede em sistemas ou redes sem autorização expressa e documentada.
- O autor não se responsabiliza por uso indevido das ferramentas disponibilizadas.

## Versões Suportadas

| Versão | Suporte a correções de segurança |
| :--- | :--- |
| `main` (última versão) | Sim |
| Versões anteriores | Não |

## Como Reportar uma Vulnerabilidade

Se você identificar uma vulnerabilidade de segurança em qualquer script deste repositório:

1. **Não abra uma issue pública** com detalhes exploráveis.
2. Utilize o recurso **Private Vulnerability Reporting** na aba **Security** do repositório no GitHub (`https://github.com/Johnzitos/Projetos-Seguranca/security/advisories/new`).
3. Inclua no relato:
   - Projeto e arquivo afetados;
   - Passos claros para reprodução;
   - Impacto estimado e, se possível, sugestão de mitigação.

O prazo estimado para confirmação inicial é de até 7 dias corridos.

## Dados do Usuário, Logs e Privacidade

Algumas ferramentas geram arquivos locais que podem conter informações sensíveis (teclas digitadas, tráfego de rede, URLs auditadas ou chaves criptográficas). Esses arquivos são ignorados pelo `.gitignore` e **nunca devem ser versionados**.

| Projeto | Arquivo gerado (padrão) | Formato | Conteúdo sensível potencial |
| :--- | :--- | :--- | :--- |
| Projeto 03 (Keylogger) | `keylog_linux.txt` / `keylog_windows.txt` | Texto plano (log) | Teclas pressionadas pelo usuário |
| Projeto 04 (Sniffer) | `network_audit.log` | Texto plano (log) | Consultas DNS, URLs HTTP, SNI e alertas |
| Projeto 05 (VulnScanner) | `scan_report_<domínio>.html` | HTML | Endpoints e achados do alvo auditado |
| Projeto 08 (IntegrityGuard) | `*.pem`, `*.key`, `*.sig`, `*.enc` | Binário / PEM | Chaves RSA/Fernet e documentos cifrados |
| Projeto 09 (SentinelaDoS) | `dos_security_events.log` | Texto plano (log) | IPs de origem e eventos de rede |

### Como remover dados gerados localmente

Você pode remover todos os logs e relatórios temporários com confirmação interativa executando:

```bash
./sec-suite.sh limpar
```

Para remoção segura de chaves privadas (`*.pem`, `*.key`) ou logs sensíveis em disco Linux, remova os arquivos manualmente ou utilize `shred -u <arquivo>` quando aplicável ao sistema de arquivos.
