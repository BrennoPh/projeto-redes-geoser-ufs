# Projeto Executivo de Redes - GEOSER / UFS
## Laboratório de Redes de Computadores (LRC - 2026.2) | Edital FEST 011/2025

Este repositório contém o **Projeto Executivo de Infraestrutura de Redes**, o **Estudo de Viabilidade Técnica e Econômica** e o **Ambiente de Testes / Prova de Conceito (PoC)** desenvolvido para o **Grupo de Pesquisa em Geoprocessamento da UFS (GEOSER)**, aplicando o gateway tunelado Zero-Trust **Pangolin** (`fosrl/pangolin`).

---

## 🏛️ Contexto e Escopo do Projeto

* **Instituição:** Universidade Federal de Sergipe (UFS) - Campus São Cristóvão
* **Beneficiário:** Grupo de Pesquisa GEOSER (Geoprocessamento, Sensoriamento Remoto e SIG)
* **Topologia Física (2 Prédios / 97 Pontos Cat.6):**
  * **CT-09 (Sala 101):** Prédio de Engenharia Química / Alimentos. Acomoda o **Rack 24U central**, o servidor físico Bare-Metal do Pangolin Gateway e o servidor de banco de dados espacial **GeoServer & PostGIS** (49 pontos Cat.6).
  * **CT-12 (Sala 201):** Prédio de Engenharia de Materiais. Acomoda **48 Workstations** de alto desempenho para processamento de imagens de satélite e modelagem ambiental (48 pontos Cat.6).
  * **Backbone Inter-Prédios:** Enlace de fibra óptica monomodo de 220 metros interligando os switches de distribuição a 10 Gbps.
* **Segurança e Acesso:** Acesso remoto seguro sem necessidade de abertura de portas no firewall de borda da UFS, utilizando o **Pangolin Gateway** com terminação WireGuard (ChaCha20-Poly1305) e proxy reverso Traefik com TLS 1.3 e autenticação local MFA (TOTP).

---

## 📂 Estrutura do Repositório

```text
.
├── MANUAL_EXECUTIVO.md                         # Manual Executivo comercial da solução (visão gerencial e lista de compras)
├── PROJETO_EXECUTIVO_REDES_GEOSER_PANGOLIN.md  # Documento técnico completo (Escopo, Viabilidade, Requisitos)
├── MAPA_LOGICO_E_CONFIGURACAO_TESTES.md        # Mapa lógico L2/L3, endereçamento IP e plano de testes
├── Projeto-2026-2-EDITAL-SELECAO-PUBLICA-...   # Edital FEST 011/2025 de referência
├── Termo de Referência de Projeto...          # Planta baixa e memorial descritivo CT-12 (Sala 201)
├── T1 Análise de requisitos.pdf               # Questionário de requisitos e demandas do GEOSER
├── README.md                                  # Este arquivo de documentação
└── lab_testes/                                # Ambiente reproduzível em Docker Compose
    ├── docker-compose.yml                     # Orquestração do Core, Gerbil, Traefik, Workstation e GeoServer
    ├── init_lab.sh                            # Script de inicialização automatizada do laboratório
    ├── test_connectivity.sh                   # Bateria de testes de conectividade e validação
    ├── config/                                # Configurações do Pangolin, Traefik e Gerbil (WireGuard)
    ├── geoserver_mock/                        # Mock do GeoServer com visualizador WebGIS interativo e GeoJSON
    └── workstation_mock/                      # Container Alpine Linux com OpenSSH simulando a Workstation WS-01
```

---

## 🚀 Como Executar o Laboratório de Testes (PoC)

### Pré-requisitos
* Docker Engine 24+ e Docker Compose v2+ instalados.

### 1. Iniciar os Serviços
```bash
cd lab_testes
docker compose up -d
```

### 2. Rodar a Bateria de Testes Automatizada
```bash
./test_connectivity.sh
```
*Executa 5 testes de verificação de portas, HTTP, WMS, SSH e proxy reverso.*

### 3. Acessar os Serviços
* **Dashboard do Pangolin:** [http://localhost:3002](http://localhost:3002) *(Admin: `admin@geoserver.ufs.br` | `@Admin123`)*
* **GeoServer & Visualizador WebGIS:** [http://localhost:8082](http://localhost:8082) *(ou via proxy: `https://geoserver.localhost`)*
* **Workstation SSH Web Terminal:** `https://ssh.localhost` *(Usuário: `pesquisador` | Senha: `geoser2026`)*
* **Acesso SSH Direto:** `ssh -p 2222 pesquisador@localhost`

---

## 🗺️ Integração com QGIS

O laboratório disponibiliza camadas no formato padrão **GeoJSON (EPSG:4674 - SIRGAS 2000)** prontas para consumo no **QGIS** ou **ArcGIS**:
* **URL da Camada de Infraestrutura:** `http://localhost:8082/geoserver/layers/ufs_infraestrutura.geojson`
* **Como adicionar no QGIS:** `Camada` ➔ `Adicionar Camada Vetorial` ➔ `Protocolo: HTTPS` ➔ Cole a URL acima.

---

## 📜 Licença e Autoria
Desenvolvido por **Brenno Phelipe Silva dos Santos** para a disciplina de **Laboratório de Redes de Computadores (LRC)** - Universidade Federal de Sergipe (UFS).
