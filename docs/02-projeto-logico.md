# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DEPARTAMENTO DE COMPUTAÇÃO (DCOMP) | DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES (2026.2)
### ENTREGÁVEL 02: PROJETO LÓGICO (LOGICAL DESIGN DOCUMENT)

---

## 1. DIAGRAMA DE ARQUITETURA DE REDE EM TRÊS CAMADAS (MODELO TOP-DOWN)

Seguindo a metodologia **Top-Down Network Design** (Oppenheimer), a infraestrutura lógica dos laboratórios do GEOSER nos prédios **CT-09 (Sala 101)** e **CT-12 (Sala 201)** é estruturada no modelo hierárquico de três camadas (**Core, Distribuição e Acesso**), isolando completamente o tráfego das estações de trabalho da camada de servidores e dos ativos de gerência.

![Diagrama de Arquitetura em Três Camadas](diagramas/diagrama-logico-3-camadas.png)

```mermaid
flowchart TB
    subgraph CORE["CAMADA CORE (NÚCLEO E BORDA INSTITUCIONAL)"]
        RNP["Backbone RNP / PoP-SE (Internet)"]
        CoreFirewall["Roteador Core UFS & Firewall Perimetral<br/>(Sem Port Forwarding / Apenas UDP 51820 & TCP 443)"]
        RNP <==> CoreFirewall
    end

    subgraph DIST["CAMADA DE DISTRIBUIÇÃO (ROTEAMENTO L3 E INTER-VLAN)"]
        SW_Dist_CT09["Switch L3 Core/Distribuição (CT-09)<br/>SVIs: VLAN 10, 20, 30, 40 | ACLs Inter-VLAN"]
        CoreFirewall <== "Uplink 10Gbps SFP+" ==> SW_Dist_CT09
    end

    subgraph ACESSO["CAMADA DE ACESSO (BORDA DOS USUÁRIOS E SERVIDORES)"]
        subgraph ACESSO_CT09["Prédio CT-09 - Sala 101 (49 Pontos Cat.6)"]
            SW_Acc_CT09["Switch Acesso CT-09 (48p GbE PoE+ + SFP+)"]
            Srv_Pangolin["Servidor 1U: Pangolin Gateway<br/>VLAN 20 (192.168.20.10)"]
            Srv_Geo["Servidor 2U: GeoServer / PostGIS<br/>VLAN 20 (192.168.20.20)"]
            WS_CT09["Workstations Pesquisa Avançada<br/>VLAN 30 (192.168.30.0/24)"]
        end

        subgraph ACESSO_CT12["Prédio CT-12 - Sala 201 (48 Pontos Cat.6 | 72,63 m²)"]
            SW_Acc_CT12["Switch Acesso CT-12 (48p GbE PoE+ + SFP+)"]
            WS_CT12["48 Workstations (47 Alunos + 1 Docente)<br/>VLAN 40 (192.168.40.0/24)"]
        end
    end

    SW_Dist_CT09 <== "Trunk 802.1Q (10Gbps)" ==> SW_Acc_CT09
    SW_Dist_CT09 <== "Fibra Monomodo 220m - LACP 20Gbps (2x 10G SFP+)" ==> SW_Acc_CT12

    SW_Acc_CT09 --- Srv_Pangolin
    SW_Acc_CT09 --- Srv_Geo
    SW_Acc_CT09 --- WS_CT09
    SW_Acc_CT12 --- WS_CT12
```

### Papéis de Cada Camada:
1. **Camada Core**: Responsável pelo encaminhamento de alta velocidade com o anel óptico da UFS/RNP e aplicação de políticas de perímetro no firewall institucional (bloqueando conexões diretas às portas internas).
2. **Camada de Distribuição**: Executada pelo Switch L3 principal no CT-09, concentra as interfaces virtuais roteadas (**SVIs**), aplica as **ACLs Inter-VLAN** e agrega os enlaces de fibra óptica de 10 Gbps (LACP 802.3ad) entre o CT-09 e o CT-12.
3. **Camada de Acesso**: Composta pelos switches de 48 portas Gigabit Ethernet PoE+ nos racks das Salas 101 e 201, implementando **Port Security**, **DHCP Snooping**, **BPDU Guard** e atribuição estática de portas às respectivas VLANs de servidores ou usuários.

---

## 2. DIAGRAMA DE SEGURANÇA E FLUXO ZERO-TRUST (PADRÃO OHUB)

A arquitetura aplica o princípio de **Zero-Trust Network Access (ZTNA)**: nenhuma requisição externa entra diretamente na rede interna dos laboratórios. O **Site Connector (`pangolin-cli / newt`)** abre um túnel WireGuard criptografado de saída até o Gateway, e toda requisição HTTP/WebSSH é validada pelo middleware **Badger** antes de ser roteada.

![Diagrama de Segurança e Fluxo Zero-Trust](diagramas/diagrama-fluxo-zero-trust.png)

```mermaid
flowchart LR
    subgraph ZONA_NAO_CONFIAVEL["ZONA NÃO CONFIÁVEL (WAN)"]
        ExtUser["Pesquisador Externo<br/>(Casa / Trabalho de Campo)"]
    end

    subgraph ZONA_DMZ_ZT["BORDA ZERO-TRUST (VLAN 20 - PANGOLIN GATEWAY)"]
        Traefik["Traefik v3.6 Reverse Proxy<br/>(TLS 1.3 - Portas 80/443)"]
        Badger["Middleware Badger<br/>(Validação de Sessão/RBAC)"]
        Core["Pangolin Core<br/>(Auth Argon2id + MFA TOTP)"]
        Gerbil["Gerbil Gateway<br/>(Túnel WireGuard UDP 51820)"]
    end

    subgraph ZONA_INTERNA["REDE INTERNA SEGMENTADA (VLANs LAN)"]
        SiteConn["Site Connector (GEOSER-UFS)<br/>Túnel Reverso de Saída"]
        GeoServer["GeoServer & PostGIS<br/>VLAN 20 (192.168.20.20)"]
        Workstations["Workstations Sala 101 & 201<br/>VLAN 30 / VLAN 40"]
        Mgmt["Switches, PDUs & Nobreaks<br/>VLAN 10 (Bloqueada à WAN)"]
    end

    ExtUser -- "HTTPS (443)" --> Traefik
    Traefik --> Badger
    Badger <-- "Verifica Token + MFA" --> Core
    Badger -- "Autorizado" --> Gerbil
    Gerbil <== "WireGuard ChaCha20-Poly1305" ==> SiteConn
    SiteConn --> GeoServer
    SiteConn --> Workstations
    SiteConn -. "BLOQUEADO (ACL-06)" .-> Mgmt
```

### Fluxo de Autenticação Local com MFA/TOTP e Sessão Remota

```mermaid
sequenceDiagram
    autonumber
    actor Pesquisador as Pesquisador Remoto (Casa/Campo)
    participant Traefik as Traefik + Badger (Borda HTTPS)
    participant Pangolin as Pangolin Core (Argon2id + TOTP)
    participant Gerbil as Gerbil (WireGuard Tunnel)
    participant WS as Workstation GEOSER (CT-12)
    participant PostGIS as GeoServer / PostGIS (CT-09)

    Pesquisador->>Traefik: Acessa https://geoserver.ufs.br ou https://ssh.ufs.br
    Traefik->>Badger: Intercepta requisição HTTP sem cookie válido
    Badger-->>Pesquisador: Redireciona (HTTP 302) para tela de login do Pangolin
    Pesquisador->>Pangolin: Envia usuário e senha local
    Pangolin->>Pangolin: Verifica hash Argon2id e exige desafio MFA (RFC 6238)
    Pesquisador->>Pangolin: Insere código TOTP de 6 dígitos (app celular)
    Pangolin-->>Pesquisador: Emite cookie de sessão assinado e redireciona
    Traefik->>Gerbil: Encaminha tráfego autorizado pelo túnel WireGuard
    Gerbil->>WS: Entrega sessão WebSSH/RDP dentro da VLAN 40
    WS->>PostGIS: Consulta dados raster/vetoriais locais (LAN 1 Gbps/10 Gbps)
    PostGIS-->>WS: Retorna camadas espaciais localmente (sem tráfego WAN)
    WS-->>Pesquisador: Exibe apenas terminal/tela renderizada no navegador (2–6 Mbps)
```

---

## 3. PLANO DE ENDEREÇAMENTO IP (DUAL-STACK IPv4/IPv6) E ALOCAÇÃO DE VLANs

A segmentação utiliza o padrão **IEEE 802.1Q** com **5 VLANs dedicadas**, operando em pilha dupla (**IPv4 privado RFC 1918 + IPv6 ULA RFC 4193** utilizando prefixo institucional interno `fd00:5e::/48`, onde `5e` referencia Sergipe/GEOSER).

### 3.1. Matriz de Sub-redes e VLANs

| VLAN ID | Nome da VLAN | Bloco IPv4 / CIDR | Bloco IPv6 (ULA) | Faixa de Hosts Úteis (IPv4) | Gateway Padrão (SVI v4 / v6) | DHCP / DNS | Finalidade e Isolamento |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **10** | `VLAN_GERENCIA` | `192.168.10.0/24` | `fd00:5e:0:10::/64` | `.2` a `.254` | `192.168.10.1` / `fd00:5e:0:10::1` | Estático | Exclusiva para gerência Out-of-Band de switches, roteadores, iDRAC/iLO, PDUs e nobreaks. |
| **20** | `VLAN_SERVIDORES` | `192.168.20.0/24` | `fd00:5e:0:20::/64` | `.2` a `.254` | `192.168.20.1` / `fd00:5e:0:20::1` | Estático | DMZ interna: Servidor Pangolin Gateway, GeoServer, PostgreSQL/PostGIS e NAS/Storage. |
| **30** | `VLAN_USUARIOS_CT09` | `192.168.30.0/24` | `fd00:5e:0:30::/64` | `.11` a `.250` | `192.168.30.1` / `fd00:5e:0:30::1` | DHCP Reserva MAC | Workstations de pesquisa avançada da Sala 101 (CT-09 — 49 pontos). |
| **40** | `VLAN_USUARIOS_CT12` | `192.168.40.0/24` | `fd00:5e:0:40::/64` | `.11` a `.250` | `192.168.40.1` / `fd00:5e:0:40::1` | DHCP Reserva MAC | 48 Workstations da Sala 201 (CT-12 — 47 estações discentes + 1 docente). |
| **99** | `VLAN_TUNNEL_WG` | `10.88.0.0/16` | `fd00:5e:0:99::/64` | `10.88.0.2` a `.255.254` | `10.88.0.1` / `fd00:5e:0:99::1` | IPAM Gerbil | Pool virtual criptografado para túneis WireGuard do Site Connector e clientes remotos. |

### 3.2. Tabela IPAM de Endereços Reservados (Infraestrutura Crítica)

| IPv4 | IPv6 | VLAN | Hostname | Serviço / Equipamento | Local Físico |
| :--- | :--- | :---: | :--- | :--- | :--- |
| `192.168.10.1` | `fd00:5e:0:10::1` | 10 | `sw-core-ct09.geoser.ufs.br` | SVI Gerência Switch Core L3 | Rack CT-09 (Sala 101) |
| `192.168.10.2` | `fd00:5e:0:10::2` | 10 | `sw-acc-ct09.geoser.ufs.br` | Interface Gerência Switch Acesso CT-09 | Rack CT-09 (Sala 101) |
| `192.168.10.3` | `fd00:5e:0:10::3` | 10 | `sw-acc-ct12.geoser.ufs.br` | Interface Gerência Switch Acesso CT-12 | Rack CT-12 (Sala 201) |
| `192.168.10.10` | `fd00:5e:0:10::10` | 10 | `ups-ct09.geoser.ufs.br` | Placa SNMP Nobreak 1 (Sala 101) | Rack CT-09 (Sala 101) |
| `192.168.10.11` | `fd00:5e:0:10::11` | 10 | `ups-ct12.geoser.ufs.br` | Placa SNMP Nobreak 2 (Sala 201) | Rack CT-12 (Sala 201) |
| `192.168.20.10` | `fd00:5e:0:20::10` | 20 | `pangolin-gw.geoser.ufs.br` | Servidor 1U Bare-Metal (Pangolin + Gerbil + Traefik) | Rack CT-09 (Sala 101) |
| `192.168.20.20` | `fd00:5e:0:20::20` | 20 | `geoserver.geoser.ufs.br` | Servidor 2U (GeoServer WMS/WFS + PostgreSQL/PostGIS) | Rack CT-09 (Sala 101) |
| `192.168.20.30` | `fd00:5e:0:20::30` | 20 | `nas-backup.geoser.ufs.br` | Repositório de Imagens Orbitais & Backups | Rack CT-09 (Sala 101) |
| `192.168.20.40` | `fd00:5e:0:20::40` | 20 | `monitor.geoser.ufs.br` | Prometheus + Grafana (Telemetria e Alertas) | Rack CT-09 (Sala 101) |
| `192.168.30.11–59`| `fd00:5e:0:30::/64` | 30 | `ws-ct09-01..49` | Workstations de Pesquisa Avançada (CT-09) | Sala 101 (CT-09) |
| `192.168.40.11–58`| `fd00:5e:0:40::/64` | 40 | `ws-ct12-01..48` | 48 Estações de Trabalho (CT-12) | Sala 201 (CT-12) |

---

## 4. MATRIZ DE FLUXO DE TRÁFEGO, REGRAS DE FIREWALL (ACLs), QoS E FAILOVER

### 4.1. Matriz de Listas de Controle de Acesso (ACLs Inter-VLAN e Perímetro)

| Regra | Origem | Destino | Protocolo / Porta | Ação | Justificativa Técnica |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **ACL-01** | `WAN (Internet)` | `192.168.20.10` (Pangolin/Traefik) | `TCP 443` / `TCP 80` | **PERMIT** | Entrada HTTPS única para portal Zero-Trust e redirecionamento TLS. |
| **ACL-02** | `WAN (Internet)` | `192.168.20.10` (Gerbil WireGuard) | `UDP 51820`, `UDP 21820` | **PERMIT** | Estabelecimento de túneis criptografados WireGuard para sites e clientes. |
| **ACL-03** | `WAN (Internet)` | `VLAN 10, 30, 40` e `.20` (GeoServer) | `Qualquer` | **DENY** | Bloqueio total de acesso direto da internet a estações, bancos ou gerência. |
| **ACL-04** | `192.168.20.10` (Pangolin) | `VLAN 30` e `VLAN 40` (Workstations) | `TCP 22 (SSH)`, `3389 (RDP)`, `5900 (VNC)` | **PERMIT** | Encaminhamento de sessões remotas autenticadas pelo middleware Badger. |
| **ACL-05** | `192.168.20.10` (Pangolin) | `192.168.20.20` (GeoServer) | `TCP 8080`, `8082`, `80` | **PERMIT** | Publicação segura do WebGIS e endpoints OGC WMS/WFS via proxy reverso. |
| **ACL-06** | `VLAN 30` e `VLAN 40` | `192.168.20.20` (GeoServer/PostGIS) | `TCP 5432` (PostGIS), `8080/8082` (WMS) | **PERMIT** | Estações acessam dados espaciais do servidor em velocidade LAN Gigabit/10G. |
| **ACL-07** | `VLAN 30` e `VLAN 40` | `Servidores Internos DNS/NTP` | `UDP/TCP 53`, `UDP 123` | **PERMIT** | Resolução interna de nomes (`.geoser.ufs.br`) e sincronismo horário para TOTP/MFA. |
| **ACL-08** | `VLAN 40` (Sala 201 Alunos)| `VLAN 10` (Gerência) e `VLAN 30` | `Qualquer` | **DENY** | Isola estações discentes da rede de gerência de switches e da sala de pesquisa avançada. |
| **ACL-09** | `192.168.20.40` (Monitoramento)| `VLAN 10` e `VLAN 20` | `UDP 161 (SNMPv3)`, `TCP 9100`, `3004` | **PERMIT** | Coleta de métricas de saúde de switches, nobreaks, servidores e Gerbil (`/metrics`). |
| **ACL-10** | `Estação Admin Docente (MAC/IP)`| `VLAN 10` (Gerência) | `TCP 22 (SSH)`, `TCP 443 (HTTPS)` | **PERMIT (Restrito)** | Administração de switches e nobreaks autorizada apenas para IP da coordenação. |
| **ACL-11** | `192.168.20.10/20` | `192.168.20.30` (NAS Backup) | `TCP 22 (SFTP/Rsync)`, `2049 (NFS)` | **PERMIT** | Rotina diária noturna de backup criptografado do banco SQLite, chaves e PostGIS. |
| **ACL-12** | `Qualquer` | `Qualquer` | `Qualquer` | **DENY (Default)** | Princípio do menor privilégio: todo tráfego não previsto explicitamente é descartado. |

### 4.2. Qualidade de Serviço (QoS) e Failover
* **Política de QoS (DiffServ / DSCP)**:
  * **Classe Prioritária (`EF` — DSCP 46)**: Pacotes UDP `51820`/`21820` do túnel WireGuard e sessões interativas SSH/RDP recebem fila prioritária estrita nos switches L2/L3, evitando engasgos de mouse/teclado durante transferências simultâneas.
  * **Classe Transacional (`AF41` — DSCP 34)**: Consultas WMS/WFS e queries PostGIS entre CT-12 e CT-09.
  * **Classe Best-Effort (`DF` — DSCP 0)**: Downloads HTTP gerais e atualizações de pacotes SO com limitação de banda opcional em horário de aula.
* **Estratégia de Alta Disponibilidade e Failover**:
  * **Link Aggregation (LACP IEEE 802.3ad)**: Duas fibras monomodo SFP+ 10 Gbps entre o Switch Core CT-09 e o Switch Acesso CT-12 formam um *Port-Channel* de 20 Gbps com failover automático em menos de 1 segundo em caso de rompimento de um par óptico.
  * **Auto-Cura do Site Connector**: O agente `pangolin-cli` mantém reconexão automática via WebSocket/WireGuard caso haja oscilação no link de saída.

---

## 5. ARQUITETURA DO SERVIÇO DE SOFTWARE LIVRE

Todo o ecossistema lógico é construído sobre software de código aberto auditável e containerizado via **Infrastructure as Code (IaC)**, conforme detalhado na pasta [`/iac`](../iac):

| Componente | Software Open Source | Função na Arquitetura | Portas / Protocolo |
| :--- | :--- | :--- | :--- |
| **Sistema Base** | Ubuntu Server 24.04 LTS | Sistema operacional do servidor físico Bare-Metal 1U, hardening de kernel e firewall `nftables`. | SSH gerência (VLAN 10) |
| **Runtime de Containers** | Docker Engine + Compose v2 | Isolamento determinístico dos serviços em redes virtuais dedicadas (`ufs_geoser_lab_net`). | Bridge / Host |
| **Orquestrador Zero-Trust** | **Pangolin Core** (`fosrl/pangolin`) | Painel administrativo Next.js (`3002`), API pública (`3000`), API interna (`3001`), banco SQLite local, RBAC, hash **Argon2id** e MFA/TOTP (RFC 6238). | `3000`, `3001`, `3002` (TCP) |
| **Gateway de Túnel** | **Gerbil** (`fosrl/gerbil`) | Interface WireGuard `wg0` de alta velocidade no espaço de usuário/kernel, gerência de peers e endpoint de métricas (`/metrics`). | `51820`, `21820` (UDP) / `3004` (TCP) |
| **Proxy Reverso & Auth** | **Traefik v3.6** + **Plugin Badger v1.8.0** | Terminação SSL/TLS 1.3 nas portas `80/443`, detecção de navegador e interceptação de sessão via `/api/v1/badger/verify-session`. | `80`, `443` (TCP) |
| **Conector de Site** | **Pangolin CLI / Newt** (`fosrl/pangolin-cli`) | Mantém túnel reverso autenticado do site `GEOSER-UFS` expondo apenas os recursos autorizados (GeoServer e Workstations). | Túnel saída TLS/UDP |
| **Plataforma Geoespacial** | **GeoServer + PostgreSQL/PostGIS + Leaflet WebGIS** | Servimento de camadas OGC WMS 1.3.0 e vetores GeoJSON (`EPSG:4674`) integráveis ao QGIS e navegador. | `8082` (Mock) / `5432` (PostGIS) |
| **Estações de Trabalho** | **Linux + OpenSSH / xRDP** | Ambiente de processamento pesado (QGIS, Python/GDAL) operado via WebSSH pelo navegador sem exposição direta da porta 22. | `22` / `3389` (Interno) |
| **Monitoramento** | **Prometheus + Grafana + Logs Traefik** | Coleta de métricas de túnel do Gerbil (`:3004/metrics`), disponibilidade HTTP e trilha de auditoria (`accessAuditLog` no Pangolin). | `9090`, `3004` (Interno) |
