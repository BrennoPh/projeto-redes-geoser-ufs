# 📘 Manual Executivo: ConnectGeo

> **Empresa Fornecedora:** Brenno Phelipe Silva dos Santos  
> **Categoria do Serviço:** Monitoramento e Segurança (Controle de Acesso Remoto Corporativo)  
> **Modelo de Implantação:** Instalação Local (na infraestrutura do cliente) realizada pela nossa equipe

---

## 1. O que é e para que serve?

O **ConnectGeo** é uma solução instalada diretamente na rede da sua empresa ou instituição para ajudar gestores e equipes técnicas a **acessarem computadores, sistemas visuais e bases de mapas internos de qualquer lugar**, mantendo total privacidade, desempenho local e controle rigoroso sobre quem entra no ambiente.

Em muitos escritórios, consultorias de engenharia e laboratórios, os arquivos pesados e os computadores de alto desempenho ficam presos na rede interna. Liberar acesso externo da forma tradicional costuma expor a rede a invasões ou exigir soluções caras em nuvem que cobram por volume de dados transferidos. O **ConnectGeo** resolve esse problema: todo o processamento pesado permanece dentro dos equipamentos locais do cliente, enquanto o usuário autorizado opera sua estação de trabalho ou consulta mapas diretamente pelo navegador, de forma simples e protegida.

**Principais benefícios para a empresa:**
* **Autonomia e Privacidade Total:** Todos os arquivos, projetos, credenciais de acesso e registros de atividade ficam armazenados exclusivamente dentro do servidor local da sua organização, sem envio de dados confidenciais para terceiros.
* **Prevenção de Falhas e Segurança Preventiva:** A plataforma cria um ponto único de entrada verificado em duas etapas (senha pessoal + código temporário no celular), bloqueando conexões desconhecidas e permitindo encerrar qualquer acesso em segundos.
* **Economia e Acesso Sem Fronteiras:** Equipes em campo, trabalho remoto ou unidades externas utilizam as máquinas rápidas do escritório pelo navegador, sem precisar comprar novos notebooks potentes nem pagar mensalidades por usuário em nuvem.

---

## 2. Como funciona a contratação e implantação local

Diferente de plataformas externas que dependem de assinaturas mensais recorrentes por usuário, o **ConnectGeo** é implantado **dentro da infraestrutura física da sua empresa**, garantindo velocidade máxima na rede interna e previsibilidade de custos:

1. **Aquisição dos Equipamentos:** Sua empresa providencia o servidor dedicado local e os itens básicos de proteção e conectividade listados na tabela de compras abaixo (ou utiliza a estrutura existente, se compatível).
2. **Instalação Chave na Mão:** A equipe técnica de **Brenno Phelipe Silva dos Santos** realiza toda a preparação do servidor, configuração das regras de segurança por perfil de usuário, integração com a rede elétrica/lógica e testes de acesso em todas as estações de trabalho.
3. **Acesso Interno e Remoto Simplificado:** Após a entrega, o gestor administra permissões pelo navegador e os colaboradores autorizados acessam os sistemas e estações remotas com login protegido, sem necessidade de configurações complexas em casa ou em campo.

---

## 3. Lista de Compras: Equipamentos Necessários (Infraestrutura Local)

Para que nossa equipe instale o sistema e ele opere de forma contínua e estável, sua empresa precisará disponibilizar a seguinte estrutura física local:

| Equipamento | Especificação Mínima (Para Cotação) | Obrigatório? | Para que serve na solução? |
| :--- | :--- | :---: | :--- |
| **Servidor Local Dedicado (Porta de Entrada e Controle)** | Processador 4 núcleos (Intel Xeon ou Core i5/i7 equivalente), 16 GB de memória RAM, SSD NVMe de 480 GB, 2 placas de rede Gigabit | Sim | **Equipamento principal** onde o software ConnectGeo será instalado e onde as regras de acesso e registros ficam armazenados com segurança. |
| **Roteador / Firewall de Borda Corporativo** | Roteador ou firewall empresarial com suporte a gerenciamento de tráfego e segmentação de rede | Sim | Ponto de entrada da internet na empresa que encaminha com segurança as conexões autorizadas até o servidor local. |
| **Switch de Rede Gerenciável** | Switch Gigabit Ethernet de 24 ou 48 portas (com portas de fibra para interligação entre salas/andares, se houver mais de um ambiente) | Recomendado | Interliga as estações de trabalho, servidores de arquivos/mapas e antenas Wi-Fi, garantindo velocidade e isolamento entre setores. |
| **Nobreak (Sistema de Energia Ininterrupta)** | Nobreak senoidal de 1200 VA a 3000 VA (ou superior conforme quantidade de servidores) | Recomendado | Protege o servidor local contra quedas ou oscilações de energia elétrica, evitando interrupções para usuários externos e perda de dados. |

> **Resumo para o Setor de Compras:** Caso a empresa ou laboratório já possua rede cabeada, switch e link de internet funcionando, o único investimento em hardware será a compra de **1 servidor local dedicado** e **1 nobreak profissional** (custo estimado dentro da faixa **🟢 Baixo — até R$ 50.000**).

---

## 4. Acesso à Versão de Demonstração na Nuvem (Test Drive)

Antes de adquirir os equipamentos ou agendar a instalação local, você pode testar as funcionalidades do sistema através do nosso ambiente de demonstração hospedado na nuvem:

* **Painel Administrativo ConnectGeo (Nuvem):** `http://100.53.118.235.sslip.io:3002`
* **Portal de Mapas (Demonstrativo):** `https://geoserver.100.53.118.235.sslip.io`
* **Estação de Trabalho Virtual (Acesso pelo Navegador):** `https://desktop.100.53.118.235.sslip.io`
* **Usuário de Demonstração:** `admin@geoserver.ufs.br`
* **Senha:** `@Admin123` *(caso o ambiente de demonstração esteja desligado para economia em nuvem fora do horário da apresentação, solicite à nossa equipe a ativação antes do acesso)*

### Roteiro de Avaliação Rápida (3 minutos):
1. **Painel Principal:** Ao entrar no endereço do painel administrativo, observe a lista de unidades conectadas, o status de disponibilidade dos recursos publicados e os controles de permissão por colaborador.
2. **Simulação Prática (Estação Remota no Navegador):** Clique ou acesse **Estação de Trabalho Virtual** (`desktop.100.53.118.235.sslip.io`) para visualizar a tela completa de um computador do laboratório funcionando diretamente dentro do navegador, pronto para uso sem instalação de programas locais.
3. **Portal de Mapas e Acompanhamento:** Acesse o endereço do **Portal de Mapas** (`geoserver.100.53.118.235.sslip.io`) para navegar pelo mapa interativo da região e conferir os registros de atividade mantidos no painel gerencial para auditoria da diretoria.

### Vídeos Demonstrativos do Serviço em Funcionamento:
* **01 — Visão Geral do Painel e Login Seguro:** https://youtu.be/o5S-SKN6OCI
* **02 — Acesso Remoto à Estação de Trabalho pelo Navegador:** https://youtu.be/foxg9J41FxQ
* **03 — Portal WebGIS, Central de Processamentos e Integração Cartográfica:** https://youtu.be/dhfF8drkP1o

*(Nota: Este ambiente na nuvem utiliza dados cartográficos e estações simuladas exclusivamente para demonstração comercial, podendo ser reiniciado automaticamente entre sessões de avaliação).*

---

## 5. Suporte e Implantação

* **Empresa Responsável:** Brenno Phelipe Silva dos Santos — Soluções em Redes e Acesso Corporativo
* **Consultor Técnico:** Brenno Phelipe Silva dos Santos
* **Prazo de Instalação Local:** 2 a 5 dias úteis após a entrega e energização dos equipamentos locais na organização
