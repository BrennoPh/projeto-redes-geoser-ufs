# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DEPARTAMENTO DE COMPUTAÇÃO (DCOMP) | DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES (2026.2)
### ENTREGÁVEL 04: BOM (BILL OF MATERIALS) E ORÇAMENTO ESTIMADO

---

Este levantamento consolida todos os componentes ativos, passivos, servidores físicos e infraestrutura de rede necessários para implantação do projeto completo nos prédios **CT-09 (Sala 101 — 49 pontos)** e **CT-12 (Sala 201 — 48 pontos)**, priorizando hardware de prateleira com compatibilidade nativa Linux (Ubuntu Server LTS) e os quantitativos exatos do **Edital FEST nº 011/2025**.

---

## 1. BLOCO A — SOLUÇÃO CORE DE ACESSO REMOTO SEGURO (SERVIÇO PROPOSTO)

Investimento direto necessário para implantar o serviço **GeoConnect Pro (Gateway Zero-Trust Pangolin)** em servidor físico dedicado na infraestrutura do cliente:

| Item | Descrição Técnica | Qtd | Valor Unitário Estimado (R$) | Valor Total Estimado (R$) |
| :---: | :--- | :---: | :---: | :---: |
| **A.01** | **Servidor de Rack 1U Bare-Metal Dedicado (Gateway Zero-Trust)**: Processador 8 núcleos / 16 threads (Intel Xeon E-2388G ou AMD EPYC/Ryzen Pro compatível com Linux), 32 GB RAM DDR4 ECC, 2x SSD NVMe Enterprise 480 GB em RAID-1, 2x Portas 10GbE SFP+, fontes redundantes hot-plug, chassi compacto compatível com rack 570 mm | 01 | R$ 18.000,00 | R$ 18.000,00 |
| **A.02** | **No-Break Senoidal Online Dupla Conversão (Rack 2U)**: Potência de 3.000 VA com autonomia mínima de 30 minutos para proteção elétrica do Gateway e ativos críticos | 01 | R$ 6.000,00 | R$ 6.000,00 |
| **A.03** | **Pacote de Software (Sistema Operacional + Gateway + Proxy Reverso + VPN)**: Ubuntu Server 24.04 LTS, Docker Engine, Pangolin Core (AGPL-3.0), Gerbil (WireGuard) e Traefik v3 *(100% Software Livre, zero custo de licença)* | 01 | R$ 0,00 | R$ 0,00 |
| **Subtotal Bloco A** | *(Classificação no Catálogo de Serviços da Turma: **🟢 Baixo — até R$ 50.000**)* | | | **R$ 24.000,00** |

---

## 2. BLOCO B — SERVIDOR ESPACIAL E ATIVOS DE REDE DOS DOIS LABORATÓRIOS

Hardware de comutação, roteamento e processamento de banco de dados espacial para atender simultaneamente as salas **CT-09 (Sala 101)** e **CT-12 (Sala 201)**:

| Item | Descrição Técnica | Qtd | Valor Unitário Estimado (R$) | Valor Total Estimado (R$) |
| :---: | :--- | :---: | :---: | :---: |
| **B.01** | **Servidor de Rack 2U para Dados Espaciais (GeoServer / PostGIS)**: 2x Intel Xeon / 16 cores, 64 GB RAM ECC, 8 TB SSD NVMe Enterprise em RAID-10, 2x 10GbE SFP+, compatível com Linux | 01 | R$ 25.000,00 | R$ 25.000,00 |
| **B.02** | **Roteador / Firewall de Borda Corporativo Dedicado**: Suporte a VLANs 802.1Q, inspeção stateful, LACP, QoS DSCP e throughput Gigabit/10G | 01 | R$ 4.000,00 | R$ 4.000,00 |
| **B.03** | **Switch Gerenciável L2/L3 de 48 Portas Gigabit PoE+ + 4x Uplinks SFP+ 10Gbps**: 1 unidade para Rack CT-09 e 1 unidade para Rack CT-12 | 02 | R$ 7.500,00 | R$ 15.000,00 |
| **B.04** | **Módulos Transceptores Ópticos SFP+ 10GBASE-LR/SR + Cordões Ópticos LC-LC** (Enlace redundante LACP inter-prédios) | 04 | R$ 450,00 | R$ 1.800,00 |
| **B.05** | **No-Break Senoidal Online Dupla Conversão 3.000 VA (Rack 2U)** — dedicado ao Rack da Sala 201 (CT-12) | 01 | R$ 6.000,00 | R$ 6.000,00 |
| **Subtotal Bloco B** | | | | **R$ 51.800,00** |

---

## 3. BLOCO C — INFRAESTRUTURA PASSIVA E CABEAMENTO ESTRUTURADO CAT.6 (EDITAL FEST 011/2025)

Quantitativos extraídos diretamente da planilha orçamentária oficial do **Edital FEST nº 011/2025** (itens `1.19.x` do CT-09 e `2.17.x` do CT-12):

| Item | Descrição Técnica (Conforme Edital FEST) | Qtd | Valor Unitário Estimado (R$) | Valor Total Estimado (R$) |
| :---: | :--- | :---: | :---: | :---: |
| **C.01** | **Rack de Parede Fechado Padrão 19" — 24U x 570 mm** (1 no CT-09 + 1 no CT-12) | 02 | R$ 1.850,00 | R$ 3.700,00 |
| **C.02** | **Patch Panel Modular Cat.6 de 24 Portas RJ-45/IDC 1U** (2 no CT-09 + 2 no CT-12) | 04 | R$ 480,00 | R$ 1.920,00 |
| **C.03** | **Caixa de Cabo Par Trançado UTP Cat.6 Capa CM Antichama (305 m)** — cobre `641,5 m` (CT-09) + `689,0 m` (CT-12) = `1.330,5 m` + margem de manobra | 05 | R$ 950,00 | R$ 4.750,00 |
| **C.04** | **Módulo RJ-45 Fêmea (Keystone) Cat.6 para Mobiliário** (49 no CT-09 + 48 no CT-12) | 97 | R$ 38,00 | R$ 3.686,00 |
| **C.05** | **Patch Cord Multilan Extra Flexível Cat.6 RJ-45 — 2,50 m** (93 no CT-09 + 97 no CT-12) | 190 | R$ 28,00 | R$ 5.320,00 |
| **C.06** | **Guia de Cabos Fechado Horizontal 1U** (8 no CT-09 + 8 no CT-12) | 16 | R$ 75,00 | R$ 1.200,00 |
| **C.07** | **Painel de Fechamento Frontal (Placa Cega) 1U** (8 no CT-09 + 8 no CT-12) | 16 | R$ 35,00 | R$ 560,00 |
| **C.08** | **Bandeja Simples Fixa 1U x 290 mm (20 kg)** (2 no CT-09 + 2 no CT-12) | 04 | R$ 140,00 | R$ 560,00 |
| **C.09** | **Calha de Tomadas (PDU) 6 Tomadas 20A com Chicote 2 m** (1 por rack) | 02 | R$ 220,00 | R$ 440,00 |
| **C.10** | **DIO (Distribuidor Interno Óptico) 12/24 FO + Bandeja de Fusão** (1 por rack) | 02 | R$ 550,00 | R$ 1.100,00 |
| **C.11** | **Eletrodutos PVC Rígido Roscável Antichama Ø 1" e Ø 1.1/2", Caixas de Passagem (40x40, 300x300, 4x4, 4x2), Conectores RJ-45 e Rolos de Velcro** | Lote | R$ 4.800,00 | R$ 4.800,00 |
| **C.12** | **Cabo Fibra Óptica Monomodo Inter-Prédios (220 m) + Links de Entrada (15 + 15)** | Lote | R$ 3.200,00 | R$ 3.200,00 |
| **Subtotal Bloco C** | | | | **R$ 31.236,00** |

---

## 4. BLOCO D — MÃO DE OBRA, INSTALAÇÃO E CERTIFICAÇÃO

| Item | Descrição Técnica | Qtd | Valor Unitário Estimado (R$) | Valor Total Estimado (R$) |
| :---: | :--- | :---: | :---: | :---: |
| **D.01** | **Lançamento de Cabos, Montagem de Racks, Conectorização dos 97 Pontos, Fusão Óptica e Certificação Fluke DSX** (`47 pts` CT-09 + `49 pts` CT-12 conforme Edital) | Lote | Sob Consulta | Sob Consulta |
| **D.02** | **Configuração Lógica dos Switches, Firewall, Servidor Bare-Metal Linux, Docker, Gateway Pangolin Zero-Trust e GeoServer/PostGIS** | Lote | Sob Consulta | Sob Consulta |

> [!NOTE]
> **Referência Orçamentária de Obras Civis (Edital FEST nº 011/2025)**:
> O valor global máximo previsto no Edital FEST nº 011/2025 é de **R\$ 260.568,32**, montante que engloba serviços adicionais de engenharia civil não listados nesta BOM de TI (demolição e recomposição de alvenaria, divisórias em drywall, pintura, rodapés em granito, forro de gesso, rede elétrica completa e climatização das salas).

---

## 5. QUADRO-RESUMO DO INVESTIMENTO ESTIMADO DE TI E REDES

| Bloco | Escopo Financeiro | Total Estimado (R$) | Observação |
| :---: | :--- | :---: | :--- |
| **Bloco A** | Gateway de Acesso Remoto Seguro (Servidor 1U + Nobreak + Software Livre) | **R$ 24.000,00** | Escopo mínimo caso o cliente já possua infraestrutura de rede |
| **Bloco B** | Servidor GeoServer/PostGIS + Switches 48p 10G + Firewall + 2º Nobreak | **R$ 51.800,00** | Equipamentos ativos corporativos para os 2 prédios |
| **Bloco C** | Infraestrutura Passiva e Cabeamento Estruturado Cat.6 (97 Pontos) | **R$ 31.236,00** | Materiais de rede baseados nos quantitativos do Edital FEST |
| **Total Geral Estimado (Equipamentos + Materiais de Rede)** | | **R$ 107.036,00** | *(Exclui mão de obra civil e serviço de instalação)* |
