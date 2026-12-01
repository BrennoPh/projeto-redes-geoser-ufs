# Infraestrutura como Código (IaC) — Laboratório Pangolin + GEOSER UFS

Este diretório contém toda a automação Docker Compose para reproduzir integralmente a arquitetura lógica e de segurança do projeto **CT-09 (Sala 101)** e **CT-12 (Sala 201)** tanto localmente quanto na infraestrutura em nuvem (**AWS EC2**) disponibilizada para a turma.

---

## 1. Arquitetura dos Contêineres

| Container | Imagem / Build | Função na Stack | Portas Expostas (Host) |
| :--- | :--- | :--- | :--- |
| `pangolin_core` | `docker.io/fosrl/pangolin:latest` | Orquestrador Zero-Trust, API Express (`3000`/`3001`), Painel Web Next.js (`3002`), SQLite local, RBAC e MFA/TOTP | `3000`, `3001`, `3002` (TCP) |
| `pangolin_gerbil` | `docker.io/fosrl/gerbil:latest` | Gateway WireGuard (`wg0`), roteamento de túneis de sites e métricas Prometheus (`/metrics`) | `51820`, `21820` (UDP), `80`, `443`, `8088`, `8443` (TCP) |
| `pangolin_traefik` | `docker.io/traefik:v3.6` | Proxy reverso TLS 1.3 com plugin **Badger v1.8.0** (interceptação de sessão) | Compartilha rede do `gerbil` |
| `geoserver_mock` | `nginx:alpine` | Simulador do servidor GeoServer (VLAN 20): WebGIS Leaflet interativo, WMS Capabilities (`XML`) e GeoJSON (`EPSG:4674`) | `8082` (TCP) |
| `workstation_sala201_ws01` | `./workstation_mock` (Alpine) | Simulação da Workstation 01 da Sala 201 (VLAN 40) com OpenSSH e Python/GDAL CLI | `2222` (TCP) |
| `workstation_desktop_ws01` | `lscr.io/linuxserver/webtop:alpine-xfce` | **Desktop Gráfico Linux (XFCE)** acessível pelo navegador (Monitor de Processos, Terminal e Gerenciador de Arquivos) | `6080` (TCP) |
| `pangolin_site_geoser` | `fosrl/pangolin-cli:latest` | Conector de Site (`GEOSER-UFS`) mantendo túnel reverso WireGuard autenticado com o Core | Conector de saída (`--network host`) |

---

## 2. Guia 1 — Execução e Teste Local (Ubuntu / Linux)

### Pré-requisitos
* Docker Engine `24+` e Docker Compose `v2+`.
* Portas `80` e `443` livres na máquina hospedeira (para o Traefik responder diretamente por `https://geoserver.localhost` e `https://ssh.localhost`).

### Passo a Passo
1. Acesse a pasta `iac/` e execute o script de inicialização:
   ```bash
   cd iac
   chmod +x init_lab.sh test_connectivity.sh
   ./init_lab.sh
   ```
2. Valide todos os serviços com a bateria automatizada de **8 testes**:
   ```bash
   ./test_connectivity.sh
   ```
3. Acesse os ambientes no navegador:
   * **Painel Administrativo Pangolin:** `http://localhost:3002`
   * **WebGIS & Central de Processamentos (Direto):** `http://localhost:8082`
   * **WebGIS & Processamentos via Túnel Zero-Trust:** `https://geoserver.localhost` *(aceite o aviso de certificado local autoassinado)*
   * **Workstation Gráfica Linux (Desktop XFCE):** `http://localhost:6080` *(ou via túnel: `https://desktop.localhost`)*
   * **Workstation WebSSH via Túnel:** `https://ssh.localhost` *(usuário `pesquisador`, senha `geoser2026`)*
   * **Camada GeoJSON no QGIS:** `http://localhost:8082/geoserver/layers/ufs_infraestrutura.geojson`

### Conectando o Site Connector Local (`GEOSER-UFS`)
Caso esteja subindo em um ambiente limpo do zero:
1. Acesse `http://localhost:3002`, crie o administrador inicial e crie uma organização (ex.: `geoser-ufs`).
2. Em **Sites ➔ Criar Site**, crie `GEOSER-UFS` e copie o comando `docker run` gerado:
   ```bash
   docker run -dit --name pangolin_site_geoser --restart unless-stopped --network host \
     fosrl/pangolin-cli up site --id <SEU_ID> --secret <SUA_CHAVE> --endpoint http://localhost:3000
   ```
3. Crie os recursos públicos vinculados ao site `GEOSER-UFS`:
   * **GeoServer e Central de Processamentos** (Tipo `HTTP`, Subdomínio `geoserver`, Destino `localhost:8082`)
   * **Desktop Gráfico Workstation 01** (Tipo `HTTP`, Subdomínio `desktop`, Destino `localhost:6080`)
   * **Workstation 01 - Terminal SSH** (Tipo `SSH`, Subdomínio `ssh` ou `terminal`, Destino `localhost:2222`, Autenticação Manual)

---

## 3. Guia 2 — Implantação e Teste na Nuvem da Turma (AWS EC2)

Para disponibilizar o ambiente de demonstração (**Test Drive**) para gestores ou validação em sala na nuvem AWS:

### 3.1. Especificação da Instância EC2 Recomendada
* **AMI:** Ubuntu Server 24.04 LTS
* **Tipo de Instância:** `t3.small` (x86_64) ou `t4g.small` (ARM64 Graviton2 — 2 vCPUs, 2 GB RAM, 20 GB EBS gp3).
* **Dica de Memória (Swap 2 GB):** Caso utilize instância `t3.micro` (1 GB RAM) ou `t3.small` com o Desktop Gráfico XFCE (`workstation_desktop_ws01`), recomenda-se ativar 2 GB de swap antes de subir os contêineres:
  ```bash
  sudo fallocate -l 2G /swapfile && sudo chmod 600 /swapfile && sudo mkswap /swapfile && sudo swapon /swapfile
  ```

### 3.2. Regras de Firewall (AWS Security Group)
> [!IMPORTANT]
> Para manter a conformidade **Zero-Trust**, **NÃO** libere as portas `2222` (SSH da Workstation) nem `8082` (GeoServer direto) no Security Group para `0.0.0.0/0`. Elas devem ser acessadas **apenas pelo túnel WireGuard/Traefik**!

| Tipo | Protocolo | Porta | Origem Recomendada | Finalidade |
| :--- | :---: | :---: | :--- | :--- |
| HTTPS | TCP | `443` | `0.0.0.0/0` | Acesso seguro aos recursos e portal |
| HTTP | TCP | `80` | `0.0.0.0/0` | Redirecionamento para HTTPS / ACME Let's Encrypt |
| Painel Inicial | TCP | `3002` | IP do Administrador | Configuração inicial (pode ser desativada depois via proxy) |
| WireGuard Tunnel | UDP | `51820` | `0.0.0.0/0` | Túnel criptografado do Site Connector |
| WireGuard Clients| UDP | `21820` | `0.0.0.0/0` | Túneis de clientes dedicados |
| SSH Admin EC2 | TCP | `22` | IP do Administrador | Manutenção da instância Linux |

### 3.3. Comandos de Implantação na EC2
```bash
# 1. Instalar Docker e Docker Compose v2 no Ubuntu 24.04
sudo apt update && sudo apt install -y ca-certificates curl git
curl -fsSL https://get.docker.com | sudo sh
sudo usermod -aG docker $USER
newgrp docker

# 2. Clonar este repositório
git clone https://github.com/DCOMP-UFS/lab-redes-turma2-2026-2-repo-BrennoPh.git
cd lab-redes-turma2-2026-2-repo-BrennoPh/iac

# 3. Ajustar o domínio/IP público da EC2 em config/pangolin/config.yml
# Edite gerbil.base_endpoint, app.dashboard_url, domains.domain1.base_domain e server.cors.origins
# Exemplo usando domínio nip.io para teste rápido com IP público <IP_EC2>:
#   base_endpoint: "<IP_EC2>.nip.io"
#   dashboard_url: "http://<IP_EC2>.nip.io:3002"
#   base_domain: "<IP_EC2>.nip.io"
nano config/pangolin/config.yml

# 4. Subir os serviços e executar os testes
./init_lab.sh
./test_connectivity.sh
```

---

## 4. Roteiro de Homologação (4 Testes de Validação de Produto)

> **Vídeo de Homologação Técnica na AWS:** [Assista à execução completa no YouTube (04/04)](https://youtu.be/vep1a06zuEo)

1. **Bloqueio Zero-Trust (Aba Anônima):** Abrir `https://geoserver.localhost` (ou domínio AWS) em janela anônima sem sessão ativa ➔ o Traefik + Badger deve interceptar e redirecionar (`HTTP 302`) para autenticação do Pangolin.
2. **Prova do Túnel WireGuard (`Gerbil`):**
   ```bash
   docker logs pangolin_gerbil | grep -E "WireGuard|Peer"
   ```
   Confirma criação da interface `wg0`, firewall e peers ativos.
3. **Conectividade Inter-VLAN Simulada (`CT-12 ⇄ CT-09`):**
   ```bash
   docker exec workstation_sala201_ws01 curl -sI http://geoserver_mock/geoserver/wms
   ```
   Retorna `HTTP/1.1 200 OK` provando alcance entre a workstation e o servidor GeoServer.
4. **Resiliência e Auto-Cura do Site Connector:**
   ```bash
   docker restart pangolin_site_geoser && sleep 3 && docker logs --tail 10 pangolin_site_geoser
   ```
   Em menos de 3 segundos o túnel se reconecta automaticamente (`Tunnel connection to server established successfully!`).
