# Black Desert Manager

Aplicativo desktop para organizar itens e receitas de produção de *Black Desert Online*. O sistema mantém preços e custos dos itens, composições de receitas e calcula os materiais e custos estimados para uma quantidade de produção.

## Funcionalidades

- Cadastro, consulta, edição e remoção de itens, com preço de mercado e custo de produção.
- Cadastro, consulta, edição e remoção de receitas compostas por itens e quantidades.
- Consulta de uma receita para calcular os materiais e custos de uma produção.
- Atualização do esquema do banco de dados na inicialização por meio de migrations versionadas.

## Tecnologias

- Delphi com framework VCL para a interface Windows.
- FireDAC para acesso a dados.
- PostgreSQL 18 como banco de dados.
- Docker Compose para iniciar o banco local.

## Requisitos

- Windows e Embarcadero Delphi com suporte a VCL e FireDAC.
- Docker Desktop com Docker Compose.
- Driver cliente PostgreSQL `libpq.dll` compatível com a arquitetura da aplicação.

O caminho da biblioteca PostgreSQL está atualmente definido em `src/Infraastructure/Connection/uConnection.pas` como `C:\Program Files\PostgreSQL\18\bin\libpq.dll`. Ajuste esse caminho para a instalação local, se necessário.

## Configuração e execução

1. Clone o repositório e abra `BlackDesertManager.dproj` no Delphi.
2. Mantenha o `.env` versionado conforme fornecido: ele contém a configuração pública do cenário de testes usada pelo `compose.yaml` (`DB_USERNAME`, `DB_PASSWORD` e `DB_DATABASE`). Esses valores são destinados apenas ao ambiente local descartável de desenvolvimento/teste; não os reutilize em produção ou em serviços com dados reais.
3. Inicie o PostgreSQL:

   ```bash
   docker compose up -d
   ```

4. Confira se o banco está pronto:

   ```bash
   docker compose ps
   ```

5. Compile e execute `BlackDesertManager.dproj` no Delphi.

O Compose publica o PostgreSQL na porta `5432` do computador. No estado atual, a aplicação conecta a `localhost:5432` usando banco, usuário e senha definidos diretamente em `uConnection.pas`. Os valores atuais correspondem ao `.env` de teste e à configuração do contêiner. A aplicação ainda não carrega as variáveis do `.env`; se alterar o cenário de teste, atualize também os valores em `uConnection.pas`.

Para parar o banco sem remover os dados:

```bash
docker compose down
```

Os dados são armazenados no volume nomeado `vol_blackdesertmanager`. Para remover também o volume e os dados persistidos, use `docker compose down -v`.

## Inicialização e bootstrapper

O ponto de entrada é `BlackDesertManager.dpr`. Após inicializar a aplicação VCL, ele cria um `TBootstrapper`, registra o serviço de migrations como middleware e executa a sequência de inicialização. Só depois disso a janela principal é criada.

O bootstrapper mantém uma lista de componentes que implementam `IMiddleware` e chama `Execute` em cada um. Assim, tarefas de inicialização podem ser registradas sem acoplá-las diretamente ao formulário principal. No momento, o único middleware registrado é o serviço de migrations.

O serviço de migrations é montado por `TMigrationsServiceFactory`, que combina a conexão, o repositório de migrations e a lista declarada em `TMigrationsData`. Na inicialização:

1. O repositório garante que a tabela `migrations` exista.
2. O serviço consulta a maior versão registrada.
3. Executa as migrations posteriores a essa versão, em ordem.
4. Registra cada migration executada com versão, descrição, SQL e data.

As migrations existentes são:

| Versão | Alteração |
| --- | --- |
| 1 | Cria `ITEMS`, com descrição, preço de mercado e custo de produção. |
| 2 | Cria `RECIPES`. |
| 3 | Cria `RECIPE_ITEMS`, com item e quantidade. |
| 4 | Adiciona a chave estrangeira de `RECIPE_ITEMS.item_id` para `ITEMS.id`. |
| 5 | Adiciona `recipe_id` a `RECIPE_ITEMS`. |

Para evoluir o banco, acrescente uma nova migration com uma versão maior em `src/Core/Migrations/Data/uMigrations.Data.pas`. Migrations aplicadas não devem ser renumeradas nem alteradas: instalações existentes dependem do histórico registrado na tabela `migrations`. O projeto não define migrations de rollback.

## Organização do código

O código está organizado por responsabilidade e funcionalidade:

```text
src/
├── Core/
│   ├── Bootstrap/       # Contratos e execução de middlewares de inicialização
│   ├── DependencyInjector/ # Montagem das dependências das funcionalidades
│   └── Migrations/      # Definição, execução e registro das migrations
├── Features/
│   ├── Itens/           # Cadastro e persistência de itens
│   ├── Production/      # Consulta e cálculo da produção
│   └── Recipes/         # Cadastro e persistência de receitas
├── Infraastructure/
│   └── Connection/      # Conexão FireDAC com PostgreSQL
└── Shared/
    └── Libs/            # Componentes e utilitários VCL compartilhados
```

Nas funcionalidades, as responsabilidades seguem as camadas:

- **Forms** apresentam a interface VCL e recebem as ações do usuário.
- **Presenters** coordenam os formulários, serviços e dados exibidos.
- **Services** expõem as operações da funcionalidade.
- **Repositories** executam as consultas e alterações no banco.
- **Entities** representam itens, receitas e dados de produção.
- **Interfaces** definem os contratos entre camadas, permitindo que as implementações dependam de abstrações.

O `TDependencyInjector` compõe as dependências de itens, receitas e produção usando a conexão compartilhada. Para adicionar uma funcionalidade, mantenha as dependências entre camadas pelos contratos e concentre o SQL nos repositórios.

## Esquema de dados

- `ITEMS`: dados e valores de cada item.
- `RECIPES`: descrição das receitas.
- `RECIPE_ITEMS`: relação entre receitas e itens, com quantidade necessária.
- `MIGRATIONS`: versão e histórico das migrations aplicadas.

## Observações de configuração

- `compose.yaml` obtém usuário, senha e nome do banco das variáveis `DB_USERNAME`, `DB_PASSWORD` e `DB_DATABASE`.
- O `.env` versionado contém credenciais públicas de teste para facilitar a reprodução local. `uConnection.pas` ainda contém host, porta, banco, usuário e senha fixos que correspondem a esse cenário. Centralize a configuração e use credenciais próprias antes de conectar outros ambientes ou distribuir o aplicativo.
- A aplicação depende de PostgreSQL local em `localhost:5432` e do cliente `libpq.dll` instalado no caminho configurado.
