# 🎬 Roteiro de Gravação dos Vídeos de Treinamento (Screencasts)

Este roteiro foi preparado para você gravar os **4 vídeos curtos (1m30s a 2m00s cada)** exigidos no **Entregável 5 (Manual da Solução para Gestores e Treinamento de Usuários)**.

---

## 🛠️ Preparação Antes de Gravar
1. **Software de Gravação (Linux/Ubuntu):**
   * Use o **OBS Studio** (`sudo apt install obs-studio`) ou o gravador nativo do Ubuntu (`Ctrl + Shift + Alt + R`).
   * Grave em resolução **1920x1080 (Full HD)** para que textos de terminal e menus fiquem bem nítidos.
2. **Certifique-se de que o Laboratório IaC está rodando:**
   ```bash
   cd iac && ./init_lab.sh && ./test_connectivity.sh
   ```
3. **Regra do Catálogo da Turma (Atenção!):**
   * Nos vídeos destinados ao **Wiki Comercial do Catálogo** (público de gestores), refira-se à solução pelo nome comercial **GeoConnect Pro**, **sem citar** o nome do software open-source original (`Pangolin`) nem siglas técnicas complexas no áudio dos Vídeos 1 e 3.
   * No **Vídeo 4** (validação técnica para o professor da disciplina), você pode mostrar o terminal e os testes normalmente.
4. **Onde Hospedar os Vídeos:**
   * Suba os 4 arquivos `.mp4` no **YouTube** como **"Não listado"** (melhor opção para incorporar no Wiki e na `landing-page/index.html`) ou no **Google Drive** (com link público de visualização).

---

## 🎥 Vídeo 1 — Apresentação Executiva e Login Seguro no GeoConnect Pro (~1m 30s)
* **Objetivo:** Mostrar para um gestor como funciona o portal administrativo e o controle de acesso protegido.
* **O que mostrar na tela:**
  1. Abrir o navegador no Dashboard (`http://localhost:3002` ou URL da AWS).
  2. Fazer login com `admin@geoserver.ufs.br` / `@Admin123`.
  3. Mostrar a organização `geoser-ufs` e o site conectado (`GEOSER-UFS` com status **Disponível / Online**).
  4. Clicar em **Recursos Públicos** e mostrar os dois recursos publicados (`GeoServer e Camadas Espaciais` e `Workstation 01 - GEOSER`).
* **Fala sugerida (Narração):**
  > *"Olá! Neste vídeo rápido vamos conhecer o painel gerencial do GeoConnect Pro. Toda a solução roda instalada localmente nos equipamentos da instituição, sem depender de nuvens externas caras. Aqui no painel central, o gestor visualiza em tempo real as unidades conectadas e os recursos disponíveis para a equipe — como servidores de mapas e estações de trabalho — tudo protegido por login individual, autenticação em dois passos e sem expor portas da rede para a internet."*

---

## 🎥 Vídeo 2 — Operando a Área de Trabalho e Terminal da Estação pelo Navegador (~2m 00s)
* **Objetivo:** Demonstrar na prática um pesquisador operando o **Desktop Gráfico Linux (XFCE)** e o terminal de uma estação potente do laboratório diretamente pelo navegador.
* **O que mostrar na tela:**
  1. Abrir **`https://desktop.<SEU_IP>.sslip.io`** (ou `http://localhost:6080`) no navegador, mostrando a área de trabalho gráfica completa da Workstation (clicável com mouse, com menu *Applications*, *Task Manager / Monitor de Processos* para visualizar CPU/RAM e processos ao vivo, e *Terminal*).
  2. Abrir uma aba em **`https://terminal.<SEU_IP>.sslip.io`** (ou `https://ssh.localhost`) e logar com usuário **`pesquisador`** e senha **`geoser2026`**.
  3. Digitar os comandos abaixo devagar para aparecerem bem na gravação:
     ```bash
     whoami && hostname
     ip addr show eth0
     curl -s http://geoserver_mock/geoserver/wms | head -n 10
     mkdir -p ~/projeto_sergipe && echo "Processamento Sentinel-2 OK" > ~/projeto_sergipe/status.log && cat ~/projeto_sergipe/status.log
     ```
* **Fala sugerida (Narração):**
  > *"Agora vamos simular um pesquisador acessando de casa uma das 48 estações de trabalho da Sala 201 diretamente pelo navegador web, sem precisar instalar nenhum programa extra. Aqui vemos a área de trabalho gráfica completa do computador do laboratório rodando dentro do navegador, com gerenciador de arquivos e monitor de processos em tempo real, além do terminal remoto. A estação consulta o servidor de mapas em alta velocidade na rede interna e executa rotinas pesadas sem que eu precise baixar dezenas de gigabytes para o meu notebook pessoal."*

---

## 🎥 Vídeo 3 — Central de Processamentos, WebGIS e Integração com QGIS (~2m 00s)
* **Objetivo:** Demonstrar a interface navegável completa com mapas espaciais, disparo de processamentos e telemetria das estações.
* **O que mostrar na tela:**
  1. Abrir **`https://geoserver.<SEU_IP>.sslip.io`** (ou `http://localhost:8082`) no navegador.
  2. Na aba **🗺️ Mapa Espacial**, clicar nos marcadores **CT-09 (Sala 101)** e **CT-12 (Sala 201)** e ligar a camada **"Estações GEOSER (Sergipe)"**.
  3. Clicar na aba **⚙️ Central de Processamentos**: mostrar os KPIs e barras de progresso ao vivo, clicar em **"+ Novo Processamento"** para disparar um job Sentinel-2/Landsat-9 e clicar em **"Ver Logs GDAL/PostGIS"**.
  4. Clicar na aba **🖥️ Estações & Recursos** (mostrar carga de CPU/GPU/RAM dos servidores e workstations) e na aba **📚 Catálogo OGC & QGIS** (inspecionar o GeoJSON ao vivo e copiar a URL para o QGIS).
* **Fala sugerida (Narração):**
  > *"Neste terceiro passo, acessamos o portal unificado de mapas e processamentos da solução. Aqui os pesquisadores navegam pelo mapa de satélite do Campus UFS e das estações em Sergipe, acompanham os jobs de processamento em andamento, disparam novas análises de satélite e monitoram o consumo de CPU e GPU de cada estação em tempo real — além de copiar com um clique a URL padronizada para abrir as camadas diretamente no QGIS."*

---

## 🎥 Vídeo 4 — Prova de Segurança Zero-Trust e Bateria de Testes IaC (~1m 30s)
* **Objetivo:** Comprovar tecnicamente (para auditoria e banca da disciplina) que o bloqueio sem credencial e os túneis funcionam.
* **O que mostrar na tela:**
  1. Abrir uma **Janela Anônima (Ctrl+Shift+N)** no navegador e tentar acessar **`https://geoserver.localhost`**. Mostrar que o acesso é imediatamente interceptado e redirecionado para a tela de login (bloqueando usuários sem sessão).
  2. Abrir o terminal da sua máquina Linux na pasta `iac/` e rodar:
     ```bash
     ./test_connectivity.sh
     docker logs pangolin_gerbil | grep -E "WireGuard|Peer" | tail -n 10
     ```
  3. Mostrar os **8 testes aprovados (0 falhas)** e a interface `wg0` ativa com o peer criptografado.
* **Fala sugerida (Narração):**
  > *"Por fim, realizamos o teste de segurança e validação técnica. Ao tentar acessar o endereço do servidor de mapas em uma janela anônima sem autenticação, o gateway intercepta a chamada imediatamente e exige login. No terminal de homologação, executamos a bateria automatizada com 7 verificações de serviço, WMS, GeoJSON, SSH e bloqueio perimetral — todas aprovadas — além de confirmar o túnel criptografado ativo sem nenhuma porta sensível exposta na borda."*

---

## ✅ Checklist Pós-Gravação
Depois de subir os 4 vídeos no YouTube/Drive:
1. Cole os 4 links no arquivo `landing-page/wiki-manual-catalogo.md`.
2. Cole os códigos `embed` (ou links) nos 4 cards da seção `#videos` do arquivo `landing-page/index.html`.
3. Faça `git add . && git commit -m "docs: adiciona links dos videos e demo AWS" && git push`.
