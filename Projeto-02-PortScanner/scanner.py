import argparse
import socket
import sys
from datetime import datetime

PORTAS_COMUNS = [21, 22, 23, 25, 53, 80, 110, 139, 443, 445, 3306, 8080]


def escanear_alvo(alvo, portas, timeout=0.5):
    print("-" * 50)
    print(f"Alvo: {alvo}")
    print(f"Início: {datetime.now()}")
    print("-" * 50)

    portas_abertas = []

    try:
        ip_alvo = socket.gethostbyname(alvo)
        print(f"IP resolvido: {ip_alvo}\n")

        for porta in portas:
            print(f"Verificando porta {porta}...", end="\r")

            with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
                s.settimeout(timeout)
                resultado = s.connect_ex((ip_alvo, porta))

                if resultado == 0:
                    servico = obter_servico(porta)
                    portas_abertas.append((porta, servico))
                    print(" " * 30, end="\r")
                    print(f"[OPEN] Porta {porta}: {servico}")

    except KeyboardInterrupt:
        print("\n[!] Escaneamento interrompido pelo usuário.")
        sys.exit(130)
    except socket.gaierror:
        print("\n[!] Erro: Nome do host não pôde ser resolvido.")
        sys.exit(1)
    except OSError:
        print("\n[!] Erro: Não foi possível conectar ao servidor.")
        sys.exit(1)

    print("-" * 50)
    print("Escaneamento finalizado.")
    return portas_abertas


def obter_servico(porta):
    try:
        return socket.getservbyport(porta)
    except OSError:
        return "Desconhecido"


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Network Port Scanner (TCP)")
    parser.add_argument("-t", "--target", help="IP ou domínio para escanear (ex: scanme.nmap.org)")
    parser.add_argument("--timeout", type=float, default=0.5, help="Timeout por porta em segundos (padrão: 0.5)")
    args = parser.parse_args()

    target = args.target or input("Digite o IP ou domínio para escanear (ex: scanme.nmap.org): ")
    escanear_alvo(target, PORTAS_COMUNS, timeout=args.timeout)