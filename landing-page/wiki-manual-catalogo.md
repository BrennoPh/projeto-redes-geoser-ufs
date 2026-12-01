# 📘 Manual Executivo: GeoConnect Pro

> **Empresa Fornecedora:** Brenno Phelipe Silva dos Santos – Consultoria e Soluções em Conectividade Corporativa  
> **Categoria do Serviço:** Segurança e Controle de Acesso (Acesso Remoto Corporativo e Produtividade Local)  
> **Modelo de Implantação:** Instalação Local (na infraestrutura do cliente) realizada pela nossa equipe  
> **Investimento Estimado em Hardware:** 🟢 Baixo (até R\$ 50.000)

---

## 1. O que é e para que serve?

O **GeoConnect Pro** é uma solução corporativa instalada diretamente na rede da sua empresa ou laboratório para ajudar gestores e equipes a **acessarem com segurança seus computadores e servidores internos de qualquer lugar**, mantendo total privacidade, desempenho local e controle absoluto sobre os dados.

Em organizações que lidam com bases de dados volumosas, plantas de engenharia, mapas de satélite ou softwares que exigem computadores potentes, o trabalho fora do escritório costuma enfrentar dois entraves: a demora extrema para baixar arquivos gigantescos pela internet comum e o risco de expor a rede interna a invasões ao abrir acessos convencionais.

O **GeoConnect Pro** resolve esse problema pela raiz: todo o processamento pesado continua acontecendo dentro dos computadores rápidos da empresa, enquanto o colaborador opera a tela do seu posto de trabalho ou sistema visual diretamente pelo navegador de internet, com fluidez e proteção em duas etapas.

**Principais benefícios para a empresa:**
* **Autonomia e Soberania Total dos Dados:** Todos os arquivos estratégicos, bancos de dados e registros de acesso ficam armazenados exclusivamente dentro da própria organização, sem depender de nuvens de terceiros para a operação diária.
* **Produtividade Imediata de Qualquer Lugar:** Colaboradores em casa, em viagens ou em trabalho de campo utilizam notebooks simples para operar estações de trabalho de alto desempenho da empresa sem precisar baixar arquivos pesados.
* **Prevenção de Invasões e Acesso Blindado:** O ambiente interno permanece invisível para varreduras maliciosas na internet. Todo acesso exige senha individual e código temporário de confirmação no celular do usuário.
* **Continuidade Sem Perda de Trabalho:** Se a conexão residencial do colaborador oscilar, as rotinas e programas continuam rodando normalmente no equipamento da empresa, permitindo retomar do mesmo ponto ao reconectar.

---

## 2. Como funciona a contratação e implantação local

Diferente de plataformas externas que cobram assinaturas mensais elevadas por usuário ou por volume de tráfego, o **GeoConnect Pro** é implantado **dentro da infraestrutura física da sua organização**, garantindo velocidade máxima na rede interna e previsibilidade orçamentária:

1. **Aquisição dos Equipamentos:** A organização providencia o servidor dedicado básico e os itens listados na tabela de compras abaixo (ou aproveita ativos de rede já existentes).
2. **Instalação Chave na Mão:** Nossa equipe técnica realiza toda a montagem do ambiente, configuração das camadas de proteção, cadastro dos perfis de acesso por setor e integração aos computadores internos.
3. **Acesso Interno e Remoto Simplificado:** Após a entrega, gestores e colaboradores acessam suas estações e sistemas visuais pelo navegador de qualquer computador autorizado, com aprovação em dois passos no smartphone.

---

## 3. Lista de Compras: Equipamentos Necessários (Infraestrutura Local)

Para que nossa equipe realize a instalação do sistema e garanta operação contínua e estável, sua organização precisará disponibilizar os seguintes requisitos mínimos de hardware local:

| Equipamento | Especificação Mínima (Para Cotação) | Obrigatório? | Para que serve na solução? |
| :--- | :--- | :---: | :--- |
| **Servidor Local Dedicado (Rack 1U ou Torre Compacta)** | Processador corporativo de 8 núcleos, 32 GB de memória RAM com correção de erros, 2 discos SSD de 480 GB em espelhamento de segurança e 2 portas de rede de alta velocidade (1 Gbps ou 10 Gbps). *(Estimativa: R\$ 18.000,00)* | Sim | **Equipamento principal** onde a plataforma de acesso seguro é instalada e onde ficam armazenados os perfis e registros de auditoria. |
| **Nobreak Profissional (Senoidal Online)** | Nobreak de 3.000 VA (formato Rack 2U ou Torre) com autonomia mínima de 30 minutos e proteção contra surtos elétricos. *(Estimativa: R\$ 6.000,00)* | Recomendado | Protege o servidor central contra quedas de energia e evita desligamentos bruscos ou perda de registros. |
| **Roteador / Gateway da Empresa** | Roteador corporativo conectado ao link de internet banda larga já existente no prédio (dispensa contratação de endereço IP fixo dedicado). | Sim | Ponto de entrada da internet que encaminha os usuários externos até o servidor central de forma protegida. |
| **Switch de Rede Corporativo** | Switch Gigabit Ethernet de 24 ou 48 portas (gerenciável) compatível com a rede cabeada da empresa. | Sim *(se já houver, aproveita-se)* | Interliga o servidor central aos computadores e estações de trabalho da área operacional com máxima velocidade. |

> **Resumo para o Setor de Compras:** Caso a empresa ou laboratório já possua rede cabeada, switch e link de internet em funcionamento, o investimento exclusivo para implantar o **GeoConnect Pro** resume-se à aquisição de **1 Servidor Local Dedicado** e **1 Nobreak profissional** (investimento total estimado de **R\$ 24.000,00**, enquadrado na faixa **🟢 Baixo — até R\$ 50.000**).

---

## 4. Acesso à Versão de Demonstração na Nuvem (Test Drive)

Antes de adquirir os equipamentos ou agendar a implantação local, o gestor pode testar na prática o funcionamento da solução em nosso ambiente de demonstração na nuvem:

* **Link de Acesso (Portal Nuvem):** `[INSERIR_LINK_DO_PORTAL_DEMO_AWS]` *(ex.: `http://<IP-DA-AWS>:3002`)*
* **Link Direto do Portal de Mapas (Demo):** `[INSERIR_LINK_DO_PORTAL_MAPAS_AWS]` *(ex.: `https://geoserver.<SEU-DOMINIO>`) *
* **Link Direto do Terminal Remoto (Demo):** `[INSERIR_LINK_DO_TERMINAL_AWS]` *(ex.: `https://terminal.<SEU-DOMINIO>`)*
* **Usuário Avaliador:** `admin@geoserver.ufs.br` *(ou usuário demo criado para a banca)*
* **Senha:** `@Admin123` *(para ambiente de demonstração)*

### Roteiro de Avaliação Rápida (3 minutos):
1. **Painel Principal:** Ao fazer login no portal, visualize a lista de **Recursos Públicos** e os **Sites Conectados**, observando o status em tempo real de disponibilidade da unidade remota sem expor portas diretas.
2. **Simulação Prática de Acesso Remoto:** Clique no recurso **Workstation 01 - GEOSER** (usuário de sessão: `pesquisador` / senha: `geoser2026`) ou abra **GeoServer e Camadas Espaciais** para comprovar que tanto o console operacional quanto o visualizador interativo de mapas abrem diretamente no navegador após a validação de segurança.
3. **Auditoria de Acessos:** No painel gerencial, consulte o histórico de sessões e logs de autenticação para comprovar a rastreabilidade exigida pela diretoria.

*(Nota: Este ambiente de demonstração utiliza dados simulados estritamente para avaliação executiva).*

---

## 5. Manual de Primeiros Passos (Para Usuários)

Como acessar o sistema a partir dos computadores da área de trabalho, de casa ou em campo:

1. **Abra o Navegador Web:** Utilize Google Chrome, Microsoft Edge ou Firefox em qualquer computador ou notebook e acesse o endereço do portal da sua instituição.
2. **Login e Duplo Fator (Primeiro Acesso):** Informe seu e-mail e senha corporativos. No primeiro acesso, aponte a câmera do celular no aplicativo autenticador (Google Authenticator ou similar) para ler o QR-Code e digite o código de 6 dígitos exibido.
3. **Escolha o Ambiente de Trabalho:**
   * Para operar uma estação de trabalho do laboratório, clique em **Workstation 01** no menu de recursos e autentique sua sessão na máquina.
   * Para visualizar mapas e camadas geográficas da instituição diretamente na tela, clique em **Portal de Mapas Interativos**.
4. **Encerramento Seguro:** Ao finalizar o turno, apenas feche a aba ou clique em **Sair** no portal para encerrar a sessão autenticada.

---

## 6. Vídeos de Treinamento Rápido (Screencasts)

Assista aos tutoriais curtos com o passo a passo visual das principais funcionalidades da solução:

| Nº | Título do Tutorial em Vídeo | Duração Média | O que demonstra na prática | Link do Vídeo |
| :---: | :--- | :---: | :--- | :---: |
| **01** | **Visão Geral e Login Seguro no GeoConnect Pro** | 1m 30s | Acesso ao painel gerencial, organização de recursos e validação de acesso protegido. | `[INSERIR_LINK_VIDEO_01]` |
| **02** | **Operando uma Estação Remota pelo Navegador** | 2m 00s | Abertura da estação do laboratório no browser, verificação de rede interna e execução de tarefas. | `[INSERIR_LINK_VIDEO_02]` |
| **03** | **Visualizador de Mapas Interativos e Uso no QGIS** | 2m 00s | Navegação nas camadas de satélite, infraestrutura dos prédios e importação no aplicativo desktop de mapas. | `[INSERIR_LINK_VIDEO_03]` |
| **04** | **Bloqueio de Acessos Não Autorizados e Testes** | 1m 30s | Prova prática em janela anônima mostrando que ninguém acessa os sistemas internos sem credencial válida. | `[INSERIR_LINK_VIDEO_04]` |

---

## 7. Suporte e Implantação

* **Empresa Responsável:** Brenno Phelipe Silva dos Santos – Consultoria em Infraestrutura e Conectividade
* **Consultor Técnico:** Brenno Phelipe Silva dos Santos (`brennoph@academico.ufs.br`)
* **Prazo de Instalação Local:** 2 a 3 dias úteis após a entrega dos equipamentos homologados na sede do cliente.

---

<!--
==========================================================================
TRECHO PARA ADICIONAR NA PÁGINA "Home" DO WIKI DE CATÁLOGO DA TURMA 2
Copie a linha abaixo e cole dentro da tabela da seção:
"🛡️ Segurança e Controle de Acesso" em:
https://github.com/DCOMP-UFS/lab-redes-turma2-2026-2-catalogo/wiki
==========================================================================

| **GeoConnect Pro** | Brenno Phelipe Silva dos Santos | 🟢 Baixo<br>(até R$ 50.000) | [📘 Acessar Manual](GeoConnect-Pro) |

(Certifique-se de criar a nova página no Wiki com o título exato "GeoConnect Pro" para o link funcionar!)
-->
