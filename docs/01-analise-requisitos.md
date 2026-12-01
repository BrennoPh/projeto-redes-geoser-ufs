# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DEPARTAMENTO DE COMPUTAÇÃO (DCOMP) | DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES (2026.2)
### ENTREGÁVEL 01: ANÁLISE DE REQUISITOS E ESTUDO DE VIABILIDADE

---

| Informação | Detalhe |
| :--- | :--- |
| **Título do Projeto** | Implantação de Infraestrutura de Cabeamento Estruturado e Gateway de Acesso Remoto Seguro Pangolin para os Laboratórios Multiusuários do GEOSER |
| **Responsável Técnico** | Brenno Phelipe Silva dos Santos |
| **Instituição Contratante** | Fundação Universidade Federal de Sergipe (UFS) – Campus São Cristóvão |
| **Cliente / Beneficiário** | Grupo de Estudos e Pesquisa em Geoprocessamento (GEOSER) |
| **Edital de Referência** | Edital de Seleção Pública de Fornecedores nº 011/2025 – FEST / UFES |
| **Normas Técnicas Aplicadas** | ABNT NBR 14565, ABNT NBR 14705, ANSI/TIA-568.2-D, ISO/IEC 11801, RFC 4301, WireGuard Protocol |
| **Versão / Data** | Versão 2.0 – Ano Acadêmico 2026/2 |

---

## 1. DEFINIÇÃO INICIAL DO ESCOPO E PRINCIPAIS OBJETIVOS

### 1.1. Levantamento da Estrutura Físico-Lógica
O projeto abrange a infraestrutura completa de conectividade, cabeamento estruturado e acesso remoto distribuído para **duas salas localizadas em dois edifícios distintos** do campus universitário, espelhando os quantitativos e especificações técnicas do Edital FEST nº 011/2025:

1. **Laboratório 1 – Sala 101 (Edifício CT-09)**:
   - **Área e Finalidade**: Sala destinada a desenvolvimento avançado de modelos geoespaciais, servidores de mapas/banco de dados espaciais (GeoServer e PostgreSQL/PostGIS), nó central do Gateway Pangolin e estações de pesquisa de alta densidade.
   - **Densidade de Conectividade**: **49 pontos de rede de dados Cat.6** em módulos RJ-45 fêmea para mobiliário técnico (`DADOS 901` a `DADOS 949`).
   - **Infraestrutura de Telecomunicações**: 1 Rack de Parede Fechado Padrão 19" (`24U x 570 mm`), equipado com 2 Patch Panels Cat.6 de 24 portas RJ-45/IDC, 8 organizadores de cabos horizontais 1U, 8 painéis frontais cegos 1U, 2 bandejas fixas 1U, calha com 6 tomadas 20A e passagem estruturada.
   - **Backbone e Entradas**: 15 links de entrada dedicados (fibra óptica monomodo e/ou cabo Cat.6) interligados ao backbone do campus.

2. **Laboratório 2 – Sala 201 (Edifício CT-12)**:
   - **Área e Finalidade**: Laboratório de informática com **72,63 m²** projetado para treinamento, aulas práticas e estações de trabalho colaborativas para **48 postos** (47 pesquisadores/alunos distribuídos em bancadas laterais e ilhas centrais duplas + 1 mesa plataforma docente), incluindo conformidade de acessibilidade para cadeirantes (PCD).
   - **Densidade de Conectividade**: **48 pontos de rede de dados Cat.6** em módulos RJ-45 fêmea instalados em eletrocalhas embutidas no mobiliário (`DADOS 1201` a `DADOS 1248`).
   - **Infraestrutura de Telecomunicações**: 1 Rack de Parede Fechado Padrão 19" (`24U x 570 mm`), 2 Patch Panels Cat.6 de 24 portas, 8 guias de cabos horizontais, calha de tomadas 20A e Switch Gerenciável Gigabit PoE+ de 48 portas com uplinks SFP+ de 10 Gbps em fibra óptica.
   - **Backbone e Entradas**: 15 links de entrada dedicados interligando ao anel óptico da UFS e ao nó central no CT-09.

3. **Infraestrutura de Passagem Civil e Proteção**:
   - Total de **97 pontos de rede horizontal Cat.6** utilizando cabos de 4 pares trançados U/UTP homologados **ABNT NBR 14705 tipo CM** (não propagadores de chama, referência Furukawa Multilan/Prysmian) — somando **1.330,5 metros** lançados (`641,5 m` no CT-09 e `689,0 m` no CT-12).
   - Instalação **100% embutida** em alvenaria, forro/teto e piso, utilizando novas tubulações de eletrodutos de **PVC rígido roscável antichama** (diâmetros de `1"` / 32 mm e `1.1/2"` / 50 mm), com abertura e recomposição de rasgos em alvenaria, caixas de passagem (`40x40 cm` em alumínio, `300x300x80 mm`, `4"x4"` e `4"x2"` em PVC) conforme planilha orçamentária do Edital FEST nº 011/2025.

```mermaid
flowchart TD
    subgraph Backbone_UFS["Backbone Central da Universidade Federal de Sergipe (RNP / PoP-SE)"]
        CoreRouter["Roteador Core UFS / Firewall de Borda"]
    end

    subgraph CT09["Prédio CT-09 - Sala 101 (49 Pontos Cat.6 | Servidores e Pesquisa)"]
        Rack09["Rack Fechado 24U (CT-09)"]
        SW09["Switch L3 Gerenciável 48p GbE + 4x SFP+ 10Gbps"]
        PangolinSrv["Servidor Bare-Metal 1U: Pangolin Gateway"]
        GeoSrv["Servidor 2U: GeoServer / PostGIS"]
        WS_09["Workstations Pesquisa Avançada (Sala 101)"]
    end

    subgraph CT12["Prédio CT-12 - Sala 201 (48 Pontos Cat.6 | 72,63 m²)"]
        Rack12["Rack Fechado 24U (CT-12)"]
        SW12["Switch Acesso 48p GbE PoE+ + Uplinks 10Gbps"]
        WS_12["48 Estações de Trabalho (47 Alunos/Pesquisadores + 1 Docente)"]
    end

    CoreRouter <== "Fibra Óptica 10 Gbps" ==> SW09
    CoreRouter <== "Fibra Óptica 10 Gbps" ==> SW12
    SW09 <== "Backbone Inter-Prédios (Fibra Monomodo 220m - 20 Gbps LACP)" ==> SW12

    Rack09 --- SW09
    SW09 --- PangolinSrv
    SW09 --- GeoSrv
    SW09 --- WS_09

    Rack12 --- SW12
    SW12 --- WS_12
```

### 1.2. Cultura Organizacional e Restrições da Instituição (DTI/UFS)
A UFS opera em modelo acadêmico multiusuário, com pesquisadores, pós-graduandos, alunos de graduação e docentes trabalhando presencialmente, de casa e em coletas de campo. Contudo, as diretrizes de segurança da Diretoria de Tecnologia da Informação (DTI/UFS) impõem restrições rigorosas de projeto:

* **Proibição de Port Forwarding Direto**: É terminantemente vedado expor portas administrativas ou de acesso remoto (como TCP `3389` RDP, TCP `22` SSH ou TCP `5432` PostGIS) diretamente nos endereços públicos de borda.
* **Bloqueio de Serviços Inseguros**: Tráfego sem criptografia fim-a-fim ou sem autenticação forte é descartado pelo firewall perimetral da universidade.
* **Soberania e Rastreabilidade Local**: Todo acesso remoto às estações de alta performance do GEOSER deve ser individualizado, auditável por logs e protegido por duplo fator de autenticação (MFA), sem depender de alterações estruturais em diretórios externos da universidade (LDAP/Keycloak).

### 1.3. Caracterização Clara das Necessidades do Cliente (GEOSER)

> [!IMPORTANT]
> **O Gargalo de Dados Massivos e Hardware Gráfico**:
> As ferramentas operadas pelo GEOSER (**QGIS**, **ArcGIS Pro**, **GeoServer**, **PostgreSQL/PostGIS**, **GRASS GIS** e pipelines em **Python/GDAL/Rasterio/R**) processam mosaicos de imagens orbitais de alta resolução (Sentinel-2, Landsat-9, CBERS-4A) e nuvens de pontos LiDAR cujos projetos ultrapassam frequentemente **15 GB a 80 GB por cena**.
>
> * **Abordagem Tradicional (Inviável)**: Baixar dezenas de gigabytes pela internet residencial do pesquisador leva horas ou dias, satura o link doméstico, expõe dados sensíveis fora do campus e esbarra na incapacidade de notebooks comuns executarem renderizações e modelos pesados sem GPU dedicada.
> * **Solução Arquitetural Adotada**: O processamento permanece **100% on-premises** nas Workstations e no servidor GeoServer/PostGIS interligados na LAN Gigabit/10Gbps dos laboratórios CT-09 e CT-12.
> * **Papel do Pangolin Gateway (`fosrl/pangolin`)**: Implantado em um **servidor físico 1U Bare-Metal dedicado**, atua como gateway Zero-Trust e proxy reverso tunelado sobre WireGuard. O pesquisador remoto envia apenas comandos interativos e recebe streaming codificado de tela/terminal pelo navegador web (consumo de apenas **2 a 8 Mbps**), sem precisar instalar clientes VPN complexos ou expor portas na internet.

---

## 2. ESTUDO DE VIABILIDADE

### 2.1. Análise Quantitativa Técnico-Econômica (CAPEX vs. OPEX)
Comparou-se o custo de hospedagem integral das estações gráficas em nuvem pública (AWS) frente à implantação híbrida on-premises utilizando a infraestrutura do Edital FEST nº 011/2025 somada ao servidor físico dedicado do Pangolin.

#### Cenário A: Infraestrutura 100% em Nuvem Comercial (AWS)
* **Demanda**: 48 postos simultâneos de processamento SIG com aceleração gráfica.
* **Instância Equivalente**: AWS EC2 `g4dn.xlarge` (4 vCPUs, 16 GB RAM, 1 GPU NVIDIA T4 16 GB, SSD NVMe 125 GB) — custo referência On-Demand: **US\$ 0,526/hora**.
* **Utilização Estimada**: 48 estações operando 8 horas/dia útil (~176 horas/mês):
  $$\text{Computação} = 48 \times 176\text{ h} \times \text{US\$ } 0,526 = \text{US\$ } 4.443,65\text{ / mês}$$
* **Custos Complementares**:
  * Armazenamento compartilhado para 10 TB de rasters/ortomosaicos (EFS/EBS): **~US\$ 300,00/mês**.
  * Transferência de saída (*Egress Data Transfer* ~3 TB/mês a US\$ 0,09/GB): **~US\$ 270,00/mês**.
* **Custo Mensal Total (Cenário A)**: **~US\$ 5.013,65/mês** ($\approx$ **R\$ 28.076,00/mês**, câmbio base R\$ 5,60).
* **Desembolso Anual Recorrente (OPEX Puro)**: **R\$ 336.912,00/ano** (sem geração de patrimônio para a UFS).

#### Cenário B: Infraestrutura On-Premises CT-09/CT-12 + Gateway Pangolin (Proposta)
* **Infraestrutura Civil e Cabeamento Estruturado**: Contemplada no Edital FEST nº 011/2025 para as Salas 101 e 201 (investimento único de adequação física).
* **Servidor Gateway de Acesso Remoto (Hardware Físico 1U Bare-Metal)**: Servidor Enterprise de prateleira (ex.: Dell PowerEdge / HPE ProLiant 1U, 8 núcleos, 32 GB RAM ECC, 2x SSD NVMe em RAID-1, fontes redundantes hot-plug, 2x 10GbE SFP+): **R\$ 18.000,00** (CAPEX único) + Nobreak 2U dedicado (**R\$ 6.000,00**).
* **Licenciamento de Software**: Stack 100% Software Livre (**Ubuntu Server LTS**, **Docker**, **Pangolin AGPL-3.0**, **Traefik**, **WireGuard**, **GeoServer/PostGIS**), eliminando licenças por usuário (economia adicional frente a Citrix/VMware Horizon).
* **Estações de Trabalho**: Workstations com GPUs dedicadas já vinculadas aos projetos de fomento do GEOSER (CNPq/CAPES/FAPITEC/FINEP).
* **Custo Operacional Mensal (OPEX)**: Energia elétrica e climatização dos racks e estações ($\approx$ **R\$ 1.850,00/mês**).

```mermaid
xychart-beta
    title "Comparativo de Custo Total Acumulado em 24 Meses (R$ Milhares)"
    x-axis ["Mês 1", "Mês 6", "Mês 12", "Mês 18", "Mês 24"]
    y-axis "Custo Acumulado (R$ Mil)" 0 --> 700
    line "Cenário A: Nuvem AWS (OPEX Recorrente)" [28, 168, 336, 505, 673]
    line "Cenário B: On-Premises + Pangolin (Proposta)" [24, 33, 44, 55, 66]
```

> [!TIP]
> **Viabilidade Econômica Comprovada**:
> O investimento inicial no gateway local amortiza-se já no **primeiro mês** de operação quando comparado à locação de instâncias GPU em nuvem, gerando uma **economia acumulada superior a R\$ 607.000,00 em 24 meses** e protegendo a universidade contra variação cambial e bloqueios orçamentários de custeio.

### 2.2. Viabilidade Técnica e Prova de Conceito (PoC na AWS e Docker Local)
Para validar o funcionamento antes da implantação física nos prédios CT-09 e CT-12:
1. **Ambiente Cloud Piloto (AWS)**: Uma única instância de baixo custo (`t4g.small` Graviton2, custo marginal < US\$ 13/mês) operando Docker + Pangolin em uma VPC isolada (`10.99.0.0/16`) valida firewall, estabelecimento de túnel WireGuard, emissão de certificados TLS e acesso remoto autenticado por MFA/TOTP.
2. **Critérios de Aceitação Técnica Validados**:
   * **Estabelecimento de Túnel**: Handshake WireGuard estável em porta UDP `51820` sem necessidade de abertura de portas internas da LAN.
   * **Latência e Banda**: Streaming interativo de terminal Web SSH/RDP abaixo de 45 ms em rede regional e consumo médio de 3 a 6 Mbps em renderização no QGIS/WebGIS.
   * **Reproducibilidade**: Infraestrutura como Código (IaC) validada em ambiente multi-container local (`/iac`).

### 2.3. Matriz de Riscos e Salvaguardas

| Risco Identificado | Probabilidade | Impacto | Ação de Salvaguarda e Mitigação |
| :--- | :---: | :---: | :--- |
| **Oscilação ou Queda de Energia** | Média | Alto | Nobreaks Senoidais Online Dupla Conversão nos Racks (CT-09 e CT-12), quadros elétricos dedicados com DPS Classe II/III (Edital itens 2.11/2.12) e autonomia mínima de 30–45 min. |
| **Ataques Externos / Força Bruta** | Alta | Alto | Arquitetura de túnel reverso (invisibilidade total no Nmap/Shodan), terminação TLS 1.3 via Traefik, middleware Badger Zero-Trust, bloqueio após 5 falhas e MFA/TOTP obrigatório. |
| **Falha de Disco ou Fonte no Servidor Gateway** | Baixa | Alto | Hardware Bare-Metal 1U com fontes redundantes hot-plug, armazenamento em RAID-1 por hardware e backup diário automatizado do SQLite e chaves WireGuard. |
| **Gargalo no Link Inter-Prédios** | Baixa | Médio | Backbone em fibra óptica monomodo com uplinks 10GBASE-LR/SR e agregação LACP (802.3ad) provendo 20 Gbps entre CT-09 e CT-12. |
| **Queda da Internet do Pesquisador** | Média | Baixo | Execução de scripts e renderizações permanece ativa no host físico do laboratório; ao reconectar, o usuário retoma a sessão exatamente do mesmo ponto. |

---

## 3. NECESSIDADES DO USUÁRIO E DA ORGANIZAÇÃO EM COMUNICAÇÃO DE DADOS

### 3.1. Aplicações Corporativas e Científicas Utilizadas
* **Softwares Desktop SIG**: QGIS 3.34+ LTR, ArcGIS Pro, GRASS GIS.
* **Armazenamento e Publicação Espacial**: PostgreSQL 16 + PostGIS 3.4, GeoServer (serviços OGC WMS 1.3.0, WFS 2.0, WCS e GeoJSON sob CRS `EPSG:4674` SIRGAS 2000).
* **Ciência de Dados e Automação**: Python 3.12 (`GDAL`, `Rasterio`, `GeoPandas`, `PyTorch`), R Spatial.
* **Protocolos de Acesso e Tunelamento**: HTTPS (TLS 1.3), WireGuard (UDP), SSH (Web Terminal e CLI), RDP/VNC encapsulados.

### 3.2. Requisitos de Tráfego e Dimensionamento de Banda

| Fluxo de Tráfego | Origem ➔ Destino | Perfil de Carga | Requisito Mínimo de Rede |
| :--- | :--- | :--- | :--- |
| **Leste-Oeste (LAN Interna)** | Workstations (CT-12 / CT-09) ⇄ GeoServer / PostGIS | Leitura intensiva de imagens raster (15–80 GB), consultas SQL espaciais | Acesso **1 Gbps** por ponto Cat.6 + Backbone **10 Gbps / 20 Gbps LACP** |
| **Norte-Sul (WAN Remota)** | Pesquisadores (Casa / Campo) ⇄ Pangolin Gateway | Streaming interativo de tela (2–8 Mbps/sessão) e WebGIS leve | 48 sessões simultâneas × 4 Mbps média = **~192 Mbps simétricos** (atendido pelo link RNP/UFS) |
| **Túnel Reverso Site-to-Gateway** | Site Connector (LAN) ➔ Gerbil/Pangolin | Controle WebSocket + Encapsulamento WireGuard UDP (`ChaCha20-Poly1305`) | Baixa latência (< 15 ms em campus / < 50 ms externo) e MTU ajustado (1420 bytes) |

### 3.3. Requisitos de Segurança, Confiabilidade e Escalabilidade
1. **Autenticação Autônoma e MFA/TOTP (RFC 6238)**: Banco local de usuários no Pangolin com hashing **Argon2id**, segregado de sistemas institucionais externos, garantindo operação contínua inclusive para pesquisadores visitantes externos, bolsistas e pós-doutorandos.
2. **Controle de Acesso Baseado em Papéis (RBAC)**:
   * **Administrador (Docentes/DTI-GEOSER)**: Acesso integral aos ativos de gerência (VLAN 10), servidores e políticas do Pangolin.
   * **Pesquisador Pleno (Pós-Graduação)**: Acesso às estações da Sala 101 (VLAN 30) e leitura/escrita no GeoServer/PostGIS (VLAN 20).
   * **Discente (Graduação/Treinamento)**: Acesso restrito exclusivamente às estações da Sala 201 (VLAN 40) e consulta aos serviços WMS publicados, bloqueado de acessar gerência ou infraestrutura.
3. **Escalabilidade Modular**: Novos laboratórios ou grupos de pesquisa do Centro de Ciências Exatas e Tecnologia (CCET/UFS) podem ser integrados criando novas VLANs e novos *Sites* no Pangolin sem alterar a arquitetura de borda.
