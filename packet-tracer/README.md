# 🌐 Projeto de Cabeamento Estruturado e Topologia — Cisco Packet Tracer

Este diretório reúne a especificação completa, o mapa de cabeamento estruturado (nível físico e lógico), o guia de montagem no **Physical Workspace** do **Cisco Packet Tracer** e os scripts **Cisco IOS CLI** prontos para colagem nos roteadores, switches, servidores e estações das salas **CT-09 (Sala 101)** e **CT-12 (Sala 201)**.

> [!NOTE]
> **Observação sobre formato `.pkt`:** Os arquivos binários `.pkt` do Cisco Packet Tracer utilizam formato proprietário criptografado gerado exclusivamente pelo aplicativo desktop da Cisco. Por isso, este pacote entrega a **arquitetura física de Racks/Patch Panels**, a **tabela completa de cabeamento porta a porta (`901–949` e `1201–1249`)** e os **arquivos `.cfg` validados** para montagem determinística no Packet Tracer 8.x.

---

## 1. Inventário de Equipamentos no Cisco Packet Tracer

| Dispositivo | Modelo no Packet Tracer | Prédio / Rack | Função Lógica e Interfaces |
| :--- | :--- | :---: | :--- |
| **`RTR-BORDA-UFS`** | `2911` (ou `ISR4331`) | CT-09 / `Rack 01` | Borda institucional RNP (`Gi0/0` WAN, `Gi0/1` Trânsito `/30` p/ Core), NAT/ACL de perímetro (`TCP 443`, `UDP 51820`). |
| **`SW-CORE-CT09`** | `3650-24PS` *(+ `AC-POWER-SUPPLY` + `2x GLC-LH-SMD`)* | CT-09 / `Rack 01` | Switch Core/Distribuição L3: `ip routing`, SVIs VLAN `10/20/30/40`, DHCP Servers, ACLs Inter-VLAN, Servidores (`VLAN 20`), `Po1` cobre e `Po2` fibra 20G LACP. |
| **`SW-ACC-CT09`** | `2960-24TT` | CT-09 / `Rack 01` | Acesso Sala 101 (`VLAN 30`): alimenta `Patch Panels PP-CT09-01/02`, `AP-CT09-01 (901)`, `Docente (902)`, Estações (`903–947`) e `Printer-SIG (948)`. |
| **`SW-ACC-CT12`** | `3650-24PS` *(+ `AC-POWER-SUPPLY` + `2x GLC-LH-SMD`)* | CT-12 / `Rack 02` | Acesso Sala 201 (`VLAN 40`): Uplink Fibra Monomodo LACP `Po2` (`220 m` p/ CT-09), alimenta `PP-CT12-01/02`, `AP-CT12-WF01` e Estações (`1201–1249`). |
| **`PP-CT09-01` / `PP-CT09-02`** | `Copper Patch Panel` (Physical Mode) | CT-09 / `Rack 01` | Terminação Cat.6 T568A dos pontos `DADOS 901–924` e `925–948`. |
| **`PP-CT12-01` / `PP-CT12-02`** | `Copper Patch Panel` (Physical Mode) | CT-12 / `Rack 02` | Terminação Cat.6 T568A dos pontos `DADOS 1201–1224` e `1225–1248`. |
| **`SRV-PGW-01`** | `Server-PT` | CT-09 / `Rack 01` | Gateway ConnectGeo (`192.168.20.10/24`, VLAN 20) — Porta HTTPS/Web. |
| **`SRV-GEO-01`** | `Server-PT` | CT-09 / `Gab. Piso` | Servidor GeoServer / PostGIS (`192.168.20.20/24`, VLAN 20) — HTTP/DNS/WMS. |
| **`NAS-BKP-01`** | `Server-PT` | CT-09 / `Gab. Piso` | Backup e Repositório Orbital (`192.168.20.30/24`, VLAN 20). |
| **`AP-CT09-01` / `AP-CT12-WF01`** | `AP-PT` | Teto CT-09 / CT-12 | Antenas Wi-Fi dos pontos `901` (`VLAN 30`, SSID `GEOSER-CT09`) e `WF01` (`VLAN 40`, SSID `GEOSER-CT12`). |
| **`PC-CT09-*` / `PC-CT12-*`** | `PC-PT` + `Printer-PT` | Salas 101 e 201 | Estações representativas conectadas via `Wall Mount` + `Copper Patch Panel` (DHCP nas VLANs `30` e `40`). |
| **`EXT-PESQUISADOR` + `WAN-RNP`** | `PC-PT` + `Cloud-PT` | Externa (Internet) | Simulação de acesso remoto externo pelo backbone RNP validando NAT/ACL somente nas portas `443` e `51820`. |

> [!TIP]
> **Detalhe crítico no Cisco `3650-24PS` dentro do Packet Tracer:** Ao arrastar o `3650-24PS` para a topologia, abra a aba **Physical** e arraste a fonte **`AC-POWER-SUPPLY`** para o slot traseiro (caso contrário o switch não liga) e os transceivers ópticos **`GLC-LH-SMD`** (fibra monomodo `1000BASE-LX/LH`) para os slots `Gi1/1/1` e `Gi1/1/2`.

---

## 2. Diagrama Lógico e Físico de Cabeamento Estruturado

```text
                       [ INTERNET / BACKBONE RNP (WAN) ]
                       (EXT-PESQUISADOR: 200.129.16.10/30)
                                       |
                            Fibra / Straight-Through
                                       |  Gi0/0 (200.129.16.2/30)
                           +-----------------------+
                           |    RTR-BORDA-UFS      |  NAT + ACL Borda (443/51820)
                           +-----------------------+
                                       |  Gi0/1 (172.16.0.1/30)
                                       |  Cat.6 Patch Cord (Vermelho)
                                       v  Gi1/0/22 (172.16.0.2/30)
  ====================== PRÉDIO CT-09 — SALA 101 (RACK 01 24U) ======================
                           +-----------------------+
                           |     SW-CORE-CT09      |  L3 SVIs: VLAN 10, 20, 30, 40
                           |   (Cisco 3650-24PS)   |  DHCP Pools + ACLs Inter-VLAN
                           +-----------------------+
                             /         |          \
     VLAN 20 (Amarelo)      /          |           \  Po2 LACP Fibra Monomodo (220m)
     Gi1/0/1..3            /           | Po1        \  Gi1/1/1 - Gi1/1/2 (GLC-LH-SMD)
                          v            | (Gi1/0/23-24)\  [DIO CT-09] ===> [DIO CT-12]
        +------------------------+     |               \
        | SERVIDORES (VLAN 20)   |     v                \
        | • SRV-PGW-01 (.20.10)  |  +---------------+    \    ===== PRÉDIO CT-12 (SALA 201) =====
        | • SRV-GEO-01 (.20.20)  |  |  SW-ACC-CT09  |     +===> +-----------------------------+
        | • NAS-BKP-01 (.20.30)  |  |  (2960-24TT)  |           |         SW-ACC-CT12         |
        +------------------------+  +---------------+           |       (Cisco 3650-24PS)       |
                                       |                        +-----------------------------+
                          [PP-CT09-01 / PP-CT09-02]                         |
                          (Cat.6 Azul - Pontos 901-949)         [PP-CT12-01 / PP-CT12-02]
                                       |                        (Cat.6 Azul - Pontos 1201-1249)
                    +------------------+------------------+                 |
                    v                  v                  v                 +-------------------+
              AP-CT09 (901)     Docente (902)     Estações (903-947)        v                   v
                                                  + Printer (948)     AP-WF01 (1201)    Estações (1203-1248)
                                                                                        + Docente (1249)
```

---

## 3. Tabela Mestra de Cabeamento Estruturado (Patch Panels e Portas)

### 3.1. Prédio CT-09 (Sala 101 — Pontos `901–949` + Servidores `VLAN 20`)

| Cabo / Meio Físico | Origem (Switch / Porta) | Patch Panel / DIO | Destino Físico (Planta CT-09) | VLAN | Cor Patch Cord |
| :--- | :--- | :---: | :--- | :---: | :---: |
| **Cat.6 U/UTP CM** | `SW-CORE-CT09` `Gi1/0/1` | Direto Rack 01 | `SRV-PGW-01` (`192.168.20.10`) | `20` | **Amarelo** |
| **Cat.6 U/UTP CM** | `SW-CORE-CT09` `Gi1/0/2` | Direto Gab. Piso | `SRV-GEO-01` (`192.168.20.20`) | `20` | **Amarelo** |
| **Cat.6 U/UTP CM** | `SW-CORE-CT09` `Gi1/0/3` | Direto Gab. Piso | `NAS-BKP-01` (`192.168.20.30`) | `20` | **Amarelo** |
| **Cat.6 U/UTP CM** | `SW-CORE-CT09` `Gi1/0/22` | Direto Rack 01 | `RTR-BORDA-UFS` `Gi0/1` (`172.16.0.1`) | `Roteada` | **Vermelho** |
| **Cat.6 U/UTP CM (2x)** | `SW-CORE-CT09` `Gi1/0/23–24` | Direto Rack 01 | `SW-ACC-CT09` `Gi0/1–2` (`Po1` Trunk) | `Todas` | **Vermelho** |
| **Fibra SM 9/125µm (2x)** | `SW-CORE-CT09` `Gi1/1/1–2` | `DIO-01 FO 1–4` | `SW-ACC-CT12` `Gi1/1/1–2` (`Po2` 220m) | `Trunk` | **Amarelo (FO)** |
| **Cat.6 U/UTP CM** | `SW-ACC-CT09` `Fa0/1` | `PP-CT09-01 / P01` | `AP-CT09-01` (Teto — Ponto **`901`**) | `30` | **Azul** |
| **Cat.6 U/UTP CM** | `SW-ACC-CT09` `Fa0/2` | `PP-CT09-01 / P02` | Mesa Docente (Ponto **`902`**) | `30` | **Azul** |
| **Cat.6 U/UTP CM** | `SW-ACC-CT09` `Fa0/3–13` | `PP-CT09-01 / P03–P13` | Bancada Esquerda (`903–913`) | `30` | **Azul** |
| **Cat.6 U/UTP CM** | `SW-ACC-CT09` `Fa0/14–22` | `PP-CT09-01..02` | Ilha Central & Bancada Dir. (`914–947`) | `30` | **Azul** |
| **Cat.6 U/UTP CM** | `SW-ACC-CT09` `Fa0/23` | `PP-CT09-02 / P24` | Impressora/Plotter SIG (`948` / Aux.) | `30` | **Azul** |

### 3.2. Prédio CT-12 (Sala 201 — Pontos `1201–1249` + `WF01`)

| Cabo / Meio Físico | Origem (`SW-ACC-CT12`) | Patch Panel / DIO | Destino Físico (Planta CT-12) | VLAN | Cor Patch Cord |
| :--- | :--- | :---: | :--- | :---: | :---: |
| **Fibra SM 9/125µm (2x)** | `Gi1/1/1–2` (`Po2` LACP) | `DIO-02 FO 1–4` | Uplink Óptico p/ `SW-CORE-CT09` (`220m`) | `Trunk` | **Amarelo (FO)** |
| **Cat.6 U/UTP CM** | `Gi1/0/1` | `PP-CT12-01 / P01` | `AP-CT12-WF01` (Teto — Ponto **`1201 / WF01`**) | `40` | **Azul** |
| **Cat.6 U/UTP CM** | `Gi1/0/2–12` | `PP-CT12-01 / P02–P12` | Bancada Esquerda (`1202–1212`) | `40` | **Azul** |
| **Cat.6 U/UTP CM** | `Gi1/0/13–18` | `PP-CT12-01..02` | Ilha Central Dupla (`1213–1236`) | `40` | **Azul** |
| **Cat.6 U/UTP CM** | `Gi1/0/19–22` | `PP-CT12-02 / P13–P23` | Bancada Direita + PCD (`1237–1248`) | `40` | **Azul** |
| **Cat.6 U/UTP CM** | `Gi1/0/24` | `PP-CT12-02 / P24` | Mesa Plataforma Docente (**`1249`**) | `40` | **Azul** |

> *(Em simulações com 100% dos 48 pontos cabeados ativos simultaneamente no Packet Tracer, adicione um segundo `2960-24TT` empilhado em cada Rack para o `Patch Panel 02`, seguindo exatamente a sequência `P01–P24` de `docs/03-projeto-fisico.md`).*

---

## 4. Passo a Passo de Montagem no Physical Workspace (Packet Tracer)

1. **Criar os Dois Prédios no Modo Físico (`Shift+P`):**
   * Entre em *Intercity* ➔ *Home City* (`Campus UFS`) ➔ adicione o prédio **`Predio-CT09`** e o prédio **`Predio-CT12`** (afastados em `~220 m` na escala do mapa).
   * Você pode usar as imagens de fundo [`planta-ct09-sala101-projeto.png`](../docs/plantas/planta-ct09-sala101-projeto.png) e [`planta-ct12-sala201-projeto.png`](../docs/plantas/planta-ct12-sala201-projeto.png) dentro do *Set Background Image* de cada prédio!
2. **Montar os Racks e Patch Panels:**
   * Em `Predio-CT09`, abra o *Main Wiring Closet* (`Rack 01`), adicione `RTR-BORDA-UFS`, `SW-CORE-CT09`, `SW-ACC-CT09`, `PP-CT09-01`, `PP-CT09-02` e os `Server-PT` (`SRV-PGW-01`, `SRV-GEO-01`, `NAS-BKP-01`).
   * Em `Predio-CT12`, abra o *Main Wiring Closet* (`Rack 02`), adicione `SW-ACC-CT12`, `PP-CT12-01` e `PP-CT12-02`.
3. **Executar o Lançamento dos Cabos:**
   * Utilize cabos **Fiber** (laranja/amarelo) entre `SW-CORE-CT09` (`Gi1/1/1–2`) e `SW-ACC-CT12` (`Gi1/1/1–2`).
   * Utilize **Copper Straight-Through** nos patch cords internos do rack e das tomadas até os `PC-PT`, configurando os desktops de amostra para **DHCP** e os servidores com IP estático na `VLAN 20`.
4. **Aplicar as Configurações Cisco IOS:**
   * Abra a aba **CLI** de cada ativo e cole o respectivo arquivo da pasta [`configs/`](configs/):
     * [`configs/RTR-BORDA-UFS.cfg`](configs/RTR-BORDA-UFS.cfg)
     * [`configs/SW-CORE-CT09.cfg`](configs/SW-CORE-CT09.cfg)
     * [`configs/SW-ACC-CT09.cfg`](configs/SW-ACC-CT09.cfg)
     * [`configs/SW-ACC-CT12.cfg`](configs/SW-ACC-CT12.cfg)

---

## 5. Checklist de Validação e Testes na Simulação

Execute os comandos abaixo no Packet Tracer para comprovar que o projeto lógico e o cabeamento estão operando conforme o projeto:

| Teste | Dispositivo | Comando / Ação | Resultado Esperado |
| :--- | :--- | :--- | :--- |
| **1. VLANs e Portas** | `SW-CORE-CT09` / `ACC` | `show vlan brief` | VLANs `10`, `20`, `30`, `40` ativas com portas atribuídas. |
| **2. Redundância LACP** | `SW-CORE-CT09` | `show etherchannel summary` | `Po1(SU)` (`Gi1/0/23-24`) e `Po2(SU)` (`Gi1/1/1-2`) em estado `(P)` bundled. |
| **3. DHCP Dual-Lab** | `PC-CT09-*` / `PC-CT12-*` | `ipconfig` (Desktop Command Prompt) | IP automático em `192.168.30.x` (CT-09) e `192.168.40.x` (CT-12). |
| **4. Acesso Servidor SIG** | `PC-CT12-1203` | `ping 192.168.20.20` | **Sucesso** (VLAN 40 ➔ VLAN 20 permitida pela ACL Inter-VLAN). |
| **5. Isolamento Segurança** | `PC-CT12-1203` | `ping 192.168.10.1` ou `192.168.30.11` | **Bloqueado** (`Destination net unreachable` pela `ACL-INTERVLAN-CT12`). |
| **6. Perímetro WAN** | `EXT-PESQUISADOR` | `curl`/Browser `200.129.16.2` (porta `443`) vs `22` | Porta `443` **liberada** (redireciona p/ `192.168.20.10`); SSH/DB diretos **bloqueados**. |
