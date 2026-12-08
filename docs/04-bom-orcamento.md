# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DEPARTAMENTO DE COMPUTAÇÃO (DCOMP) | DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES (2026.2)
### ENTREGÁVEL 04: BOM (BILL OF MATERIALS) E ORÇAMENTO ESTIMADO

---

Este levantamento consolida todos os componentes ativos, passivos, servidores físicos e infraestrutura de rede necessários para implantação do projeto completo nos prédios **CT-09 (Sala 101 — 49 pontos)** e **CT-12 (Sala 201 — 48 pontos)**, priorizando hardware de prateleira com compatibilidade nativa Linux (Ubuntu Server LTS), os modelos exportados pelo **TP-Link Omada Design Hub** e os quantitativos exatos do **Edital FEST nº 011/2025**.

> **Planilhas e Relatórios Anexos:**
> * **BOM Oficial Gerada pelo Omada Design Hub:** [LabProjeto.xlsx](LabProjeto.xlsx) | **Relatório PDF Omada:** [LabProjeto.pdf](LabProjeto.pdf)
> * **Planilha BOM Estendida com Fórmulas e Links de Atas PNCP:** [bom-orcamento-estendido.xlsx](bom-orcamento-estendido.xlsx) | [bom-orcamento-estendido.csv](bom-orcamento-estendido.csv)

---

## 1. BLOCO A — SOLUÇÃO CORE DE ACESSO REMOTO SEGURO (SERVIÇO PROPOSTO)

Investimento direto necessário para implantar o serviço **ConnectGeo (Gateway Zero-Trust Pangolin)** em servidor físico dedicado na infraestrutura do cliente:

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
| **B.02** | **Roteador / VPN Gateway Corporativo 10G — TP-Link Omada `ER8411`**: Portas 10G SFP+, VLANs 802.1Q, inspeção stateful, LACP, QoS DSCP *(alinhado ao Omada BOM)* | 01 | R$ 4.000,00 | R$ 4.000,00 |
| **B.03** | **Switch L2+/L3 Gerenciável 48p GbE PoE+/PoE++ + 4x 10GE SFP+ — TP-Link Omada `SG3452XMPP`**: Rack CT-09 *(alinhado ao Omada BOM)* | 01 | R$ 8.200,00 | R$ 8.200,00 |
| **B.04** | **Switch Acesso Gerenciável 48p GbE PoE+ + 4x 10GE SFP+ — TP-Link Omada `SG3452XP`**: Rack CT-12 *(alinhado ao Omada BOM)* | 01 | R$ 6.800,00 | R$ 6.800,00 |
| **B.05** | **Access Point Teto Wi-Fi 6 AX3000 — TP-Link Omada `EAP650`**: 1x CT-09 (Ponto 901) + 1x CT-12 (WF01) *(alinhado ao Omada BOM)* | 02 | R$ 1.100,00 | R$ 2.200,00 |
| **B.06** | **Módulos Transceptores Ópticos SFP+ 10GBASE-LR/SR + Cordões Ópticos LC-LC** (Enlace redundante LACP inter-prédios) | 04 | R$ 450,00 | R$ 1.800,00 |
| **B.07** | **No-Break Senoidal Online Dupla Conversão 3.000 VA (Rack 2U)** — dedicado ao Rack da Sala 201 (CT-12) | 01 | R$ 6.000,00 | R$ 6.000,00 |
| **Subtotal Bloco B** | | | | **R$ 54.000,00** |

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
| **Bloco B** | Servidor GeoServer/PostGIS + Ativos Omada (`ER8411`, `SG3452XMPP`, `SG3452XP`, `2× EAP650`) + SFP+ + 2º Nobreak | **R$ 54.000,00** | Equipamentos ativos corporativos para os 2 prédios |
| **Bloco C** | Infraestrutura Passiva e Cabeamento Estruturado Cat.6 (97 Pontos) | **R$ 31.236,00** | Materiais de rede baseados nos quantitativos do Edital FEST |
| **Total Geral Estimado (Equipamentos + Materiais de Rede)** | | **R$ 109.236,00** | *(Exclui mão de obra civil e serviço de instalação)* |

---

## 6. REFERÊNCIAS DE ATAS DE REGISTRO DE PREÇOS (ARP) VIGENTES — PNCP / COMPRAS.GOV.BR

Para fins de aderência licitatória (*Lei nº 14.133/2021*) e referência de preços públicos em vigor (2025/2026), os itens desta BOM estão indexados às seguintes Atas e Editais publicados no **Portal Nacional de Contratações Públicas (PNCP)**:

| Grupo / Itens BOM | Órgão Gerenciador | Ata / Pregão de Referência | Objeto / Escopo Coberto | Link Oficial de Consulta (PNCP) |
| :--- | :--- | :--- | :--- | :--- |
| **Servidores Rack 1U/2U (`A.01`, `B.01`)** | **Polícia Militar do DF (PMDF)** & **INPE** | **Ata nº 00032/2025** *(ID `08942610000116-1-000078/2025`)* / **ARP nº 01/2026 (INPE)** | Servidores corporativos tipo rack com fontes redundantes, múltiplos núcleos e suporte 60 meses | [Consultar no PNCP](https://pncp.gov.br/app/editais/08942610000116/2025/78) |
| **Switches 48p GbE PoE+ / SFP+ (`B.03`, `B.04`)** | **TRE-PI**, **UFF** & **IFFar** | **ARP nº 21/2026 (TRE-PI)** / **PE TIC 90.076/2025 (UFF)** / **ARP 684/2025 (IFFar)** | Switches gerenciáveis 48 portas Gigabit PoE+ com uplinks 10G SFP+ e garantia | [Buscar Atas Switches 48p (PNCP)](https://pncp.gov.br/app/atas?q=switch+48+portas+poe&status=vigente) |
| **Access Points Wi-Fi 6 (`B.05`)** | **UFSM** & **UFPR** | **PE nº 90002/2026 (UFSM)** / **ARP nº 68/2025 (UFPR)** | Access Points corporativos internos Wi-Fi 6 + suporte/garantia estendida | [Buscar Atas AP Wi-Fi 6 (PNCP)](https://pncp.gov.br/app/atas?q=access+point+wifi+6&status=vigente) |
| **No-Breaks Senoidais 3 kVA Rack (`A.02`, `B.07`, `C.09`)** | **TJCE**, **TCE-SE** & **Codevasf** | **ARP nº 45/2026 (TJCE)** / **SRP TCE-SE 3000VA** / **Aviso 146/2026 (Codevasf)** | No-Breaks online dupla conversão 3.000 VA formato Rack 2U + réguas/PDUs | [Buscar Atas Nobreak 3kVA (PNCP)](https://pncp.gov.br/app/atas?q=nobreak+3000va+rack&status=vigente) |
| **Cabeamento Cat.6, Patch Panels e Fibra (`C.01`–`C.12`)** | **DNIT**, **TCDF**, **CLDF** & **FEST/UFES** | **Ata DNIT `04892707000100-1-000453/2025-000002`** / **TCDF PE 90010/2026** / **Edital FEST 011/2025** | Cabos UTP Cat.6 CM, Patch Panels 24p, conectores, fibra óptica e acessórios | [Ata DNIT (PNCP)](https://pncp.gov.br/app/atas/04892707000100/2025/453/2) · [Edital TCDF (PNCP)](https://pncp.gov.br/app/editais/00534560000126/2026/14) |
