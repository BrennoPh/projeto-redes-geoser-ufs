# Especificação de Entregáveis do Projeto de Redes

Para estruturar e documentar este novo projeto de redes baseado em Software Livre, consolidaremos as metodologias de Oppenheimer (Top-Down) para os artefatos de engenharia e topologia, e de Stallings para a governança, segurança e gerência. Abaixo está a especificação completa e detalhada de todos os entregáveis obrigatórios que comporão o escopo do projeto, prontos para serem incluídos na documentação oficial ou Termo de Referência (TR).

## 📦 ESPECIFICAÇÃO DOS ENTREGÁVEIS DO PROJETO

### 1. Análise de Requisitos

*  **Definição inicial do escopo e principais objetivos:**  Fazer uma caracterização clara, inequívoca e por escrito das necessidades do cliente.
*  ** Estudo de viabilidade** Quais as possibilidades de implantação? Há recursos disponíveis?
*  **Necessidades do usuário e da organização em termos de comunicação de dados**

### 2. Projeto Lógico (Logical Design Document)
O projeto lógico traduz os requisitos da aplicação em arquitetura de rede de dados, de forma independente de marcas de hardware.

*   **Diagrama de Arquitetura de Rede em Três Camadas:** Desenho da topologia estruturada em Core, Distribuição e Acesso, delimitando claramente o tráfego da área de trabalho dos usuários.
*   **Plano de Endereçamento IP e Alocação de VLANs:** Matriz de divisão de sub-redes (IPv4/IPv6) estruturada para isolar o ambiente de servidores dos computadores da área de trabalho:
    *   **VLAN de Gerência:** Exclusiva para acesso aos ativos (Switches, Roteadores).
    *   **VLAN de Servidores (DMZ/Local):** Onde rodarão os serviços de Software Livre.
    *   **VLAN de Usuários:** Destinada às N estações de trabalho.
*   **Matriz de Fluxo de Tráfego e Regras de Firewall (ACLs):** Tabela mapeando a origem, destino, portas técnicas e protocolos (ex: HTTP/HTTPS na porta 80/443, SSH na 22, DNS na 53) que estão explicitamente autorizados a trafegar entre as sub-redes.
*   **Arquitetura do Serviço de Software Livre:** Detalhamento do ecossistema Open Source selecionado (ex: Linux Ubuntu/Debian Server, Docker, Nginx como proxy reverso, banco de dados PostgreSQL/MySQL, monitoramento com Zabbix/Prometheus).

### 3. Projeto Físico (Physical Design Document)
O projeto físico mapeia a implementação real, infraestrutura civil e cabeamento estruturado.

*   **Planta Baixa de Infraestrutura e Lançamento de Cabos:** Diagrama identificando o trajeto das canaletas, eletrocalhas e tubulações desde o Rack Central até os pontos de rede próximos aos N computadores da área de trabalho.
*   **Layout e Diagrama de Ocupação do Rack:** Desenho em elevação vertical (escala em U) demonstrando o posicionamento físico de organizadores de cabos, Patch Panels, Switches, Servidores, NoBreak e bandeja de fusão óptica (se houver).

  Exemplo de diagrama em texto:
  
```
  ======================================================================
                   SISTEMA DE EXAUSTÃO (TETO DO RACK)
======================================================================
[U32] [======================= PAINEL DE VENTILAÇÃO =======================]
[U31] [=================== CALHA DE TOMADAS (PDU) 8T ======================]
[U30] [=================== ROTEADOR / FIREWALL BORDA ======================]
[U29] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U28] [=================== SWITCH CORE (PRINCIPAL) =========================]
[U27] [=================== PATCH PANEL 01 (DATACENTER) ====================]
[U26] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U25] [=================== SWITCH DE ACESSO 01 (PoE) =====================]
[U24] [=================== PATCH PANEL 02 (ESTRUTURADO) ===================]
[U23] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U22] [=================== SWITCH DE ACESSO 02 (PoE) =====================]
[U21] [=================== PATCH PANEL 03 (ESTRUTURADO) ===================]
[U20] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U19] [=================== SWITCH DE ACESSO 03 (DADOS) ====================]
[U18] [=================== PATCH PANEL 04 (CFTV / VOIP) ===================]
[U17] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U16] [======================== ESPAÇO VAGO / RESERVA =====================]
[U15] [======================== ESPAÇO VAGO / RESERVA =====================]
[U14] [======================== ESPAÇO VAGO / RESERVA =====================]
[U13] [=================== DIO (DISTRIBUIDOR INTERNO ÓPTICO) ==============]
[U12] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U11] [======================= BANDEJA FIXA DE TI ========================]
[U10] [     NAS / STORAGE (SISTEMA DE ARMAZENAMENTO DE VÍDEO/DADOS)        ] (2U)
[U09] [____________________________________________________________________]
[U08] [     SERVIDOR DE APLICAÇÃO 01 (LÂMINA DENSIDADE 2U)                 ] (2U)
[U07] [____________________________________________________________________]
[U06] [     SERVIDOR DE APLICAÇÃO 02 (LÂMINA DENSIDADE 2U)                 ] (2U)
[U05] [____________________________________________________________________]
[U04] [======================== ESPAÇO VAGO / RESERVA =====================]
[U03] [======================== ESPAÇO VAGO / RESERVA =====================]
[U02] [     NO-BREAK (UPS) SENOIDAL RACK MOUNT 3KVA                        ] (2U)
[U01] [____________________________________________________________________]
======================================================================
                         BASE DO RACK / RODÍZIOS
======================================================================
                    ::: ORGANIZADORES LATERAIS :::
  (Passam verticalmente da base ao topo nas laterais esquerda e direita)
```

*   **Plano de Identificação e Certificação de Cabos:** Tabela com a codificação visual do cabeamento estruturado (ex: etiquetas dos cabos Cat6 dos computadores al patch panel) e relatório de testes de atenuação e paradiafonia (Next/Fext).

### 4. BOM (Bill of Materials) com Orçamento Estimado
Tabela comercial contendo todos os componentes necessários para a implantação, priorizando servidores de prateleira compatíveis com Linux e ativos de rede de alta densidade para atender os N computadores.

| Item | Descrição Técnica | Qtd | Valor Unitário Estimado (R$) | Valor Total Estimado (R$) |
| :---: | :--- | :---: | :---: | :---: |
| 01 | Servidor de Rack (Mínimo: 2x Intel Xeon, 64GB RAM, SSD NVMe em RAID) para o Software Livre | 01 | R$ 25.000,00 | R$ 25.000,00 |
| 02 | Switch Gerenciável L2/L3 com portas Gigabit suficientes para atender as N estações | Conforme N | R$ 3.500,00 | R$ 3.500,00 |
| 03 | Roteador / Firewall de Borda Dedicado corporativo | 01 | R$ 4.000,00 | R$ 4.000,00 |
| 04 | NoBreak Senoidal Online Dupla Conversão (Rack 2U) com autonomia de 30min | 01 | R$ 6.000,00 | R$ 6.000,00 |
| 05 | Caixa de Cabo de Rede Cat6 UTP (305 metros) | Conforme N | R$ 850,00 | R$ 850,00 |
| 06 | Patch Panel Cat6 de 24 portas (Rack 19") | Conforme N | R$ 450,00 | R$ 450,00 |
| 07 | Conectores RJ-45 Cat6, Patch Cords de 1.5m e material de infraestrutura (canaletas/parafusos) | Lote | R$ 1.500,00 | R$ 1.500,00 |
| 08 | Mão de obra de Instalação, Lançamento de Cabos, Configuração e Certificação | Lote | Sob Consulta | Sob Consulta |

### 5. Manual da Solução para Gestores e Treinamento de Usuários
Uma página de Wiki apresentando uma solução de serviço para gestores, com demonstração do funcionamento do software implantado e passo-a-passo para teste.

Use o modelo disponibilizado no repositório do time de sua turma (https://github.com/orgs/DCOMP-UFS/teams/lab-redes-turmaN-2026-2)  para editar o wiki do manual de sua solução, disponibilizado no wiki de catálogo da sua turma 


*    Resumo da solução

*   **Vídeos de Treinamento Rápido:** Repositório de pequenos tutoriais em vídeo (screencasts) com as principais funcionalidades do software livre implementado.

*  Lista com requisitos mínimos de hardware necessários para seu serviço proposto
  
*     **Manual de Primeiros Passos:** Passo a passo de como acessar o sistema via navegador web ou cliente dedicado a partir dos computadores da área de trabalho.


### 6. Template de Projeto no GitHub
O repositório oficial no GitHub será a "única fonte da verdade" do projeto, estruturado para suportar o conceito de Infrastructure as Code (IaC) e documentação viva.

*   **README.md principal:** Descrição executiva do projeto, topologia macro em formato de imagem ou texto e guia rápido de implantação.
*   **Pasta /docs:** Contendo os arquivos em Markdown (.md) e diagramas do projeto lógico e físico.
*   **Pasta /iac:** Contendo os arquivos de automação para subir o serviço de software livre de forma idêntica (ex: arquivos docker-compose.yml) e README.md com passo-a-passo para testar software na infraestrutura disponibilizada para a turma.
*   **Pasta /landing-page:** O código-fonte de treinamento dos usuários para que possa sofrer deploy automatizado (Wiki).
