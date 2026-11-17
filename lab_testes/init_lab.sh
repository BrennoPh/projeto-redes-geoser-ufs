#!/bin/bash
set -e

echo "======================================================================"
echo "    INICIALIZANDO LABORATÓRIO DE TESTES: PANGOLIN + GEOSER UFS       "
echo "======================================================================"

# Criar estrutura de diretórios obrigatória
mkdir -p config/pangolin config/gerbil config/traefik/logs config/letsencrypt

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
echo "  -> Painel Web UI do Pangolin:    http://localhost:3002 (ou http://localhost:3000)"
echo "  -> Token Inicial de Setup:       weldpkfgbri19f1nv6mkt7425by10ih8"
echo "  -> Traefik Proxy Reverso:        http://localhost:8088 / https://localhost:8443"
echo "  -> WireGuard Tunnel Gateway:     UDP localhost:51820"
echo "  -> Simulador GeoServer/PostGIS:  http://localhost:8082"
echo "  -> Workstation Simulada (SSH):   ssh -p 2222 pesquisador@localhost (senha: geoser2026)"
echo ""
echo "Para validar a conectividade e tráfego, execute: ./test_connectivity.sh"
echo "======================================================================"
