# 🧭 Manual de Primeiros Passos do Usuário — GeoConnect Pro (GEOSER / UFS)

Bem-vindo(a) ao guia rápido de utilização do ambiente de acesso remoto e dados espaciais dos laboratórios do **GEOSER (Salas CT-09 e CT-12)**. Este manual explica como pesquisar, processar dados e consultar mapas pelo navegador, seja dentro do campus, em casa ou durante coletas de campo.

---

## 1. Requisitos do Seu Computador Pessoal
* Qualquer computador, notebook ou tablet com conexão à internet (a partir de 5 Mbps já é suficiente).
* Navegador atualizado (**Google Chrome**, **Mozilla Firefox** ou **Microsoft Edge**).
* Smartphone com aplicativo autenticador instalado (**Google Authenticator**, **Microsoft Authenticator** ou **Aegis**) para verificação em dois passos.

---

## 2. Primeiro Acesso e Ativação da Segurança em Dois Passos
1. Abra seu navegador e acesse o portal da solução fornecido pela coordenação (no ambiente local: `http://localhost:3002`).
2. Insira seu **e-mail institucional** e **senha** recebidos da administração do laboratório.
3. No menu do seu perfil (canto superior direito) ➔ **Security / Segurança**, habilite a autenticação em dois passos:
   * Leia o **QR-Code** exibido na tela usando o aplicativo autenticador do seu celular.
   * Digite o código numérico de **6 dígitos** gerado pelo aplicativo para confirmar.
4. A partir desse momento, sempre que acessar os sistemas do laboratório fora do campus, será solicitado seu login e o código de 6 dígitos.

---

## 3. Como Abrir sua Estação de Trabalho do Laboratório (Sala 201)
Você não precisa baixar arquivos pesados de satélite no seu notebook pessoal:
1. No navegador, acesse o endereço da estação de trabalho atribuída a você (no laboratório local: **`https://ssh.localhost`**).
2. Caso o navegador exiba o aviso de certificado local em testes internos, clique em **Avançado** ➔ **Continuar mesmo assim**.
3. O sistema validará sua sessão automaticamente (ou solicitará seu login do portal).
4. Um **terminal interativo completo** da estação do laboratório abrirá diretamente dentro da aba do seu navegador.
5. Faça login com suas credenciais da estação (no laboratório de testes: usuário `pesquisador` / senha `geoser2026`).
6. Execute normalmente seus scripts Python (`GDAL`, `Rasterio`, `GeoPandas`) e análises com máxima velocidade dentro da rede interna da UFS!

---

## 4. Como Visualizar o Mapa de Camadas Espaciais (WebGIS) e Abrir no QGIS

### A. Visualização Rápida pelo Navegador
1. Acesse o portal de mapas protegido (no ambiente local: **`https://geoserver.localhost`** ou direto em **`http://localhost:8082`**).
2. Navegue pelo mapa de satélite do Campus São Cristóvão (UFS) e pelos municípios de Sergipe:
   * Clique nos marcadores dos prédios **CT-09 (Sala 101)** e **CT-12 (Sala 201)** para inspecionar as informações da infraestrutura.
   * Use o controle no canto superior direito para alternar entre **Imagem de Satélite** e **Mapa Cartográfico (OSM)** ou ativar a camada das **Estações Regionais do GEOSER**.

### B. Importação Direta no Software QGIS
1. Abra o **QGIS** no seu computador.
2. Clique no menu: **Camada (Layer)** ➔ **Adicionar Camada (Add Layer)** ➔ **Adicionar Camada Vetorial (Add Vector Layer)**.
3. Em **Tipo de Origem**, selecione **Protocolo: HTTP(S), cloud, etc.**
4. No campo **URI**, informe o endereço da camada disponibilizada no portal:
   ```text
   http://localhost:8082/geoserver/layers/ufs_infraestrutura.geojson
   ```
   *(Em ambiente de produção conectado ao site local, utilize a URL autenticada com seu token de sessão).*
5. Clique em **Adicionar** ➔ **Fechar**. Todos os pontos, linhas do backbone e polígonos do campus aparecerão georreferenciados em `EPSG:4674` (SIRGAS 2000).

---

## 5. Perguntas Frequentes (FAQ)
* **Minha internet caiu durante um processamento demorado. Perdi meu trabalho?**  
  **Não.** Todo o processamento roda fisicamente dentro das estações no campus da UFS. Basta reconectar a sua internet e abrir novamente a aba do navegador para retomar exatamente de onde parou.
* **Preciso instalar alguma VPN manual no Windows/Linux?**  
  **Não.** Todo o acesso cotidiano a estações e mapas WebGIS funciona diretamente pelo navegador web.
