# BlackDesertManager
Sistema de gestão de Lifeskills (profissões) para o Black Desert Online.

# 🎯 Objetivo
É um sistema para gerenciamento de itens, receitas e produção para as profissões do jogo Black Desert Online.
Serve de suporte e ferramenta de análise de viabilidade e lucro.

Além disso ele tem por objetivo colocar em prática meus conhecimentos em Delphi, aplicando conceitos como:
<br><br>
• Baixo acoplamento<br>
• SOLID<br>
• Código Limpo<br>
• Arquitetura organizada<br>

# ⚙️ Tecnologias
• Delphi 13
• Docker
• PostgreSQL 18

# 📂 Arquitetura do projeto
O projeto está organizado por contexto ou <strong>Package By Feature</strong>, com isso todas as classes e formulários estão organizados dentro de uma hierarquia de dependências:

<img width="382" height="507" alt="image" src="https://github.com/user-attachments/assets/9afca73d-337c-4450-ba2c-e254522fb9bb" />

# 🏛️ Arquitetura da aplicação
O sistema foi arquitetado baseado no padrão MVP (Model-View-Presentation), com o objetivo de separar responsabilidades:

## ⚙️ Core - Bootstraper
Inicializador de middlewares que recebe abstrações de middlewares e os executa antes da abertura do form principal da aplicação.

<img width="915" height="266" alt="image" src="https://github.com/user-attachments/assets/c251faf9-8b31-4552-8690-78bf2285f8f1" />

## ⚙️ Core - Migrations
Abstração do versionamento do banco de dados, responsável por armazenar comandos SQL em ordem de execução como histórico e, em caso de versão inferior do banco, executa os comandos faltantes automaticamente.



