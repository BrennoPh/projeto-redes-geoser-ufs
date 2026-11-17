# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DEPARTAMENTO DE COMPUTAÇÃO / ENGENHARIA DE COMPUTAÇÃO
### DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES
**PROJETO EXECUTIVO DE INFRAESTRUTURA DE REDES E ACESSO REMOTO SEGURO**

---

| Informação | Detalhe |
| :--- | :--- |
| **Título do Projeto** | Implantação de Infraestrutura de Cabeamento Estruturado e Gateway de Acesso Remoto Seguro Pangolin para os Laboratórios Multiusuários do GEOSER |
| **Responsável Técnico** | Brenno Phelipe Silva dos Santos |
| **Instituição Contratante** | Fundação Universidade Federal de Sergipe (UFS) |
| **Cliente / Beneficiário** | Grupo de Estudos e Pesquisa em Geoprocessamento (GEOSER) |
| **Edital de Referência** | Edital de Seleção Pública de Fornecedores nº 011/2025 – FEST / UFES |
| **Normas Técnicas Aplicadas** | ABNT NBR 14565, ABNT NBR 14705, ANSI/TIA-568.2-D, ISO/IEC 11801, RFC 4301, WireGuard Protocol |
| **Versão / Ano** | Versão 1.0 – Ano Acadêmico 2026/2 |

---

## 1. DEFINIÇÃO INICIAL DO ESCOPO E PRINCIPAIS OBJETIVOS

### 1.1. Levantamento da Estrutura Físico-Lógica
O projeto abrange a infraestrutura completa de conectividade e processamento distribuído para **duas salas localizadas em dois edifícios distintos** no campus universitário, espelhando os parâmetros técnicos do Edital FEST nº 011/2025:

1. **Laboratório 1 – Sala 101 (Edifício CT-09)**:
   - **Área e Finalidade**: Sala destinada a desenvolvimento avançado de modelos, servidores de mapas/banco de dados espaciais e estações de alta densidade de processamento.
   - **Densidade de Conectividade**: **49 pontos de rede de dados Cat.6** em módulos para mobiliário.
   - **Infraestrutura de Telecomunicações**: 1 Rack de Parede Fechado Padrão 19" (24U x 570 mm), equipado com 2 Patch Panels Cat.6 de 24 portas RJ-45/IDC, 8 organizadores de cabos horizontais 1U, calha com 6 tomadas 20A, bandejas fixas e passagem estruturada.
   - **Backbone e Entradas**: 15 links de entrada dedicados (cabo Cat.6 e/ou fibra óptica monomodo) conectados ao backbone do campus.

2. **Laboratório 2 – Sala 201 (Edifício CT-12)**:
   - **Área e Finalidade**: Sala de 72,63 m² projetada para treinamento, aulas práticas e estações de trabalho colaborativas para 48 postos (47 pesquisadores/alunos + 1 mesa docente de coordenação), incluindo conformidade de acessibilidade para cadeirantes.
   - **Densidade de Conectividade**: **48 pontos de rede de dados Cat.6** em módulos instalados em calhas de mobiliário técnico.
   - **Infraestrutura de Telecomunicações**: 1 Rack de Parede Fechado Padrão 19" (24U x 570 mm), 2 Patch Panels Cat.6 de 24 portas, guias de cabos horizontais, calha de tomadas 20A e switch gerenciável Gigabit PoE de 48 portas com uplinks de 10 Gbps em fibra.
   - **Backbone e Entradas**: 15 links de entrada dedicados interligando ao anel óptico da UFS.

3. **Infraestrutura de Passagem Civil e Proteção**:
   - Total de **97 pontos de rede horizontal Cat.6** com cabos de 4 pares trançados U/UTP homologados NBR 14705 tipo CM (não propagadores de chama, referência Furukawa Multilan).
   - Instalação 100% embutida em alvenaria e pisos, utilizando novas tubulações de eletrodutos de PVC rígido roscável antichama (diâmetros de 3/4", 1" e 1.1/2") com corte e recomposição de alvenaria conforme planilha orçamentária do Edital FEST (itens 1.10/2.10 e 1.19/2.17).

```mermaid
flowchart TD
    subgraph Backbone_UFS["Backbone Central da Universidade Federal de Sergipe"]
        CoreRouter["Roteador Core UFS / Firewall de Borda"]
    end

    subgraph CT09["Prédio CT-09 - Sala 101 (Pesquisa e Servidores)"]
        Rack09["Rack Fechado 24U (CT-09)"]
        SW09["Switch Gerenciável 48 Portas GbE + Uplinks 10Gbps"]
        PangolinSrv["Servidor Gateway Pangolin"]
        GeoSrv["Servidor GeoServer / PostGIS"]
        WS_09["Workstations de Geoprocessamento (Sala 101)"]
    end

    subgraph CT12["Prédio CT-12 - Sala 201 (Treinamento e Pesquisa)"]
        Rack12["Rack Fechado 24U (CT-12)"]
        SW12["Switch Gerenciável 48 Portas GbE + Uplinks 10Gbps"]
        WS_12["48 Estações de Trabalho (Sala 201: 47 Alunos + 1 Prof)"]
    end

    CoreRouter <== "Fibra Óptica 10 Gbps" ==> SW09
    CoreRouter <== "Fibra Óptica 10 Gbps" ==> SW12
    SW09 <== "Link Inter-Prédios (Fibra 10 Gbps)" ==> SW12

    Rack09 --- SW09
    SW09 --- PangolinSrv
    SW09 --- GeoSrv
    SW09 --- WS_09

    Rack12 --- SW12
    SW12 --- WS_12
```

### 1.2. Levantamento da Cultura, Políticas e Normativas da Organização
A UFS possui uma cultura acadêmica fundamentada no compartilhamento multiusuário de recursos, onde estudantes de graduação, pós-graduação e docentes realizam pesquisas tanto presencialmente quanto em regime híbrido e coletas em trabalho de campo.

Entretanto, as políticas de segurança da Diretoria de Tecnologia da Informação (DTI/UFS) impõem restrições rigorosas:
* **Vedação de Abertura Indiscriminada de Portas (Port Forwarding)**: É terminantemente proibido mapear portas externas diretamente para IPs internos da rede local (ex.: abrir portas 3389 para RDP ou 22 para SSH diretamente na borda).
* **Bloqueio de Serviços Inseguros**: Protocolos sem autenticação forte ou sem criptografia fim-a-fim são bloqueados no firewall perimetral.
* **Necessidade de Rastreabilidade**: Todo acesso a ativos computacionais com poder de cálculo intensivo deve ser individualizado, autenticado e auditável por logs de auditoria.

### 1.3. Caracterização Clara e Inequívoca das Necessidades do Cliente (GEOSER)
O Grupo de Estudos e Pesquisa em Geoprocessamento (GEOSER) enfrenta um problema crítico de arquitetura e conectividade:

> [!IMPORTANT]
> **O Gargalo Crítico de Dados e Latência**:
> As aplicações do GEOSER (QGIS, ArcGIS Pro, GeoServer, PostgreSQL com extensão PostGIS, bibliotecas Python GDAL/Rasterio/PyTorch) manipulam bases cartográficas matriciais compostas por cenas completas de satélites (Sentinel-2, Landsat-9, CBERS) e nuvens de pontos LiDAR de alta resolução, gerando mosaicos individuais que frequentemente ultrapassam **15 GB a 80 GB por projeto**.
> 
> * **Tentativa Tradicional (Inviável)**: Fazer o pesquisador transferir esses arquivos gigabytes/terabytes pela internet doméstica (uplinks/downlinks limitados e assimétricos) para rodar o processamento em seu notebook pessoal resulta em tempos de download proibitivos (horas ou dias), saturação do link residencial, risco de corrupção de dados e impossibilidade física de execução devido à falta de hardware gráfico especializado no computador do aluno.
> * **A Solução Proposta**: O processamento pesado deve ocorrer **100% on-premises** nas Workstations de alta performance equipadas com GPUs dedicadas e nós de banco PostGIS/GeoServer instalados na LAN de alta velocidade (1 Gbps / 10 Gbps) dos laboratórios.
> * **O Papel do Pangolin**: O software **Pangolin** (`fosrl/pangolin`) é implantado como Gateway de Acesso Remoto Seguro e Proxy Reverso Tunelado. Em vez de transferir dados brutos pela WAN, o pesquisador remoto transmite apenas sinais interativos (teclado e mouse) e recebe um stream codificado de tela (RDP/VNC/Web terminal) de baixíssima largura de banda (de 2 a 8 Mbps), viabilizando trabalho fluido de qualquer lugar com segurança Zero-Trust.

---

## 2. ESTUDO DE VIABILIDADE

### 2.1. Análise Quantitativa de Custo/Benefício (CAPEX vs. OPEX)
Foi realizada uma avaliação financeira comparando a contratação de instâncias aceleradas por GPU em nuvem pública (AWS) contra a modernização física com servidores dedicados e estações locais atendidas pelo Pangolin Gateway.

#### Cenário A: Infraestrutura 100% em Nuvem Comercial (AWS)
* **Demanda**: Atendimento a 48 postos de trabalho dedicados para o laboratório e pesquisadores externos.
* **Instância Computacional Recomendada**: AWS EC2 `g4dn.xlarge` (4 vCPUs, 16 GB RAM, 1 GPU NVIDIA T4 16GB, disco SSD 125 GB nvme) – requisito mínimo para QGIS/ArcGIS Pro e processamento raster.
* **Custo por Hora (Região us-east-1 / sa-east-1)**: ~US\$ 0,526 / hora (On-Demand us-east-1).
* **Consumo Estimado**: 48 pesquisadores utilizando 8 horas por dia útil (~176 horas/mês):
  $$\text{Custo de Computação} = 48 \times 176 \text{ h} \times \text{US\$ } 0,526 = \text{US\$ } 4.443,65 \text{ / mês}$$
* **Custos Adicionais**:
  * Armazenamento Compartilhado (Amazon EFS / EBS para 10 TB de dados de satélite): ~US\$ 300,00 / mês.
  * Tráfego de Saída de Dados (Egress Data Transfer ~3 TB/mês a US\$ 0,09/GB): ~US\$ 270,00 / mês.
* **Custo Total Mensal (Cenário A)**: **~US\$ 5.013,65 / mês** ($\approx$ **R\$ 28.076,00 / mês**, considerando taxa de câmbio de R\$ 5,60).
* **Custo Anual Recorrente (OPEX Puro)**: **R\$ 336.912,00 / ano**.

#### Cenário B: Infraestrutura Híbrida On-Premises com Pangolin (Proposta)
* **Reforma e Infraestrutura Física**: Conforme orçado no Edital FEST nº 011/2025 para as Salas 101 e 201 (eletrodutos, cabeamento Cat.6, caixas, racks 24U, patch panels, certificação e mão de obra de adequação civil): investimento único (CAPEX) amortizado pela universidade.
* **Servidor Gateway de Acesso (Hardware Físico Bare-Metal Dedicado)**:
  * Servidor Rack 1U dedicado (padrão enterprise, ex.: Dell PowerEdge R350 / HPE ProLiant DL20) com processador 8 núcleos / 16 threads, 32 GB RAM DDR4 ECC, fontes de alimentação redundantes hot-plug, 2 discos SSD NVMe em RAID-1 (espelhamento local para sistema operacional, banco de dados e logs) e 2 interfaces de rede 10Gbps SFP+: investimento único de aproximadamente **R\$ 18.000,00**.
* **Software**: Pangolin Gateway sob licença Open Source (AGPL-3.0), sem custos de licenciamento por usuário (zero custo de licenças proprietárias como Citrix ou VMware Horizon).
* **Workstations do Laboratório**: Estações com GPUs dedicadas já alocadas pelo grupo GEOSER e projetos de fomento à pesquisa da UFS (FAPITEC/CNPq/FINEP).
* **Custo Operacional Mensal (OPEX)**: Manutenção de energia elétrica e refrigeração dos dois laboratórios ($\approx$ **R\$ 1.850,00 / mês**).

```mermaid
xychart-beta
    title "Comparativo de Custo Acumulado em 24 Meses (R$)"
    x-axis ["Mês 1", "Mês 6", "Mês 12", "Mês 18", "Mês 24"]
    y-axis "Custo Total Acumulado (R$ Mil)" 0 --> 700
    line "Cenário A: Nuvem AWS (OPEX Alto)" [28, 168, 336, 505, 673]
    line "Cenário B: On-Premises + Pangolin (Proposta)" [18, 29, 40, 51, 62]
```

> [!TIP]
> **Conclusão Econômica da Viabilidade**:
> A solução On-Premises com Gateway Pangolin gera uma **economia acumulada superior a R\$ 600.000,00 em 2 anos**, além de eliminar o risco cambial (dólar) característico de serviços de nuvem pública para instituições federais.

### 2.2. Prova de Conceito (PoC) na Nuvem (AWS)
Antes da virada de chave definitiva no campus da UFS, foi planejado um ambiente controlado de testes na AWS para homologação funcional do Pangolin:

1. **Topologia da PoC**:
   - Criação de uma VPC isolada (`10.99.0.0/16`) com uma subnet pública e uma privada.
   - Instalação de uma instância EC2 `t4g.small` (Processador Graviton2, baixo custo) executando o Pangolin Server via contêiner Docker oficial.
   - Uma estação piloto simulada dentro da subnet privada acessível via RDP e SSH.
2. **Critérios de Aceite Homologados no Teste Piloto**:
   - **Criptografia e Estabelecimento de Túnel**: Handshake e tráfego estável com protocolo WireGuard sem perda de pacotes.
   - **Controle de Acesso Zero-Trust**: Autenticação com senhas fortes e duplo fator (MFA/TOTP) via aplicativo móvel (Google Authenticator / Aegis).
   - **Throughput e Latência**: Streaming de tela RDP via browser mantendo latência fim-a-fim inferior a 45 ms e uso de banda estável entre 3 Mbps e 6 Mbps em operações com o QGIS renderizando mapas densos.

### 2.3. Matriz de Riscos e Salvaguardas

| Risco Identificado | Probabilidade | Impacto | Ação de Salvaguarda / Mitigação Técnica |
| :--- | :---: | :---: | :--- |
| **Queda de Energia no Campus** | Média | Alto | Instalação de No-breaks Senoidais Online de Dupla Conversão nos Racks (Sala 101 e Sala 201), garantindo 45 min de autonomia e desligamento graceful seguro. |
| **Saturação do Link de Internet** | Média | Médio | Implementação de QoS com priorização DSCP para pacotes UDP do WireGuard/Pangolin e limitação de taxa (rate limiting) para downloads secundários. |
| **Ataque de Força Bruta / DDoS** | Alta | Alto | Ocultação do perímetro através de arquitetura de túnel reverso do Pangolin; ativação de Fail2ban e exigência estrita de MFA/TOTP. |
| **Falha Física no Servidor Gateway** | Baixa | Alto | Fontes de alimentação redundantes hot-plug no servidor físico 1U, espelhamento de discos em RAID-1 por hardware e rotina de backup diário automatizado das chaves de criptografia e do banco de usuários local para armazenamento secundário. |

---

## 3. ANÁLISE DE REQUISITOS TÉCNICOS

### 3.1. Requisitos de Comunicação de Dados

#### Tráfego Leste-Oeste (LAN Interna)
* **Perfil do Tráfego**: Comunicação massiva entre as estações de trabalho e os servidores de armazenamento cartográfico (PostGIS e GeoServer).
* **Capacidade de Comutação**: Switches com portas Gigabit Ethernet (10/100/1000 Mbps) padrão 802.3ab e capacidade de encaminhamento non-blocking na matriz de comutação.
* **Uplinks de Alta Velocidade**: Conexão entre os switches dos prédios CT-09 e CT-12 através de **módulos ópticos 10GBASE-SR (SFP+)** com agregação de link (LACP - 802.3ad) para garantir 20 Gbps agregados, permitindo que consultas SQL espaciais pesadas e leitura de ortomosaicos rodem instantaneamente sem gargalos no backbone.

#### Tráfego Norte-Sul (WAN / Acesso Remoto)
* **Perfil do Tráfego**: Fluxo de pacotes encapsulados pelo túnel WireGuard do Pangolin entre o pesquisador externo e o gateway do laboratório.
* **Dimensionamento de Banda por Sessão**:
  * Sessão RDP/Streaming 1080p a 30 fps com aceleração gráfica: pico de 6,5 Mbps; média de 3,5 Mbps.
  * Demanda simultânea plena para a Sala 201 (48 conexões ativas):
    $$\text{Banda Total Requerida} = 48 \times 4 \text{ Mbps (média)} \approx 192 \text{ Mbps simétricos}$$
  * A UFS disponibiliza conexão Gigabit pelo PoP-SE/RNP, atendendo com ampla folga à demanda projetada.

```mermaid
flowchart LR
    subgraph UsuarioExterno["Ambiente Remoto (Casa / Campo)"]
        UserPC["Notebook / Celular do Pesquisador"]
        PangolinClient["Navegador Web / Pangolin Client (MFA + WireGuard)"]
    end

    subgraph PerimetroInternet["Internet / Borda"]
        FirewallUFS["Firewall Institucional UFS (Nenhuma Porta de Entrada Aberta)"]
    end

    subgraph NuvemOuBorda["Borda Interna UFS"]
        PangolinGW["Servidor Pangolin Gateway (fosrl/pangolin)"]
    end

    subgraph RedeLaboratorios["LAN Interna - VLANs Seguras"]
        SW_Core["Switch Core / Distribuição L2/L3"]
        subgraph CT09_Inside["Sala 101 - CT-09"]
            DB_Geo["Servidor PostGIS / GeoServer (VLAN 20)"]
            WS_Dev["Workstations Pesquisa (VLAN 30)"]
        end
        subgraph CT12_Inside["Sala 201 - CT-12"]
            WS_Lab["48 Workstations Alunos/Prof (VLAN 40)"]
        end
    end

    UserPC --> PangolinClient
    PangolinClient == "Túnel WireGuard Seguro (UDP Criptografado)" ==> FirewallUFS
    FirewallUFS ==> PangolinGW
    PangolinGW -->|"Reverse Proxy / RDP / VNC / SSH"| SW_Core
    SW_Core --> DB_Geo
    SW_Core --> WS_Dev
    SW_Core --> WS_Lab
```

### 3.2. Requisitos de Segurança da Informação

#### Arquitetura Zero-Trust com o Pangolin
1. **Invisibilidade Perimetral**: O Pangolin opera através de túnel reverso seguro iniciado internamente pelo agente de borda. Isso significa que **nenhuma porta externa fica exposta publicamente na internet** no firewall da UFS, neutralizando varreduras por scanners de vulnerabilidade (ex.: Shodan, Nmap).
2. **Criptografia de Última Geração**: Uso do protocolo WireGuard com primitivas criptográficas modernas (ChaCha20 para criptografia simétrica, Poly1305 para autenticação de mensagens e Curve25519 para troca de chaves).
3. **Controle de Acesso Baseado em Papéis (RBAC Local)**:
   * **Perfil Administrador (Docentes/Coordenação GEOSER)**: Acesso total a todas as estações, consoles de monitoramento do Pangolin, servidores de dados espaciais e switches.
   * **Perfil Pesquisador Pleno (Pós-Graduação/GEOSER)**: Acesso restrito e fixo à sua workstation dedicada na Sala 101 e permissões de leitura/escrita no banco PostGIS.
   * **Perfil Discente (Alunos da Sala 201)**: Acesso restrito à bancada atribuída onde realizam as práticas, com isolamento total em relação à gerência da rede.
4. **Autenticação Local Própria com Múltiplo Fator (MFA/TOTP)**:
   * **Banco de Credenciais Próprio e Local**: O Pangolin gerencia um banco de dados interno e autônomo de credenciais criptografadas via algoritmo moderno de hash (*Argon2id* com salt dinâmico), eliminando qualquer dependência de diretórios institucionais externos (como LDAP ou Active Directory da universidade).
   * **MFA Obrigatório via TOTP**: Todos os usuários devem obrigatoriamente associar um aplicativo autenticador RFC 6238 (Google Authenticator, Microsoft Authenticator, Aegis ou chaves FIDO2/WebAuthn) no primeiro login para geração de códigos temporários de 6 dígitos.
   * **Bloqueio Automático e Políticas de Senhas**: Bloqueio de conta após 5 tentativas incorretas, tempo limite de expiração de sessão inativa configurado para 60 minutos e renovação periódica de senhas.

#### Segmentação Lógica em VLANs (IEEE 802.1Q)

```mermaid
graph TD
    SwitchCore["Switch Core / Roteador L3"]
    
    subgraph VLAN10["VLAN 10: Gerência & OOBM (192.168.10.0/24)"]
        SW_Mgmt["Interfaces de Switches, PDUs, Nobreaks"]
    end
    
    subgraph VLAN20["VLAN 20: Servidores & Mapas (192.168.20.0/24)"]
        Pangolin_Node["Pangolin Gateway"]
        GeoServer_Node["GeoServer / PostgreSQL PostGIS"]
    end
    
    subgraph VLAN30["VLAN 30: Lab CT-09 Sala 101 (192.168.30.0/24)"]
        WS_Sala101["Workstations de Pesquisa Avançada"]
    end
    
    subgraph VLAN40["VLAN 40: Lab CT-12 Sala 201 (192.168.40.0/24)"]
        WS_Sala201["48 Estações de Treinamento / Alunos"]
    end

    SwitchCore --> VLAN10
    SwitchCore --> VLAN20
    SwitchCore --> VLAN30
    SwitchCore --> VLAN40
```

### 3.3. Requisitos de Confiabilidade e Tolerância a Falhas
* **Proteção e Autonomia Energética**:
  * Cada sala possui um circuito elétrico trifásico/bifásico dedicado com Quadro de Distribuição individual (Norma DIN, disjuntores curva C e DPS CLAMPER classe II/III contra surtos elétricos, itens 2.11 e 2.12 do Edital).
  * No-break senoidal de 6 kVA instalado no Rack da Sala 101 (CT-09) para suprir o Servidor Gateway Pangolin e os Servidores de Dados.
  * No-break senoidal de 10 kVA no Rack da Sala 201 (CT-12) para manter os switches, roteadores e estações ativas contra apagões repentinos.
* **Persistência de Sessões de Geoprocessamento**:
  * O acesso remoto intermediado pelo Pangolin preserva a sessão do sistema operacional da estação (XFCE/Gnome no Linux ou RDP no Windows). Se a conexão de internet da casa do pesquisador oscilar ou cair, **o script Python de deep learning ou a renderização no QGIS continua rodando no hardware do laboratório**. Ao reconectar, o pesquisador retoma a sessão exatamente do ponto em que parou.

### 3.4. Requisitos de Escalabilidade
* **Padrão Modular**: A adoção do Pangolin em hardware físico dedicado operando com contêineres Docker e orquestração leve permite que outros grupos de pesquisa e faculdades da UFS (ex.: Engenharia Civil, Física, Medicina) sejam adicionados ao gateway criando novos grupos de RBAC e novas VLANs, sem alteração de arquitetura.
* **Autonomia Operacional e Isolamento Institucional**: Ao manter o banco de identidades e MFA 100% locais no servidor físico do laboratório, o GEOSER preserva total soberania sobre o ciclo de vida dos usuários (inclusão de pesquisadores visitantes de outras instituições, pós-doutorandos e alunos especiais de iniciação científica), mantendo o funcionamento ininterrupto mesmo durante janelas de manutenção dos sistemas corporativos da universidade.

---

## 4. MAPEAMENTO TÉCNICO DE ATIVOS E ENDEREÇAMENTO

### 4.1. Inventário Detalhado de Ativos de Rede e Infraestrutura

| Item | Equipamento / Componente | Especificação Técnica Detalhada | Quantidade | Localização |
| :---: | :--- | :--- | :---: | :--- |
| **01** | Rack de Parede Fechado 19" | 24U x 570 mm, padrão 19", porta de vidro temperado e chaves | 2 und | 1 na Sala 101 / 1 na Sala 201 |
| **02** | Switch de Acesso Gerenciável | 48 portas 10/100/1000 Mbps PoE+, 4 portas SFP+ 10Gbps, L2/L3 | 2 und | 1 por rack (CT-09 e CT-12) |
| **03** | Patch Panel Modular Cat.6 | 24 portas RJ-45/IDC Cat.6, 1U, padrão 19" (Ref. Furukawa) | 4 und | 2 por rack |
| **04** | Guia de Cabos Horizontal | 1U, fechado, padrão 19" | 16 und | 8 por rack |
| **05** | Bandeja Simples Fixa | 1U x 290 mm, capacidade 20 kg | 4 und | 2 por rack |
| **06** | Módulos RJ-45 Fêmea (Keystone) | Categoria 6, U/UTP, montagem em calha de mobiliário | 97 und | 49 no CT-09 / 48 no CT-12 |
| **07** | Patch Cords Cat.6 (2,50 m) | Multilan Extra Flexível Cat.6 RJ-45/RJ-45 (Ref. Furukawa) | 190 und | 93 no CT-09 / 97 no CT-12 |
| **08** | Cabo Par Trançado Cat.6 | U/UTP 4 pares, capa CM antichama (NBR 14705) | 1.330,5 m | 641,5m (CT-09) / 689m (CT-12) |
| **09** | Servidor Gateway Pangolin | Servidor Físico 1U Bare-Metal Dedicado (8 Cores, 32GB RAM ECC, 2x SSD NVMe RAID-1, 2x 10GbE SFP+, Fontes Redundantes) | 1 und | Rack Sala 101 (CT-09) |
| **10** | Servidor GeoServer / PostGIS | Servidor 2U (16 vCPU, 64 GB RAM, 8 TB SSD NVMe RAID-10) | 1 und | Rack Sala 101 (CT-09) |
| **11** | Calhas de Tomadas 19" | Calha metálica com 6 tomadas 20A, cabo 2m | 2 und | 1 por rack |
| **12** | Links de Entrada (Backbone) | Fibra óptica monomodo / Cat.6 interligados ao anel UFS | 30 links | 15 por prédio |

### 4.2. Mapa de Endereçamento IP e Segmentação de Sub-redes

| VLAN ID | Nome da VLAN | Bloco de Rede / CIDR | Faixa de IPs Úteis | Gateway Padrão | Finalidade e Dispositivos |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **10** | `VLAN_MGMT` | `192.168.10.0/24` | `192.168.10.1` - `192.168.10.254` | `192.168.10.1` | Gerência de Switches, PDUs e No-breaks |
| **20** | `VLAN_SERVERS` | `192.168.20.0/24` | `192.168.20.1` - `192.168.20.254` | `192.168.20.1` | Servidor Pangolin Gateway, PostGIS e GeoServer |
| **30** | `VLAN_WS_CT09` | `192.168.30.0/24` | `192.168.30.1` - `192.168.30.254` | `192.168.30.1` | Workstations de Pesquisa Avançada Sala 101 |
| **40** | `VLAN_WS_CT12` | `192.168.40.0/24` | `192.168.40.1` - `192.168.40.254` | `192.168.40.1` | 48 Workstations da Sala 201 (Alunos/Professores) |
| **99** | `VLAN_TUNNEL` | `10.88.0.0/16` | `10.88.0.1` - `10.88.255.254` | `10.88.0.1` | Pool de IPs virtuais dos Túneis WireGuard Pangolin |

### 4.3. Matriz de Conectividade e Atribuição de Portas Físicas (Sala 201 - CT-12)

| Portas do Switch | Tipo / Modo | VLAN Atribuída | Destino / Equipamento Conectado |
| :---: | :---: | :---: | :--- |
| **01 a 11** | Access (Untagged) | VLAN 40 (`VLAN_WS_CT12`) | Bancada Lateral Esquerda (Workstations 01 a 11) |
| **12 a 33** | Access (Untagged) | VLAN 40 (`VLAN_WS_CT12`) | Ilhas Centrais Duplas (Workstations 12 a 33) |
| **34 a 43** | Access (Untagged) | VLAN 40 (`VLAN_WS_CT12`) | Bancada Lateral Direita (Workstations 34 a 43) |
| **44 a 47** | Access (Untagged) | VLAN 40 (`VLAN_WS_CT12`) | Postos Adicionais / Acessibilidade PCD |
| **48** | Access (Untagged) | VLAN 40 (`VLAN_WS_CT12`) | Mesa Plataforma do Professor / Projetor Interativo |
| **SFP+ 01** | Trunk (Tagged) | 10, 20, 30, 40 | Uplink Fibra Óptica 10 Gbps para Switch Core CT-09 |
| **SFP+ 02** | Trunk (Tagged) | 10, 20, 30, 40 | Uplink Redundante (LACP) para Backbone UFS |

---

## 5. PROCEDIMENTOS DE OPERAÇÃO E GESTÃO DE MUDANÇAS (OHUB)

1. **Procedimento de Admissão de Novo Pesquisador**:
   * O orientador do GEOSER encaminha solicitação formal à coordenação técnica.
   * O administrador cria o usuário no painel do Pangolin, atribui o grupo RBAC correspondente e gera a chave pública WireGuard e a semente MFA/TOTP.
   * O usuário recebe guia de conexão segura via portal web HTTPS, sem necessidade de instalar softwares complexos no seu dispositivo pessoal.
2. **Política de Gestão de Mudanças (Change Management)**:
   * Nenhuma alteração de cabeamento, troca de portas de switch ou criação de novas regras de firewall é executada sem o registro prévio de um Formulário de Mudança de Rede (FMR).
   * A documentação de infraestrutura física, mapas lógicos e tabela de endereçamento IP devem ser atualizados no mesmo dia da conclusão da alteração física.
3. **Auditoria Periódica de Infraestrutura**:
   * Checagem semestral dos parâmetros de certificação dos pontos Cat.6 (NEXT, perda de retorno, atenuação) com Fluke CableAnalyzer.
   * Teste de carga e bateria dos No-breaks a cada 90 dias.
   * Auditoria de logs de acesso do Pangolin Gateway mensalmente para verificação de tentativas anômalas de conexão ou credenciais comprometidas.

---
*Documento aprovado e pronto para submissão à banca avaliadora da disciplina de Laboratório de Redes de Computadores – UFS.*
