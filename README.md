# Caverna do Dragão

Plataforma web de preparação para provas e concursos, com organização de matérias, cronômetro, revisão e acompanhamento do progresso.

[Acessar a plataforma](https://caverna-do-dragao.diego08av.workers.dev)

## Funcionalidades

- Objetivo pessoal com concurso, data da prova e contagem regressiva.
- Planejamento semanal por matéria.
- Cronômetro com histórico de sessões concluídas.
- Questões, revisões, simulados e acompanhamento de acertos por assunto.
- Rankings com preferências de privacidade.
- Cadastro e login próprios da plataforma.

Horas planejadas e horas efetivamente estudadas são registradas separadamente. O cronograma semanal é privado.

## Tecnologias

JavaScript, Cloudflare Workers, Cloudflare D1 e SQLite, com migrações SQL versionadas.

## Desenvolvimento

Requer Node.js e as dependências do projeto.

```sh
npm install
node build.mjs
node --test tests.mjs
node integration.mjs
```

## Implantação própria

Autentique o Wrangler, crie um banco D1 e configure o binding `DB` no arquivo `wrangler.jsonc` com o identificador do seu banco.

```sh
node node_modules/wrangler/bin/wrangler.js login
node node_modules/wrangler/bin/wrangler.js d1 create caverna-do-dragao-db
node node_modules/wrangler/bin/wrangler.js d1 migrations apply caverna-do-dragao-db --remote
node node_modules/wrangler/bin/wrangler.js deploy
```

A implantação própria usa um banco separado. Contas, sessões e dados da plataforma publicada não acompanham o código.

## Privacidade

O acesso aos registros é vinculado ao usuário autenticado. Compartilhar horas e visualizar as horas de outras pessoas são preferências individuais. Credenciais e bancos pessoais não devem ser versionados.
