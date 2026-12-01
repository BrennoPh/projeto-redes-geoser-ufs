#!/bin/bash
set -e

echo "======================================================================"
echo "    INICIALIZANDO LABORATÓRIO IaC: PANGOLIN + GEOSER UFS (CT-09/12)  "
echo "======================================================================"

# Garantir execução dentro do diretório iac/
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Criar estrutura de diretórios obrigatória
mkdir -p config/pangolin/db config/pangolin/logs config/pangolin/letsencrypt config/gerbil config/traefik/logs config/letsencrypt

chmod -R 777 config/traefik/logs config/letsencrypt 2>/dev/null || true

echo "[+] Subindo a stack de contêineres com Docker Compose..."
docker compose up -d --build

echo ""
echo "======================================================================"
echo "    STATUS DOS SERVIÇOS DO LABORATÓRIO                               "
echo "======================================================================"
docker compose ps

echo ""
echo "[*] Endpoints do Ambiente de Testes:"
echo "  -> Painel Web UI (Pangolin):     http://localhost:3002"
echo "  -> API Backend / Interna:        http://localhost:3000 / http://localhost:3001"
echo "  -> Proxy Reverso Traefik:        http://localhost (80) / https://localhost (443)"
echo "  -> WireGuard Tunnel Gateway:     UDP localhost:51820 (e 21820)"
echo "  -> WebGIS / Processamentos:      http://localhost:8082 (ou https://geoserver.localhost)"
echo "  -> Workstation Gráfica (XFCE):   http://localhost:6080 (ou https://desktop.localhost)"
echo "  -> Workstation WebSSH:           https://ssh.localhost"
echo "  -> Workstation SSH Direto:       ssh -p 2222 pesquisador@localhost (senha: geoser2026)"
echo ""
echo "Para validar a conectividade e o Zero-Trust, execute: ./test_connectivity.sh"
echo "======================================================================"
