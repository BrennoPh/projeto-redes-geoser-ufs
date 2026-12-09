# 🌐 Projeto Executivo de Infraestrutura de Redes — GEOSER / UFS
### Disciplina: Laboratório de Redes de Computadores (2026.2) | DCOMP / UFS | Edital de Referência: FEST nº 011/2025

Este repositório é a **única fonte da verdade** (*Single Source of Truth*) do projeto de infraestrutura de redes, segurança Zero-Trust e acesso remoto seguro para o **Grupo de Estudos e Pesquisa em Geoprocessamento da UFS (GEOSER)**, estruturado conforme as metodologias **Top-Down (Oppenheimer)**, **Gerência e Segurança (Stallings)** e as boas práticas da **OHUB**.

---

## 🏛️ Visão Executiva e Escopo

* **Instituição:** Fundação Universidade Federal de Sergipe (UFS) – Campus São Cristóvão
* **Cliente / Beneficiário:** Grupo de Pesquisa GEOSER (QGIS, ArcGIS Pro, GeoServer, PostGIS, Python/GDAL)
* **Responsável Técnico:** Brenno Phelipe Silva dos Santos
* **Topologia Física (2 Edifícios | 97 Pontos de Dados Cat.6):**
  * **CT-09 (Sala 101):** **49 pontos Cat.6** (`DADOS 901–949`), Rack fechado 24U, **Servidor Bare-Metal 1U Dedicado (Pangolin Gateway)**, **Servidor 2U GeoServer/PostGIS** e estações de pesquisa avançada.
  * **CT-12 (Sala 201 — 72,63 m²):** **48 pontos Cat.6** (`DADOS 1201–1248`), Rack fechado 24U e **48 estações de trabalho** (47 pesquisadores/alunos + 1 mesa docente + área PCD).
  * **Backbone Inter-Prédios:** Enlace óptico monomodo de 220 m com agregação LACP de **20 Gbps (2× 10GBASE-LR)** e **15 links de entrada** dedicados por sala.
* **Problema Resolvido:** Mosaicos de satélite e nuvens LiDAR (15 GB a 80 GB/projeto) não precisam ser baixados para notebooks residenciais; o processamento fica 100% on-premises na LAN 1G/10G enquanto o usuário opera remotamente pelo navegador via túnel criptografado **WireGuard + Traefik TLS 1.3 + MFA/TOTP local**, sem abrir portas externas no firewall da UFS.

---

## 🗺️ Topologia Macro (Arquitetura em Três Camadas + Túnel Zero-Trust)

```mermaid
flowchart TB
    Internet(("Pesquisador Remoto\nCasa / Campo\n(HTTPS + MFA TOTP)"))

    subgraph CORE["Camada Core (Perímetro UFS)"]
        FW["Roteador Core UFS / Firewall de Borda\n(Zero Port Forwarding | UDP 51820 & TCP 443)"]
    end

    subgraph DIST["Camada de Distribuição (CT-09 - Sala 101)"]
        SW_L3["Switch Core / Distribuição L3\nSVIs VLAN 10, 20, 30, 40 | ACLs"]
    end

    subgraph ACESSO_CT09["Camada de Acesso CT-09 (49 Pts Cat.6)"]
        PGW["Servidor 1U Bare-Metal\nPangolin + Gerbil + Traefik"]
        GEO["Servidor 2U\nGeoServer + PostGIS"]
        WS09["Workstations Pesquisa\nVLAN 30"]
    end

    subgraph ACESSO_CT12["Camada de Acesso CT-12 (48 Pts Cat.6)"]
        SW_12["Switch Acesso 48p PoE+\n2x 10G SFP+"]
        WS12["48 Workstations (47 Alunos + 1 Prof)\nVLAN 40"]
    end

    Internet == "Túnel Criptografado\nWireGuard / TLS 1.3" ==> FW
    FW <== "Uplink 10Gbps" ==> SW_L3
    SW_L3 --- PGW
    SW_L3 --- GEO
    SW_L3 --- WS09
    SW_L3 <== "Fibra Monomodo 220m\nLACP 20Gbps" ==> SW_12
    SW_12 --- WS12
```

---

## 📦 Índice dos Entregáveis do Projeto

| Entregável | Pasta / Arquivo | Conteúdo Principal |
| :--- | :--- | :--- |
| **1. Análise de Requisitos e Viabilidade** | [docs/01-analise-requisitos.md](docs/01-analise-requisitos.md) | Escopo (CT-09 e CT-12), restrições DTI/UFS, estudo CAPEX vs. OPEX (economia > R$ 600 mil em 2 anos), PoC AWS e matriz de riscos. |
| **2. Projeto Lógico** | [docs/02-projeto-logico.md](docs/02-projeto-logico.md) · [diagramas/](docs/diagramas/) | Arquitetura em 3 camadas, fluxo Zero-Trust (imagens `.png`), plano Dual-Stack IPv4/IPv6 + 5 VLANs, 12 ACLs + QoS e stack Open Source. |
| **3. Projeto Físico** | [docs/03-projeto-fisico.md](docs/03-projeto-fisico.md) · [LabProjeto.pdf](docs/LabProjeto.pdf) | Relatório PDF Omada Design Hub, plantas baixas CT-09/CT-12, elevação dos Racks 24U (`.png`), etiquetas e certificação Fluke Cat.6. |
| **4. BOM e Orçamento Estimado** | [docs/04-bom-orcamento.md](docs/04-bom-orcamento.md) · [LabProjeto.xlsx](docs/LabProjeto.xlsx) · [BOM Estendida](docs/bom-orcamento-estendido.xlsx) | BOM gerada pelo Omada (`LabProjeto.xlsx`), planilha estendida com fórmulas e links de Atas vigentes no PNCP (Bloco A R$ 24.000 🟢 Baixo, Total TI R$ 109.236). |
| **5. Governança e Operação (OHUB)** | [docs/05-governanca-operacao-ohub.md](docs/05-governanca-operacao-ohub.md) | Inventário CMDB, SLA/Dependências, matriz de escalação, política de mudanças (FMR), plano de Backup/DRP e auditoria. |
| **6. Infraestrutura como Código (IaC)** | [iac/README.md](iac/README.md) · [iac/docker-compose.yml](iac/docker-compose.yml) | Stack Docker reproduzível (Pangolin, Gerbil, Traefik+Badger, GeoServer WebGIS, Workstation SSH/XFCE), guia local + guia AWS EC2 e testes automáticos. |
| **7. Manual do Catálogo (Wiki Turma 2)** | [landing-page/wiki-manual-catalogo.md](landing-page/wiki-manual-catalogo.md) | Manual executivo comercial (**ConnectGeo**) no modelo oficial da disciplina para publicação no Wiki da turma. |
| **8. Manual de Primeiros Passos** | [landing-page/manual-primeiros-passos.md](landing-page/manual-primeiros-passos.md) | Passo a passo de uso no navegador, área de trabalho remota e integração com o QGIS. |
| **9. Landing Page Web (Deploy Pages)** | [landing-page/index.html](landing-page/index.html) | Página HTML responsiva para gestores e treinamento (benefícios, hardware, primeiros passos interativos, vídeos e Test Drive). |
| **10. Plantas Baixas (Omada Design Hub)** | [docs/plantas/README.md](docs/plantas/README.md) | Plantas arquitetônicas e de rede em escala real de CT-09 e CT-12 (`PNG`, `PDF`, `DXF` CAD) com racks, servidores, periféricos e guia de importação no Omada Hub. |
| **11. Cabeamento Estruturado (Packet Tracer)** | [packet-tracer/README.md](packet-tracer/README.md) · [geoser-connectgeo-3camadas.pkt](packet-tracer/geoser-connectgeo-3camadas.pkt) · [configs/](packet-tracer/configs/) | Topologia Cisco Packet Tracer em 3 camadas (`.pkt`/`.pkz`), mapeamento porta a porta (`901–949` / `1201–1249`) e scripts Cisco IOS CLI completos. |
| **12. Documentos de Referência** | [docs/referencias/](docs/referencias/) | Edital FEST nº 011/2025, Planta Baixa da Sala de Aula e T1 Análise de Requisitos. |

---

## 🎬 Vídeos de Demonstração e Homologação (AWS)

| Vídeo | Escopo | Link |
| :---: | :--- | :--- |
| **01** | **ConnectGeo — Visão Geral do Painel e Login Seguro** | [https://youtu.be/o5S-SKN6OCI](https://youtu.be/o5S-SKN6OCI) |
| **02** | **ConnectGeo — Acesso Remoto à Estação de Trabalho pelo Navegador** | [https://youtu.be/foxg9J41FxQ](https://youtu.be/foxg9J41FxQ) |
| **03** | **ConnectGeo — Portal WebGIS, Central de Processamentos e Integração QGIS** | [https://youtu.be/dhfF8drkP1o](https://youtu.be/dhfF8drkP1o) |
| **04** | **Validação Técnica Zero-Trust e Testes Automatizados na AWS (8/8 Aprovados)** | [https://youtu.be/vep1a06zuEo](https://youtu.be/vep1a06zuEo) |

### ☁️ Ambiente de Demonstração na Nuvem (AWS EC2)
* **Painel Administrativo:** [https://100.28.44.19.sslip.io](https://100.28.44.19.sslip.io) *(Admin: `admin@geoserver.ufs.br` | `@Admin123`)*
* **GeoServer & Central de Processamentos (WebGIS):** [https://geoserver.100.28.44.19.sslip.io](https://geoserver.100.28.44.19.sslip.io)
* **Desktop Gráfico Linux (XFCE):** [https://desktop.100.28.44.19.sslip.io](https://desktop.100.28.44.19.sslip.io)
* **Terminal Remoto Workstation (WebSSH):** [https://terminal.100.28.44.19.sslip.io](https://terminal.100.28.44.19.sslip.io) *(Usuário: `pesquisador` | Senha: `geoser2026`)*

---

## 📂 Estrutura de Diretórios

```text
.
├── README.md                                  # Documentação principal (Única Fonte da Verdade)
├── .gitignore                                 # Proteção contra versionamento de logs, chaves e DBs
├── docs/
│   ├── 01-analise-requisitos.md               # Escopo, Viabilidade CAPEX/OPEX e Requisitos
│   ├── 02-projeto-logico.md                   # Topologia 3 Camadas, IPv4/IPv6, VLANs, ACLs, Stack
│   ├── 03-projeto-fisico.md                   # Plantas Baixas, Elevação de Racks 24U e Certificação
│   ├── 04-bom-orcamento.md                    # Bill of Materials (BOM) e Orçamento Estimado
│   ├── 05-governanca-operacao-ohub.md         # CMDB, DRP, Gestão de Mudanças e Auditoria (OHUB)
│   ├── LabProjeto.pdf                         # Relatório oficial exportado do TP-Link Omada Design Hub
│   ├── LabProjeto.xlsx                        # Planilha BOM oficial exportada do Omada Design Hub
│   ├── bom-orcamento-estendido.xlsx           # Planilha BOM estendida (.xlsx/.csv) com Atas PNCP
│   ├── diagramas/                             # Diagramas PNG (3 Camadas, Zero-Trust e Racks 24U)
│   ├── plantas/                               # Plantas CT-09/CT-12 (PNG/PDF/DXF) p/ Omada Design Hub
│   └── referencias/                           # PDFs oficiais (Edital FEST 011/2025, T1, Planta Baixa)
├── packet-tracer/
│   ├── README.md                              # Topologia, Patch Panels e guia físico Packet Tracer
│   ├── geoser-connectgeo-3camadas.pkt         # Topologia pronta em 3 camadas (Cisco Packet Tracer)
│   ├── geoser-connectgeo-3camadas.pkz         # Pacote compactado da simulação (Packet Tracer)
│   └── configs/                               # Scripts Cisco IOS (.cfg) para RTR-BORDA, Core e Acesso
├── iac/
│   ├── README.md                              # Guia de implantação Local e AWS EC2 + Homologação
│   ├── docker-compose.yml                     # Orquestração Core, Gerbil, Traefik, GeoServer, WS/XFCE
│   ├── init_lab.sh                            # Script de inicialização automatizada
│   ├── test_connectivity.sh                   # Bateria de 8 testes automatizados de validação
│   ├── config/                                # Configurações Pangolin, Traefik v3 (Badger) e Gerbil
│   ├── geoserver_mock/                        # WebGIS Leaflet interativo, WMS XML e GeoJSON (EPSG:4674)
│   └── workstation_mock/                      # Container Alpine OpenSSH simulando Workstation Sala 201
└── landing-page/
    ├── index.html                             # Landing page responsiva (pronta para GitHub Pages)
    ├── wiki-manual-catalogo.md                # Conteúdo pronto para o Wiki de Catálogo da Turma 2
    └── manual-primeiros-passos.md             # Guia rápido do usuário (Browser + QGIS)
```

---

## 🚀 Guia Rápido de Implantação (3 Comandos)

```bash
cd iac
chmod +x init_lab.sh test_connectivity.sh
./init_lab.sh && ./test_connectivity.sh
```

* **Painel Administrativo (Pangolin):** `http://localhost:3002` *(Admin: `admin@geoserver.ufs.br` | `@Admin123`)*
* **GeoServer & Central de Processamentos (WebGIS):** `http://localhost:8082` *(ou via Zero-Trust: `https://geoserver.localhost`)*
* **Workstation Gráfica Linux (Desktop XFCE):** `http://localhost:6080` *(ou via Zero-Trust: `https://desktop.localhost`)*
* **Workstation Sala 201 (WebSSH):** `https://ssh.localhost` *(Usuário: `pesquisador` | Senha: `geoser2026`)*
* **Camada GeoJSON no QGIS:** `http://localhost:8082/geoserver/layers/ufs_infraestrutura.geojson`

---

## 📜 Autoria e Licença
Desenvolvido por **Brenno Phelipe Silva dos Santos** (`brennoph@academico.ufs.br`) para a disciplina de **Laboratório de Redes de Computadores (2026.2)** — Departamento de Computação (DCOMP), **Universidade Federal de Sergipe (UFS)**.
