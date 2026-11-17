#!/bin/bash

echo "======================================================================"
echo "    BATERIA DE TESTES DE CONECTIVIDADE E SERVIÇOS - LAB UFS/GEOSER   "
echo "======================================================================"

PASS_COUNT=0
FAIL_COUNT=0

test_target() {
    local desc="$1"
    local cmd="$2"
    echo -n "Testando $desc... "
    if eval "$cmd" > /dev/null 2>&1; then
        echo -e "\033[0;32m[SUCESSO]\033[0m"
        PASS_COUNT=$((PASS_COUNT + 1))
    else
        echo -e "\033[0;31m[FALHA]\033[0m"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi
}

# 1. Teste do Simulador GeoServer
test_target "Serviço GeoServer/PostGIS (HTTP 8082)" "curl -s -f http://localhost:8082 | grep -q 'GeoServer'"

# 2. Teste do Endpoint WMS do GeoServer
test_target "Endpoint WMS do GeoServer (/geoserver/wms)" "curl -s -f http://localhost:8082/geoserver/wms | grep -q 'WMS_Capabilities'"

# 3. Teste da Porta SSH da Workstation Simulada
test_target "Porta SSH da Workstation GEOSER (TCP 2222)" "nc -z -w 3 localhost 2222 2>/dev/null || timeout 2 bash -c '</dev/tcp/localhost/2222'"

# 4. Teste da Interface Web e API do Pangolin Core
test_target "Pangolin Dashboard & API (Portas 3002/3001)" "curl -s -f http://localhost:3002 || curl -s -f http://localhost:3001/api/v1/"

# 5. Teste do Proxy Reverso Traefik
test_target "Traefik Reverse Proxy (HTTP 8088)" "curl -s -o /dev/null -w '%{http_code}' http://localhost:8088"

echo "======================================================================"
echo "Testes Concluídos: $PASS_COUNT Aprovados, $FAIL_COUNT Falhas."
echo "======================================================================"
