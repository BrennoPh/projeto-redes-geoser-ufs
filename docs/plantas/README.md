# 📐 Plantas Baixas Arquitetônicas e Guia de Importação — TP-Link Omada Design Hub

Esta pasta contém as **plantas baixas em escala real (metros)** dos laboratórios **CT-09 (Sala 101 — 55,82 m²)** e **CT-12 (Sala 201 — 72,63 m²)**, elaboradas a partir das pranchas oficiais do **Termo de Referência** e do **Edital FEST nº 011/2025**, integrando a alocação dos racks, servidores, nobreaks, periféricos, estações de trabalho e eletrodutos de rede do projeto **ConnectGeo**.

---

## 1. Arquivos Disponíveis nesta Pasta

| Arquivo | Sala / Prédio | Formato | Uso Recomendado |
| :--- | :---: | :---: | :--- |
| **[planta-ct09-sala101-projeto.png](planta-ct09-sala101-projeto.png)** / **[.pdf](planta-ct09-sala101-projeto.pdf)** | **CT-09 (Sala 101)** | PNG / PDF | Planta executiva completa com legenda técnica, servidores (`SRV-PGW-01`, `SRV-GEO-01`, `NAS-BKP-01`), rack `24U`, UPS, periféricos, pontos `901–949` e rotas de cabos. |
| **[planta-ct09-sala101-omada.png](planta-ct09-sala101-omada.png)** / **[.dxf](planta-ct09-sala101-omada.dxf)** | **CT-09 (Sala 101)** | PNG / DXF | Base otimizada para o **Omada Design Hub** (paredes de alto contraste para detecção por IA, camadas CAD separadas e barra de escala métrica `5,00 m`). |
| **[planta-ct12-sala201-projeto.png](planta-ct12-sala201-projeto.png)** / **[.pdf](planta-ct12-sala201-projeto.pdf)** | **CT-12 (Sala 201)** | PNG / PDF | Planta executiva completa (`7,26 m × 10,06 m` = `72,63 m²`) com 47 estações discentes, tablado docente (`1249`), área PCD (`Ø 1,50 m`), `Rack 02 24U`, `AP WF01` e pontos `1201–1249`. |
| **[planta-ct12-sala201-omada.png](planta-ct12-sala201-omada.png)** / **[.dxf](planta-ct12-sala201-omada.dxf)** | **CT-12 (Sala 201)** | PNG / DXF | Base otimizada para o **Omada Design Hub** (`WALL_CONCRETE`, `WINDOWS_GLASS`, `DOORS`, `FURNITURE_TECH`, `NETWORK_EQUIPMENT`, `ELV_CONDUITS`, `SCALE_REF`). |

---

## 2. Passo a Passo para Importar no TP-Link Omada Design Hub

O **Omada Design Hub** (`https://design.tplinkcloud.com`) aceita arquivos **`PNG`**, **`PDF`** e **`DXF`** (até 30 MB por pavimento) com calibração de escala métrica e detecção automática de paredes.

### Passo 1 — Criar Projeto e Subir os Dois Edifícios/Andares
1. Acesse **`design.tplinkcloud.com`** e clique em **New Project** (Ex.: `ConnectGeo - GEOSER UFS`).
2. Na tela inicial do projeto, selecione **Import Floor Plan**:
   * **Modo CAD (Mais preciso):** Envie `planta-ct09-sala101-omada.dxf` para o pavimento **Prédio CT-09 (Sala 101)** e `planta-ct12-sala201-omada.dxf` para o pavimento **Prédio CT-12 (Sala 201)**. No assistente de camadas DXF do Omada, associe:
     * `WALL_CONCRETE` ➔ **Concrete / Masonry Wall** (atenuação RF alta);
     * `WINDOWS_GLASS` ➔ **Glass / Window**;
     * `DOORS` ➔ **Door**;
     * Marque `FURNITURE_TECH`, `NETWORK_EQUIPMENT`, `ELV_CONDUITS` e `SCALE_REF` apenas como camadas visuais de referência (não bloquear sinal).
   * **Modo Imagem (Rápido):** Envie `planta-ct09-sala101-omada.png` e `planta-ct12-sala201-omada.png` (desenhados com paredes pretas sólidas sem ruído de texto) e clique em **AI Wall Detection** para que o Omada trace automaticamente o contorno da alvenaria, janelas e portas.

### Passo 2 — Calibrar a Escala Métrica Real
1. Selecione a ferramenta **Scale / Calibrate** na barra superior do Omada Design Hub.
2. Trace a linha de referência exatamente sobre a **barra preta e branca de 5,00 m** desenhada na base de cada planta (ou sobre a cota da parede lateral `10.06 m`).
3. Digite **`5.0`** (metros) para que o cálculo de comprimento de cabeamento Cat.6/Fibra e o mapa de calor Wi-Fi fiquem calibrados na escala real do prédio.

### Passo 3 — Posicionar Racks, Switches, Servidores, APs e Periféricos
Utilize as marcações cinza de referência das plantas (`-omada`) e a legenda colorida das versões executivas (`-projeto`):

* **Prédio CT-09 (Sala 101 — `55,82 m²`):**
  * **Rack 01 (Canto Inferior Direito):** Adicione `Gateway / Router` (**ER8411 / Roteador Borda**), `Switch Core L3` (**SG3452XMP / Core 48p + SFP+**), além da zona adjacente marcada em verde para os **Servidores Locais** (`SRV-PGW-01`, `SRV-GEO-01`, `NAS-BKP-01`) e **No-Break (`UPS-CT09`)**.
  * **Access Point Teto:** Posicione `EAP650` / `EAP670` (Omada Wi-Fi 6 PoE+) no círculo central do corredor direito (**Ponto 901**).
  * **Terminais & Periféricos:** Marque os pontos cabeados nos 45 postos discentes (`903–947`), mesa docente (`902`), impressora/plotter SIG (`948`) e projetor teto.
* **Prédio CT-12 (Sala 201 — `72,63 m²`):**
  * **Rack 02 (Canto Superior Direito):** Adicione `Switch Acesso 48p PoE+ SFP+` (**SG3452XP / SG3452P**) e `UPS-CT12`.
  * **Access Point Teto:** Posicione `EAP650` / `EAP670` no círculo central do corredor direito (**WF01 / Ponto 1201**).
  * **Terminais & Periféricos:** Distribua os 48 pontos Cat.6 nas bancadas esquerda (`1201–1212`), ilha central dupla (`1213–1236`), bancada direita (`1237–1248`) e tablado docente (`1249`).

### Passo 4 — Interligação ELV Riser, Eletrocalhas e Heatmap Wi-Fi
1. Na aba **Topology / Cabling**, crie uma **Riser / Fiber Connection (ELV)** ligando o **Rack 01 (CT-09)** ao **Rack 02 (CT-12)** com enlace de **Fibra Óptica Monomodo (10G SFP+ — 220 m)**, e trace as calhas seguindo as camadas `ELV_CONDUITS` em azul.
2. Execute **Run Auto-Cabling** e **Wi-Fi Heatmap (2.4 GHz & 5 GHz)** para validar cobertura mínima superior a `-65 dBm` em 100% das bancadas e exportar o relatório final (BOM + Mapa de Sinal) direto do Omada Design Hub.
