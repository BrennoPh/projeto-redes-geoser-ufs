# UNIVERSIDADE FEDERAL DE SERGIPE – UFS
## DEPARTAMENTO DE COMPUTAÇÃO (DCOMP) | DISCIPLINA: LABORATÓRIO DE REDES DE COMPUTADORES (2026.2)
### ENTREGÁVEL 05: GOVERNANÇA, OPERAÇÃO E DOCUMENTAÇÃO CONTÍNUA (PADRÃO OHUB)

---

Seguindo as diretrizes de documentação corporativa de redes da **OHUB** e a metodologia de gerência de **Stallings**, este documento estabelece o inventário vivo (CMDB), as dependências críticas, a matriz de escalação, os procedimentos de recuperação de desastres (DRP) e a política de auditoria contínua para os laboratórios do GEOSER.

---

## 1. INVENTÁRIO COMPLETO DE ATIVOS (CMDB)

| ID Ativo | Tipo / Equipamento | Marca / Modelo de Ref. | Endereço IP / VLAN | Localização Físico-Lógica | Responsável | Garantia / Ciclo de Vida |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `SRV-PGW-01` | Servidor Bare-Metal 1U (Gateway Pangolin) | Dell PowerEdge R250/R350 / HPE DL20 | `192.168.20.10` (VLAN 20) | CT-09, Sala 101, Rack 01 (`U11`) | Coord. Técnica GEOSER | 5 anos ProSupport / EOL 2031 |
| `SRV-GEO-01` | Servidor 2U (GeoServer & PostgreSQL/PostGIS) | Dell PowerEdge R750 / HPE DL380 | `192.168.20.20` (VLAN 20) | CT-09, Sala 101, Rack Adj. (`U06-07`) | Adm. Dados Espaciais | 5 anos ProSupport / EOL 2031 |
| `NAS-BKP-01` | Storage NAS (Imagens Orbitais e Backup) | Synology / TrueNAS 4-Bay | `192.168.20.30` (VLAN 20) | CT-09, Sala 101, Rack 01 (`U05`) | Coord. Técnica GEOSER | 3 anos / EOL 2029 |
| `FW-BORDA-01` | Roteador / Firewall Corporativo | MikroTik CCR2004 / pfSense/OPNsense | `192.168.10.254` (VLAN 10) | CT-09, Sala 101, Rack 01 (`U23`) | DTI-UFS / Admin LRC | 5 anos / EOL 2031 |
| `SW-CT09-01` | Switch L2/L3 48p GbE PoE+ 4x SFP+ 10G | Aruba Instant On / Cisco Catalyst / Mikrotik CRS354 | `192.168.10.2` (VLAN 10) | CT-09, Sala 101, Rack 01 (`U19`) | Admin Redes GEOSER | Vitalícia Limitada / 5 anos |
| `SW-CT12-01` | Switch Acesso 48p GbE PoE+ 4x SFP+ 10G | Aruba Instant On / Cisco Catalyst / Mikrotik CRS354 | `192.168.10.3` (VLAN 10) | CT-12, Sala 201, Rack 02 (`U19`) | Admin Redes GEOSER | Vitalícia Limitada / 5 anos |
| `UPS-CT09-01` | No-Break Senoidal Online 3 kVA Rack 2U | APC Smart-UPS / NHS Online | `192.168.10.10` (VLAN 10) | CT-09, Sala 101, Rack 01 (`U01-02`) | Infraestrutura Predial | Baterias: troca a cada 24 meses |
| `UPS-CT12-01` | No-Break Senoidal Online 3 kVA Rack 2U | APC Smart-UPS / NHS Online | `192.168.10.11` (VLAN 10) | CT-12, Sala 201, Rack 02 (`U01-02`) | Infraestrutura Predial | Baterias: troca a cada 24 meses |
| `WS-CT12-01..48`| 48 Workstations (GPU dedicada + Linux/Win) | Dell Precision / Lenovo ThinkStation | `192.168.40.11–58` (VLAN 40)| CT-12, Sala 201 (Bancadas e Ilhas) | Monitores / Bolsistas Lab | 4 anos / EOL 2030 |

---

## 2. MAPA DE APLICAÇÕES, DEPENDÊNCIAS E SLA

| Aplicação / Serviço | Ativos Dependentes | Rede / VLAN | SLA Alvo | RPO / RTO | Impacto se Indisponível |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Acesso Remoto Zero-Trust (Pangolin + Traefik + Gerbil)** | `SRV-PGW-01`, `FW-BORDA-01`, `SW-CT09-01`, `UPS-CT09-01` | VLAN 20 / VLAN 99 | `99,5%` | RPO: 24h / RTO: 30min | Pesquisadores externos (casa/campo) perdem acesso às estações do campus. |
| **Catálogo Espacial & WebGIS (GeoServer + PostGIS)** | `SRV-GEO-01`, `SW-CT09-01`, `UPS-CT09-01` | VLAN 20 | `99,5%` | RPO: 24h / RTO: 2h | Interrupção de consultas WMS/WFS no QGIS tanto local quanto remotamente. |
| **Processamento Interativo (Workstations Sala 201)** | `WS-CT12-xx`, `SW-CT12-01`, Backbone Fibra, `UPS-CT12-01` | VLAN 40 | `99,0%` | RPO: 24h / RTO: 4h | Paralisa aulas práticas na Sala 201 ou sessões individuais de pesquisa. |
| **Backbone Óptico Inter-Prédios (CT-09 ⇄ CT-12)** | `SW-CT09-01`, `SW-CT12-01`, Transceivers SFP+ | Trunk 802.1Q | `99,9%` | RPO: N/A / RTO: < 1s (LACP) | Isola a Sala 201 dos servidores de banco espacial e do gateway Pangolin. |

---

## 3. RESPONSÁVEIS E MATRIZ DE ESCALAÇÃO DE INCIDENTES

| Nível | Papel / Equipe | Responsabilidade Principal | Tempo de Resposta Alvo | Canal / Escalação |
| :---: | :--- | :--- | :---: | :--- |
| **N1** | Monitoria / Bolsistas GEOSER | Verificação física inicial (cabos patch cord, energia nas bancadas, reset de usuário TOTP). | Até 30 min (horário comercial) | Chamado interno GEOSER |
| **N2** | Administrador Técnico do Laboratório (Brenno Phelipe / Suporte TI) | Administração Docker/Pangolin, criação de recursos, análise de logs Traefik/Gerbil, configuração de switches VLANs 10–40. | Até 2 horas | Escalação para N2 |
| **N3** | DTI / UFS (Coordenação de Redes) | Incidentes no enlace RNP/PoP-SE, roteamento Core UFS, rompimento de fibra no duto subterrâneo inter-prédios. | Conforme SLA DTI/UFS | Abertura de OS institucional DTI |
| **Gestor** | Coordenação Docente GEOSER | Aprovação de novos pesquisadores externos, janelas de manutenção programada e aquisição de peças. | Sob demanda | Parecer formal |

---

## 4. POLÍTICA DE GESTÃO DE MUDANÇAS E CONTROLE DE VERSÃO

1. **Repositório Git como Única Fonte da Verdade**: Toda documentação lógica, inventário, regras de ACL e arquivos de automação (`docker-compose.yml`, `config.yml`, `traefik_config.yml`) são versionados em Git, preservando histórico imutável de autoria e data.
2. **Formulário de Mudança de Rede (FMR)**: Nenhuma alteração em portas de switch (troca de VLAN), criação de novas regras de ACL ou modificação de rotas no firewall é executada em produção sem registro prévio contendo: *motivo, janela de execução, impacto previsto e plano de rollback*.
3. **Regra de Atualização no Mesmo Dia**: Qualquer alteração física de cabeamento (remanejamento de patch cords entre portas do Patch Panel) ou mudança de endereço IP deve ser refletida nos documentos `/docs/02-projeto-logico.md` e `/docs/03-projeto-fisico.md` no **mesmo dia** da conclusão do serviço.

---

## 5. PLANO DE BACKUP E DISASTER RECOVERY (DRP)

### 5.1. Escopo de Backup Automatizado
* **Configurações Críticas do Gateway (`SRV-PGW-01`)**:
  * Banco de identidades, organizações, recursos e auditoria: `iac/config/pangolin/db/db.sqlite` (cópia consistente via `sqlite3 .backup` para evitar corrupção em escrita).
  * Chaves privadas do túnel WireGuard: `iac/config/gerbil/key`.
  * Manifestos de infraestrutura: `iac/docker-compose.yml`, `iac/config/pangolin/config.yml` e `iac/config/traefik/traefik_config.yml`.
* **Frequência e Retenção**: Backup diário automatizado às `02:00` via `cron` / `rsync` criptografado para o NAS (`192.168.20.30`) com retenção 7 diários, 4 semanais e 3 mensais.
* **Banco Espacial (`SRV-GEO-01`)**: Dump lógico diário (`pg_dumpall`) dos bancos PostGIS e diretórios `data_dir` do GeoServer.

### 5.2. Procedimento de Recuperação de Desastres (Recovery Playbook)
Em caso de falha catastrófica no servidor físico `SRV-PGW-01`:
1. Provisionar servidor reserva (ou instância emergencial com Ubuntu Server 24.04 LTS + Docker).
2. Clonar o repositório Git oficial do projeto e restaurar o diretório `/iac/config` a partir do último snapshot válido do NAS (`db.sqlite` + `gerbil/key`).
3. Subir toda a stack com um único comando:
   ```bash
   cd iac && ./init_lab.sh
   ```
4. Executar a validação automática (`./test_connectivity.sh`) e confirmar a reconexão automática dos *Site Connectors* no painel (`http://localhost:3002`). **RTO estimado: < 30 minutos.**

---

## 6. PROCESSO DE MANUTENÇÃO, AUDITORIA E SEGURANÇA DA DOCUMENTAÇÃO

1. **Frequência de Auditoria e Validação**:
   * **Mensal**: Verificação automatizada de conectividade (`./test_connectivity.sh`) e inspeção dos logs de auditoria (`accessAuditLog` e `sshSessionLog` do Pangolin) buscando tentativas anômalas de login.
   * **Trimestral**: Conferência cruzada entre o inventário CMDB documentado e os ativos reais detectados na rede (via tabela ARP/MAC dos switches), além de teste de restauração de backup em ambiente de homologação.
   * **Semestral**: Inspeção física das etiquetas dos racks, teste de carga/autonomia de baterias dos No-breaks e inspeção visual da certificação de pontos críticos.
2. **Validação Prática ("Teste de Incidente às Cegas")**: Um técnico que não participou da montagem inicial deve ser capaz de subir e validar o ambiente de laboratório em menos de 15 minutos seguindo apenas `README.md` e `iac/README.md`.
3. **Segurança e Sigilo da Documentação**:
   * O código-fonte de infraestrutura e documentação técnica residem em **repositório privado** com controle de acesso por colaborador.
   * **Higiene de Segredos**: Bancos de dados ativos (`db.sqlite`), chaves privadas WireGuard (`gerbil/key`), certificados SSL (`acme.json`) e logs reais são **explicitamente bloqueados no `.gitignore`** para jamais vazar segredos ou tokens de sessão produtivos no histórico Git. Senhas administrativas de produção são armazenadas em cofre seguro criptografado (Bitwarden / KeePassXC).
