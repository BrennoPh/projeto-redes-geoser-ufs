# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DEPARTAMENTO DE COMPUTAÇÃO (DCOMP) | DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES (2026.2)
### ENTREGÁVEL 03: PROJETO FÍSICO (PHYSICAL DESIGN DOCUMENT)

---

## 1. PLANTA BAIXA DE INFRAESTRUTURA E LANÇAMENTO DE CABOS

O projeto físico mapeia fielmente a infraestrutura civil e de cabeamento estruturado especificada no **Edital FEST nº 011/2025** e no **Termo de Referência da Sala de Aula (72,63 m²)**, contemplando os dois edifícios (**CT-09 Sala 101** e **CT-12 Sala 201**) com total de **97 pontos de dados Categoria 6**.

> **Entregáveis Gráficos e Relatório Oficial Omada:**
> * **Relatório Oficial em PDF (Omada Design Hub):** [LabProjeto.pdf](LabProjeto.pdf) *(plantas baixas integradas, lista de dispositivos, calibração de escala e simulação Wi-Fi)*
> * **Plantas Baixas CAD/PNG/PDF (CT-09 e CT-12):** [plantas/README.md](plantas/README.md)

### 1.1. Trajeto Civil e Meio Físico de Passagem
* **Eletrodutos Embutidos**: Tubulação de **PVC rígido roscável antichama** (padrão EB-744 classe B / ABNT NBR 6150, marcas referência Tigre/Daisa/Kanaflex), instalados de forma **embutida em alvenaria, piso acabado e forro/teto**:
  * Ramais secundários e descidas de parede: eletrodutos **Ø 1" (32 mm)** (`68,5 m` no CT-09 e `82,0 m` no CT-12).
  * Troncos principais e alimentação do rack: eletrodutos **Ø 1.1/2" (50 mm)** (`11,0 m` no CT-09 e `14,0 m` no CT-12).
* **Caixas de Passagem e Interligação**:
  * Caixas de passagem em alumínio `40x40 cm` e PVC `300x300x80 mm` no piso/forro.
  * Caixas embutidas `4"x4"` (9 und no CT-09, 8 und no CT-12) e `4"x2"` para pontos terminais e saídas horizontais para **eletrocalha embutida no mobiliário técnico**.
* **Cabo Horizontal**: Cabo U/UTP 4 pares **Cat.6 capa tipo CM** (não propagador de chama, NBR 14705, referência Furukawa Multilan) na cor **AZUL**, agrupados em chicotes dimensionados (`12x4P`, `10x4P`, `6x4P`) respeitando taxa máxima de ocupação de 40% dos eletrodutos conforme ABNT NBR 14565.

### 1.2. Planta Baixa Esquemática — Prédio CT-09 (Sala 101 | 49 Pontos Cat.6)

```text
+----------------------------------------------------------------------------------+
|          PRÉDIO CT-09 - SALA 101 (SERVIDORES E PESQUISA AVANÇADA GEOSER)         |
|          Total: 49 Pontos Cat.6 (DADOS 901 a 949) | 641,5m Cabo UTP CM           |
+----------------------------------------------------------------------------------+
| [RACK 01 - 24U x 570mm]  <=== Backbone Óptico 15 Links + Fibra Monomodo p/ CT-12 |
|   (Circuito Elétrico A12 + DPS + NoBreak)                                        |
|          |                                                                       |
|          +---> [Eletroduto 1.1/2" Embutido Teto/Alvenaria]                       |
|                   |                                                              |
|        +----------+------------------------+-----------------------+             |
|        | (12x4P AZUL)                      | (10x4P AZUL)          | (6x4P AZUL) |
|        v                                   v                       v             |
|  [Caixa 40x40cm]                    [Caixa 4"x4"]           [Caixa 4"x4"]        |
|        |                                   |                       |             |
|        v (Eletrocalha Mobiliário)         v                       v             |
|  +---------------------------+      +-------------+         +-------------+      |
|  | BANCADA PESQUISA NORTE    |      | ILHA CENTRAL|         | ESTAÇÃO SIG |      |
|  | Pontos: DADOS 901 a 924   |      | DADOS       |         | DADOS       |      |
|  | (24 Módulos RJ-45 Cat.6)  |      | 925 a 940   |         | 941 a 949   |      |
|  +---------------------------+      +-------------+         +-------------+      |
|                                                                                  |
|  [Saída HDMI / Projetor 1" Embutido]                               [Porta Acesso]|
+----------------------------------------------------------------------------------+
```

### 1.3. Planta Baixa Esquemática — Prédio CT-12 (Sala 201 | 72,63 m² | 48 Pontos Cat.6)

Espelha integralmente o layout do **Termo de Referência da Sala de Aula (47 alunos + 1 professor + acesso PCD)**:

```text
+----------------------------------------------------------------------------------+
|         PRÉDIO CT-12 - SALA 201 (72,63 m² | LABORATÓRIO DE GEOPROCESSAMENTO)      |
|         Total: 48 Pontos Cat.6 (DADOS 1201 a 1248) | 689,0m Cabo UTP CM          |
+----------------------------------------------------------------------------------+
| [PORTA ACESSO]       [QUADRO / PROJETOR - 1 HDMI via Eletroduto Embutido]        |
|                              +-------------------------------+                   |
|                              | MESA DOCENTE / COORDENAÇÃO    |                   |
|                              | Ponto: DADOS 1248 (1x RJ-45)  |                   |
|                              +-------------------------------+                   |
| [RACK 02 - 24U x 570mm]                                                          |
|   (Circuito Elétrico B12) <=== Enlace Fibra Óptica Monomodo (220m do CT-09)      |
|          |                                                                       |
|          +=====[Eletroduto 1.1/2" Embutido Piso/Alvenaria]=====+                 |
|          |                       |                             |                 |
|     (12x4P AZUL)            (12x4P AZUL)                  (12x4P AZUL)           |
|          v                       v                             v                 |
|  +---------------+      +------------------+          +---------------+          |
|  | BANCADA ESQ.  |      | ILHAS CENTRAIS   |          | BANCADA DIR.  |          |
|  | (11 Postos)   |      | DUPLAS (22 Post.)|          | (10 Postos)   |          |
|  | DADOS         |      | DADOS            |          | DADOS         |          |
|  | 1201 a 1211   |      | 1212 a 1233      |          | 1234 a 1243   |          |
|  +---------------+      +------------------+          +---------------+          |
|                                                                                  |
|                         +-------------------------------+                        |
|                         | ÁREA ACESSIBILIDADE PCD (4x)  |                        |
|                         | Pontos: DADOS 1244 a 1247     |                        |
|                         +-------------------------------+                        |
+----------------------------------------------------------------------------------+
```

### 1.4. Interligação Óptica Inter-Prédios (Backbone Campus)
```text
[CT-09 Sala 101: DIO Óptico 12 FO SM] <==== Cabo Fibra Monomodo 220m (Duto Subterrâneo) ====> [CT-12 Sala 201: DIO Óptico 12 FO SM]
       (2x Transceivers SFP+ 10GBASE-LR)                                                            (2x Transceivers SFP+ 10GBASE-LR)
       + 15 Links de Entrada Campus CT-09                                                           + 15 Links de Entrada Campus CT-12
```

---

## 2. LAYOUT E DIAGRAMA DE OCUPAÇÃO DOS RACKS (ESCALA VERTICAL EM U)

O Edital FEST nº 011/2025 prevê **1 Rack de Parede Fechado Padrão 19" (24U x 570 mm)** em cada sala, com **2 Patch Panels Cat.6 de 24 portas**, **8 organizadores horizontais 1U**, **8 painéis de fechamento frontal (placas cegas) 1U**, **2 bandejas fixas 1U** e **1 calha de tomadas 6T 20A**.

![Ocupação dos Racks 24U - CT-09 e CT-12](diagramas/diagrama-ocupacao-racks-24u.png)

> [!NOTE]
> **Nota de Engenharia sobre Profundidade de Servidores**:
> Racks de parede padrão de 570 mm comportam integralmente switches, patch panels, DIO, roteadores e servidores 1U compactos (*short-depth*, até 480 mm) como o chassi Bare-Metal do **Pangolin Gateway**. Para o servidor de armazenamento **GeoServer/PostGIS 2U** (com múltiplos discos NVMe em RAID-10, profundidade típica ~700 mm) e o No-Break de 6 kVA, recomenda-se alocação no **mini-rack de piso fechado adjacente** ou adoção de gabinete de piso 800/1000 mm na Sala 101 para acomodação térmica e mecânica adequada.

### 2.1. Rack 01 — Prédio CT-09 (Sala 101 — Servidores, Gateway e Pesquisa | 24U)

```text
======================================================================
                 SISTEMA DE EXAUSTÃO (TETO DO RACK 24U)
======================================================================
[U24] [================ CALHA DE TOMADAS (PDU) 6T 20A ================] (Circuito A12)
[U23] [============== ROTEADOR / FIREWALL DE BORDA DEDICADO ==========]
[U22] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U21] [============= DIO (DISTRIBUIDOR INTERNO ÓPTICO - 12 FO) =======]
[U20] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U19] [========= SWITCH CORE/ACESSO L2/L3 48p GbE PoE+ (4x SFP+ 10G) =]
[U18] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U17] [============= PATCH PANEL 01 - DADOS 901 A 924 (Cat.6) ========]
[U16] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U15] [============= PATCH PANEL 02 - DADOS 925 A 948 (+949) =========]
[U14] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U13] [----------- PLACA CEGA / PAINEL FRONTAL FECHAMENTO 1U ---------]
[U12] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U11] [==== SERVIDOR GATEWAY PANGOLIN 1U (Bare-Metal Short-Depth) ====] (192.168.20.10)
[U10] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U09] [================ BANDEJA FIXA 1U x 290mm (Modems/Conversores) =]
[U08] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U07] [     SERVIDOR GEOSERVER / POSTGIS (2U - Montagem Rack Piso    ]
[U06] [____ Adj. > 570mm ou Chassi Compacto 192.168.20.20 ___________]
[U05] [================ BANDEJA FIXA 1U x 290mm (Armazenamento NAS) ==]
[U04] [----------- PLACA CEGA / RESERVA PARA EXPANSÃO 1U -------------]
[U03] [----------- PLACA CEGA / RESERVA PARA EXPANSÃO 1U -------------]
[U02] [     NO-BREAK (UPS) SENOIDAL ONLINE RACK MOUNT 2U             ]
[U01] [______________________________________________________________]
======================================================================
                        BASE DO RACK PAREDE 24U x 570mm
======================================================================
                  ::: ORGANIZADORES E ATERRAMENTO LATERAL :::
```

### 2.2. Rack 02 — Prédio CT-12 (Sala 201 — Laboratório 48 Workstations | 24U)

```text
======================================================================
                 SISTEMA DE EXAUSTÃO (TETO DO RACK 24U)
======================================================================
[U24] [================ CALHA DE TOMADAS (PDU) 6T 20A ================] (Circuito B12)
[U23] [----------- PLACA CEGA / PAINEL FRONTAL FECHAMENTO 1U ---------]
[U22] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U21] [============= DIO (DISTRIBUIDOR INTERNO ÓPTICO - UPLINK 10G) ===]
[U20] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U19] [========= SWITCH ACESSO 48p GbE PoE+ (2x SFP+ 10G LACP) =======]
[U18] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U17] [============= PATCH PANEL 01 - DADOS 1201 A 1224 (Cat.6) ======]
[U16] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U15] [============= PATCH PANEL 02 - DADOS 1225 A 1248 (Cat.6) ======]
[U14] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U13] [----------- PLACA CEGA / PAINEL FRONTAL FECHAMENTO 1U ---------]
[U12] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U11] [================ BANDEJA FIXA 1U x 290mm (Equip. Auxiliares) ==]
[U10] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U09] [================ BANDEJA FIXA 1U x 290mm (Conversor HDMI/AV) ==]
[U08] [------------------ GUIA DE CABO HORIZONTAL 1U -----------------]
[U07] [----------- PLACA CEGA / ESPAÇO VAGO PARA EXPANSÃO 1U ---------]
[U06] [----------- PLACA CEGA / ESPAÇO VAGO PARA EXPANSÃO 1U ---------]
[U05] [----------- PLACA CEGA / ESPAÇO VAGO PARA EXPANSÃO 1U ---------]
[U04] [----------- PLACA CEGA / ESPAÇO VAGO PARA EXPANSÃO 1U ---------]
[U03] [----------- PLACA CEGA / ESPAÇO VAGO PARA EXPANSÃO 1U ---------]
[U02] [     NO-BREAK (UPS) SENOIDAL ONLINE RACK MOUNT 2U             ]
[U01] [______________________________________________________________]
======================================================================
                        BASE DO RACK PAREDE 24U x 570mm
======================================================================
                  ::: ORGANIZADORES E ATERRAMENTO LATERAL :::
```

---

## 3. PLANO DE IDENTIFICAÇÃO E CERTIFICAÇÃO DE CABOS

### 3.1. Padrão de Etiquetagem (ANSI/TIA-606-C e Edital FEST 011/2025)
Todos os pontos devem receber anilhas termorretráteis ou etiquetas em poliéster laminado impressas nas duas extremidades (espelho do mobiliário e traseira/frontal do Patch Panel):

* **Formato da Etiqueta**: `<PRÉDIO>-<SALA>-<PATCH_PANEL>-<PORTA> / DADOS <NÚMERO>`
  * Exemplo Sala 101: `CT09-S101-PP1-P01 / DADOS 901` até `CT09-S101-PP2-P24 / DADOS 948` (e ponto `949` em tomada auxiliar/keystones dedicados).
  * Exemplo Sala 201: `CT12-S201-PP1-P01 / DADOS 1201` até `CT12-S201-PP2-P24 / DADOS 1248`.

### 3.2. Padrão de Cores de Patch Cords (Cat.6 Multilan 2,50 m)

| Cor do Patch Cord | Aplicação Exclusiva |
| :--- | :--- |
| **Azul** | Interligação de estações de trabalho (Switch de Acesso ⇄ Patch Panel ⇄ Mobiliário). |
| **Amarelo** | Servidores críticos na VLAN 20 (Pangolin Gateway, GeoServer/PostGIS, NAS). |
| **Vermelho** | Interfaces de Gerência Out-of-Band (VLAN 10) e uplinks de firewall. |
| **Verde / Cinza** | Links de entrada do campus e cordões ópticos LC-LC monomodo (amarelo em fibra SM). |

### 3.3. Mapeamento Lógico-Físico das Portas (Sala 201 – CT-12)

| Identificação (Etiqueta) | Patch Panel / Porta | Porta do Switch | VLAN | Posto de Trabalho (Planta CT-12) |
| :--- | :---: | :---: | :---: | :--- |
| `DADOS 1201` a `1211` | `PP-01 / P01–P11` | `Gi1/0/1 – Gi1/0/11` | `40` | Bancada Lateral Esquerda (WS-01 a WS-11) |
| `DADOS 1212` a `1224` | `PP-01 / P12–P24` | `Gi1/0/12 – Gi1/0/24` | `40` | Ilha Central Dupla 1 e 2 (WS-12 a WS-24) |
| `DADOS 1225` a `1233` | `PP-02 / P01–P09` | `Gi1/0/25 – Gi1/0/33` | `40` | Ilha Central Dupla 3 (WS-25 a WS-33) |
| `DADOS 1234` a `1243` | `PP-02 / P10–P19` | `Gi1/0/34 – Gi1/0/43` | `40` | Bancada Lateral Direita (WS-34 a WS-43) |
| `DADOS 1244` a `1247` | `PP-02 / P20–P23` | `Gi1/0/44 – Gi1/0/47` | `40` | Postos Acessibilidade PCD (WS-44 a WS-47) |
| `DADOS 1248` | `PP-02 / P24` | `Gi1/0/48` | `40` | Mesa Plataforma do Docente / Coordenação |
| `BACKBONE-SM-01/02` | `DIO-01 / FO 1–4` | `Te1/1/1 – Te1/1/2` | `Trunk` | Uplink LACP 20 Gbps para Switch Core CT-09 |

### 3.4. Plano e Relatório Modelo de Certificação Cat.6 (ANSI/TIA-568.2-D — 250 MHz)
Conforme os itens **1.19.18 (47 pontos)** e **2.17.18 (49 pontos)** do Edital FEST nº 011/2025, 100% dos links permanentes devem ser certificados com analisador de campo calibrado (referência Fluke Networks DSX-5000 / DSX-8000) com emissão de relatório individual em PDF por ponto:

#### Limites Normativos de Aprovação (Cat.6 Permanent Link @ 250 MHz)
* **Mapa de Pinos (Wiremap)**: Padrão **T568A** (sem pares trocados, invertidos, abertos ou em curto).
* **Comprimento Máximo**: $\le 90\text{ m}$ (Link Permanente) / $\le 100\text{ m}$ (Canal com Patch Cords).
* **Atenuação Máxima (Insertion Loss)**: $\le 32,8\text{ dB}$ a 250 MHz.
* **Paradiafonia Mínima (NEXT)**: $\ge 33,1\text{ dB}$ a 250 MHz (Power Sum NEXT $\ge 30,2\text{ dB}$).
* **Telediafonia Mínima (ACR-F / FEXT)**: $\ge 15,3\text{ dB}$ a 250 MHz.
* **Perda de Retorno (Return Loss)**: $\ge 8,0\text{ dB}$ a 250 MHz.
* **Delay Skew Máximo**: $\le 44\text{ ns}$.

#### Modelo de Registro de Certificação em Campo

| ID do Ponto | Sala | Comprimento (m) | Wiremap | Atenuação (@250MHz) | NEXT (@250MHz) | PS-NEXT (@250MHz) | FEXT / ACR-F | Parecer |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `DADOS 901` | CT-09 S101 | 18,4 m | T568A OK | 11,2 dB *(Lim: 32,8)* | 44,8 dB *(Lim: 33,1)* | 41,9 dB *(Lim: 30,2)* | 29,4 dB *(Lim: 15,3)* | **PASS** |
| `DADOS 949` | CT-09 S101 | 24,1 m | T568A OK | 14,5 dB *(Lim: 32,8)* | 42,1 dB *(Lim: 33,1)* | 39,5 dB *(Lim: 30,2)* | 26,8 dB *(Lim: 15,3)* | **PASS** |
| `DADOS 1201` | CT-12 S201 | 16,8 m | T568A OK | 10,4 dB *(Lim: 32,8)* | 45,6 dB *(Lim: 33,1)* | 42,8 dB *(Lim: 30,2)* | 30,1 dB *(Lim: 15,3)* | **PASS** |
| `DADOS 1248` | CT-12 S201 | 21,5 m | T568A OK | 13,1 dB *(Lim: 32,8)* | 43,0 dB *(Lim: 33,1)* | 40,2 dB *(Lim: 30,2)* | 27,5 dB *(Lim: 15,3)* | **PASS** |

*(Os demais pontos de `902–948` e `1202–1247` seguem idêntica bateria de ensaio físico após a conclusão do lançamento e crimpagem das fêmeas Keystone).*
