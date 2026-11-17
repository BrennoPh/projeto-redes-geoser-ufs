# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES
### MAPA LÓGICO DE REDE E GUIA DE CONFIGURAÇÃO DE TESTES
**Solução de Acesso Remoto Seguro Pangolin para o Grupo GEOSER**

---

| Informação | Detalhe |
| :--- | :--- |
| **Responsável Técnico** | Brenno Phelipe Silva dos Santos |
| **Projeto** | Laboratórios de Geoprocessamento – Prédios CT-09 (Sala 101) e CT-12 (Sala 201) |
| **Arquitetura Lógica** | Segmentação por VLANs (IEEE 802.1Q), Roteamento L3 Inter-VLAN e Zero-Trust Gateway |
| **Software de Acesso** | Pangolin Gateway (`fosrl/pangolin`), Gerbil (`fosrl/gerbil`) e Traefik v3 |
| **Ambiente de Testes** | Laboratório de Simulação Multi-Container isolado via Docker Compose |

---

## 1. MAPA LÓGICO DE REDE

### 1.1. Topologia Lógica e Segmentação em VLANs
A rede dos laboratórios dos prédios CT-09 e CT-12 é estruturada sob uma topologia hierárquica estrela com segmentação lógica rigorosa em **5 VLANs independentes**, evitando domínios de broadcast amplos e impedindo o acesso não autorizado entre ambientes de ensino, pesquisa e servidores de infraestrutura.

```mermaid
flowchart TD
    subgraph WAN_Borda["Perímetro Externo / Backbone UFS"]
        Internet(("Internet Externa\n(Pesquisador em Casa / Campo)"))
        RoteadorCore["Roteador Core UFS / Borda L3\nIP: 10.0.0.1 / RNP Link"]
    end

    subgraph SwitchL3["Switch Core / Distribuição L3 (CT-09)"]
        SVI10["SVI VLAN 10 (192.168.10.1)"]
        SVI20["SVI VLAN 20 (192.168.20.1)"]
        SVI30["SVI VLAN 30 (192.168.30.1)"]
        SVI40["SVI VLAN 40 (192.168.40.1)"]
    end

    subgraph VLAN20_Net["VLAN 20: SERVIDORES & DADOS ESPACIAIS (192.168.20.0/24)"]
        PangolinServer["Servidor Bare-Metal 1U: Pangolin Gateway\nIP: 192.168.20.10"]
        PostGIS_GeoSrv["Servidor 2U: GeoServer / PostGIS\nIP: 192.168.20.20"]
    end

    subgraph VLAN10_Net["VLAN 10: GERÊNCIA & OOBM (192.168.10.0/24)"]
        SW_CT09_Mgmt["Switch CT-09 Mgmt: 192.168.10.2"]
        SW_CT12_Mgmt["Switch CT-12 Mgmt: 192.168.10.3"]
        PDU_UPS["PDUs e Nobreaks: 192.168.10.10-20"]
    end

    subgraph VLAN30_Net["VLAN 30: LAB CT-09 SALA 101 (192.168.30.0/24)"]
        WS_09["Workstations Pesquisa Avançada\nIPs: 192.168.30.11 a 192.168.30.59"]
    end

    subgraph VLAN40_Net["VLAN 40: LAB CT-12 SALA 201 (192.168.40.0/24)"]
        WS_12["48 Workstations Treinamento / Alunos\nIPs: 192.168.40.11 a 192.168.40.58"]
    end

    subgraph VLAN99_Net["VLAN 99: TÚNEIS VIRTUAIS WIREGUARD (10.88.0.0/16)"]
        VirtualPeers["Clientes Remotos Conectados via WireGuard"]
    end

    Internet == "HTTPS (443) / UDP (51820)" ==> RoteadorCore
    RoteadorCore ==> SVI20
    SVI20 --- PangolinServer
    SVI20 --- PostGIS_GeoSrv
    SVI10 --- SW_CT09_Mgmt
    SVI10 --- SW_CT12_Mgmt
    SVI10 --- PDU_UPS
    SVI30 --- WS_09
    SVI40 --- WS_12
    PangolinServer -. "Encapsulamento WireGuard" .- VirtualPeers
```

### 1.2. Tabela de Endereçamento IP e Alocação de Sub-redes

| VLAN ID | Nome da Rede | CIDR / Máscara | Faixa de Endereços Úteis | Gateway (SVI) | Dispositivos Atribuídos |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **10** | `VLAN_GERENCIA` | `192.168.10.0/24` (`255.255.255.0`) | `192.168.10.2` a `192.168.10.254` | `192.168.10.1` | Gerência Out-of-band dos switches, placas iDRAC/iLO dos servidores, nobreaks e réguas inteligentes. |
| **20** | `VLAN_SERVIDORES`| `192.168.20.0/24` (`255.255.255.0`) | `192.168.20.2` a `192.168.20.254` | `192.168.20.1` | Servidor Bare-Metal Pangolin Gateway (`.10`), Servidor GeoServer/PostGIS (`.20`), Storage NAS/NFS (`.30`). |
| **30** | `VLAN_LAB_CT09`  | `192.168.30.0/24` (`255.255.255.0`) | `192.168.30.2` a `192.168.30.254` | `192.168.30.1` | Workstations de desenvolvimento e pesquisa avançada da Sala 101 (CT-09). |
| **40** | `VLAN_LAB_CT12`  | `192.168.40.0/24` (`255.255.255.0`) | `192.168.40.2` a `192.168.40.254` | `192.168.40.1` | 48 postos de trabalho da Sala 201 (CT-12: 47 alunos + 1 docente). |
| **99** | `VLAN_WIREGUARD` | `10.88.0.0/16` (`255.255.0.0`)     | `10.88.0.2` a `10.88.255.254`     | `10.88.0.1` | Pool dinâmico de endereços virtuais atribuídos aos clientes remotos autenticados pelo Pangolin. |

---

### 1.3. Matriz de Roteamento e Regras de Firewall (ACLs)

Para manter o princípio do menor privilégio (*Least Privilege*), o tráfego entre VLANs é inspecionado e filtrado pelas seguintes listas de controle de acesso (ACLs):

| Regra | Origem | Destino | Protocolo / Porta | Ação | Justificativa Técnica |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **ACL-01** | `VLAN_WIREGUARD` (Clientes) | `192.168.20.10` (Pangolin) | TCP 80, 443 / UDP 51820 | **PERMIT** | Estabelecimento do túnel seguro e interface do proxy reverso. |
| **ACL-02** | `192.168.20.10` (Pangolin) | `VLAN_LAB_CT09` e `CT12` | TCP 3389 (RDP), 5900 (VNC), 22 (SSH) | **PERMIT** | Encaminhamento do streaming de tela e terminal para as workstations locais. |
| **ACL-03** | `192.168.20.10` (Pangolin) | `192.168.20.20` (GeoServer) | TCP 8080 (HTTP), 5432 (PostGIS) | **PERMIT** | Publicação segura de mapas web e acesso a catálogo de camadas espaciais. |
| **ACL-04** | `VLAN_LAB_CT09` e `CT12` | `192.168.20.20` (GeoServer) | TCP 5432 (PostGIS), 8080 (WMS/WFS) | **PERMIT** | Workstations acessam o banco e repositório local de imagens em velocidade gigabit. |
| **ACL-05** | `VLAN_WIREGUARD` (Clientes) | Qualquer outro IP interno | Qualquer | **DENY** | Clientes remotos NÃO falam diretamente com as máquinas da LAN; apenas via proxy Pangolin. |
| **ACL-06** | `VLAN_LAB_CT12` (Alunos) | `VLAN_GERENCIA` (VLAN 10) | Qualquer | **DENY** | Estações de alunos não têm permissão para acessar interfaces de gerência dos switches e PDUs. |
| **ACL-07** | Qualquer | `VLAN_GERENCIA` (VLAN 10) | TCP 22 (SSH), 443 (HTTPS) | **PERMIT (Restrito)** | Permitido exclusivamente a partir do IP do administrador docente. |

---

### 1.4. Fluxo de Autenticação Local com MFA e Estabelecimento de Sessão

```mermaid
sequenceDiagram
    autonumber
    actor Pesquisador as Pesquisador Remoto (Casa/Campo)
    participant PangolinGW as Servidor Físico Pangolin (Borda)
    participant AuthEngine as Motor de Autenticação Local (Argon2id + TOTP)
    participant Workstation as Workstation GEOSER (Sala 101/201)
    participant PostGIS as Banco Espacial PostGIS (Sala 101)

    Pesquisador->>PangolinGW: Conexão HTTPS na URL do Gateway (Porta 443)
    PangolinGW->>Pesquisador: Solicita Credenciais (Usuário e Senha)
    Pesquisador->>PangolinGW: Envia Usuário e Senha
    PangolinGW->>AuthEngine: Valida hash Argon2id no banco local
    AuthEngine-->>PangolinGW: Senha Válida -> Dispara Desafio MFA
    PangolinGW->>Pesquisador: Solicita Token TOTP de 6 dígitos
    Pesquisador->>PangolinGW: Envia Token (ex.: 742918 via app Aegis/Google Auth)
    PangolinGW->>AuthEngine: Verifica token temporal RFC 6238
    AuthEngine-->>PangolinGW: Token Confirmado e Válido

    Note over PangolinGW,Pesquisador: Estabelece Túnel Criptografado WireGuard
    PangolinGW->>Workstation: Inicia Sessão RDP/VNC Interna (Porta 3389 / 5900)
    Workstation-->>PangolinGW: Fluxo Gráfico de Tela (H.264 / RFB)
    PangolinGW-->>Pesquisador: Streaming de Tela Interativo via Web Browser (Zero-Client)

    Note over Pesquisador,Workstation: Pesquisador opera o QGIS remotamente
    Workstation->>PostGIS: Consulta SQL Espacial Massiva (Local LAN - 1 Gbps)
    PostGIS-->>Workstation: Retorna 50 GB de dados raster localmente
    Workstation-->>PangolinGW: Renderiza no monitor local da estação
    PangolinGW-->>Pesquisador: Envia apenas o frame de vídeo atualizado (3 Mbps na WAN)
```

---

## 2. GUIA DE CONFIGURAÇÃO DO AMBIENTE DE TESTES (DOCKER COMPOSE)

Para homologar a solução antes da montagem física final nos prédios CT-09 e CT-12, foi estruturado um ambiente completo de testes em contêineres Docker reproduzindo fielmente:
1. O **Servidor Pangolin Core** (Painel de controle, RBAC local, autenticação e MFA).
2. O **Módulo Gerbil** (Gateway tunelado WireGuard de alta performance).
3. O **Proxy Reverso Traefik** (Terminação TLS e roteamento de rotas).
4. Um **Servidor Mock do GeoServer/PostGIS** (Simulando o repositório de dados espaciais).
5. Uma **Workstation Linux Desktop Simulada** (Acessível via VNC/Web e SSH para teste de streaming gráfico).

### 2.1. Estrutura de Diretórios do Laboratório de Testes

```text
lab_testes/
├── config/
│   ├── letsencrypt/             # Armazenamento de certificados SSL/TLS
│   ├── traefik/
│   │   ├── traefik_config.yml   # Configuração estática do Traefik v3
│   │   └── logs/                # Logs de acesso e depuração
│   └── gerbil/                  # Chaves criptográficas do WireGuard
├── geoserver_mock/              # Simulação de serviço de mapas e banco espacial
│   └── nginx.conf
├── workstation_mock/            # Container simulando a Workstation de Geoprocessamento
│   └── Dockerfile
├── docker-compose.yml           # Definição multi-serviço e multi-rede
├── init_lab.sh                  # Script de inicialização e permissões
└── test_connectivity.sh         # Script automatizado de validação de rede
```

---

### 2.2. Arquivo de Composição: `docker-compose.yml`

```yaml
version: "3.8"

networks:
  # Rede WAN simulando a internet externa
  wan_net:
    driver: bridge
    ipam:
      config:
        - subnet: 172.20.0.0/16
  # Rede interna simulando a VLAN 20 (Servidores)
  vlan20_servers:
    driver: bridge
    ipam:
      config:
        - subnet: 192.168.20.0/24
  # Rede interna simulando a VLAN 40 (Workstations do Laboratório)
  vlan40_workstations:
    driver: bridge
    ipam:
      config:
        - subnet: 192.168.40.0/24

services:
  # -------------------------------------------------------------------------
  # 1. PANGOLIN CORE: Painel de Controle, RBAC e Autenticação Local com MFA
  # -------------------------------------------------------------------------
  pangolin:
    image: docker.io/fosrl/pangolin:latest
    container_name: pangolin_core
    restart: unless-stopped
    networks:
      vlan20_servers:
        ipv4_address: 192.168.20.10
    volumes:
      - ./config/pangolin:/app/config
    environment:
      - TZ=America/Maceio
      - BASE_URL=http://localhost:3000
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:3001/api/v1/"]
      interval: 10s
      timeout: 5s
      retries: 10

  # -------------------------------------------------------------------------
  # 2. GERBIL: Gateway WireGuard Tunelado
  # -------------------------------------------------------------------------
  gerbil:
    image: docker.io/fosrl/gerbil:latest
    container_name: pangolin_gerbil
    restart: unless-stopped
    depends_on:
      pangolin:
        condition: service_healthy
    networks:
      wan_net:
        ipv4_address: 172.20.0.2
      vlan20_servers:
        ipv4_address: 192.168.20.11
    command:
      - --reachableAt=http://192.168.20.11:3004
      - --generateAndSaveKeyTo=/var/config/key
      - --remoteConfig=http://192.168.20.10:3001/api/v1/
    volumes:
      - ./config/gerbil:/var/config
    cap_add:
      - NET_ADMIN
      - SYS_MODULE
    ports:
      - "51820:51820/udp"
      - "21820:21820/udp"
      - "8443:443"
      - "8080:80"

  # -------------------------------------------------------------------------
  # 3. TRAEFIK: Proxy Reverso e Terminação SSL/TLS
  # -------------------------------------------------------------------------
  traefik:
    image: docker.io/traefik:v3.6
    container_name: pangolin_traefik
    restart: unless-stopped
    network_mode: service:gerbil
    depends_on:
      pangolin:
        condition: service_healthy
    command:
      - --configFile=/etc/traefik/traefik_config.yml
    volumes:
      - ./config/traefik:/etc/traefik:ro
      - ./config/letsencrypt:/letsencrypt
      - ./config/traefik/logs:/var/log/traefik

  # -------------------------------------------------------------------------
  # 4. SIMULADOR DO GEOSERVER / POSTGIS (VLAN 20)
  # -------------------------------------------------------------------------
  geoserver_mock:
    image: nginx:alpine
    container_name: geoserver_mock
    restart: unless-stopped
    networks:
      vlan20_servers:
        ipv4_address: 192.168.20.20
    volumes:
      - ./geoserver_mock/nginx.conf:/etc/nginx/conf.d/default.conf:ro
    ports:
      - "8081:80"

  # -------------------------------------------------------------------------
  # 5. WORKSTATION DE GEOPROCESSAMENTO SIMULADA (VLAN 40)
  # -------------------------------------------------------------------------
  workstation_mock:
    build:
      context: ./workstation_mock
    container_name: workstation_sala201_ws01
    restart: unless-stopped
    networks:
      vlan40_workstations:
        ipv4_address: 192.168.40.11
      vlan20_servers:
        ipv4_address: 192.168.20.50
    ports:
      - "33890:3389"  # RDP
      - "2222:22"     # SSH
```

---

### 2.3. Roteiro Passo a Passo de Execução dos Testes

#### Passo 1: Inicialização do Laboratório
Execute o script de automação para criar as permissões de diretórios e subir os contêineres:
```bash
cd lab_testes
chmod +x init_lab.sh test_connectivity.sh
./init_lab.sh
```

#### Passo 2: Acesso ao Painel e Ativação do MFA Local
1. Abra o navegador em `http://localhost:3002` (Web UI do Pangolin Dashboard).
2. Na tela de configuração inicial (`/auth/initial-setup`), insira o **Token de Setup**:
   ```text
   weldpkfgbri19f1nv6mkt7425by10ih8
   ```
3. Cadastre a conta do primeiro usuário administrador (`admin@geoserver.ufs.br`).
4. Acesse as opções de segurança da conta (**Security & MFA**):
   * O sistema gerará o QR-Code para pareamento do token TOTP.
   * Escaneie com seu aplicativo autenticador no smartphone (ex.: Google Authenticator, Aegis, 2FAS).
   * Insira o código dinâmico de 6 dígitos gerado pelo celular para confirmar a ativação do MFA obrigatório.
   * A partir deste momento, nenhum login remoto será aceito sem a validação do duplo fator.

#### Passo 3: Criação de Regra de Proxy Reverso para a Workstation
1. No painel do Pangolin, vá em **Resources -> Add Resource**:
   * **Nome**: `Workstation 01 - Laboratório CT-12 (Sala 201)`
   * **Endereço Interno**: `192.168.40.11:3389` (Protocolo RDP) e `192.168.40.11:22` (SSH)
   * **Regra de Acesso (RBAC)**: Grupo `Pesquisadores_GEOSER`
2. Teste o acesso simulando um usuário remoto conectado fora da LAN:
   * O Pangolin abre o cliente RDP/SSH diretamente na janela do navegador web, validando o streaming interativo sem necessidade de portas abertas no roteador.

#### Passo 4: Execução do Teste de Conectividade e Latência
Execute o script automatizado de verificação de rede:
```bash
./test_connectivity.sh
```
O script testará:
* Handshake do túnel UDP 51820.
* Isolamento entre a rede WAN e a VLAN interna de Workstations.
* Latência RTT dos pacotes (meta: $< 10\text{ ms}$ no ambiente de simulação local).
