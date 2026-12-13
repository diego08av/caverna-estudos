# Caverna do Dragão
### Sua preparação para a prova, organizada em ações diárias.

Defina o objetivo, distribua as matérias na semana e acompanhe o estudo realizado. A Caverna reúne cronômetro, questões, revisões e simulados para dar continuidade à preparação.

**[Entrar na Caverna ↗](https://caverna-do-dragao.diego08av.workers.dev/)**

![Tela de acesso da Caverna do Dragão em preto e vermelho](docs/images/acesso.png)
*Captura real da versão publicada. O painel de estudos é acessado após o login.*

<details>
<summary>Navegar pelo README</summary>

- [Do objetivo à próxima revisão](#do-objetivo-à-próxima-revisão)
- [Enxergue onde precisa melhorar](#enxergue-onde-precisa-melhorar)
- [Privacidade faz parte da rotina](#privacidade-faz-parte-da-rotina)
- [O caminho da preparação](#o-caminho-da-preparação)
- [Conheça cada parte da Caverna](#conheça-cada-parte-da-caverna)
- [Um exemplo completo: de um erro à revisão](#um-exemplo-completo-de-um-erro-à-revisão)
- [Compartilhamento e comunidade](#compartilhamento-e-comunidade)
- [Experimentar localmente](#experimentar-localmente)
- [Como a aplicação se organiza](#como-a-aplicação-se-organiza)
- [Perguntas frequentes](#perguntas-frequentes)
- [Executar as verificações](#executar-as-verificações)

</details>

## Do objetivo à próxima revisão

Um exemplo de rotina para uma prova com **Português, Matemática e Física**:

1. Cadastre o concurso ou objetivo e a data da prova.
2. Organize as matérias e distribua os blocos no planejamento semanal.
3. Inicie o cronômetro para estudar um assunto e conclua a sessão.
4. Resolva questões, tentando responder antes de consultar a resposta.
5. Registre os erros e agende uma revisão para voltar ao assunto.
6. Use simulados e os resultados por assunto para escolher o próximo foco.

**Planejado e realizado aparecem separados:** reservar duas horas na agenda não registra duas horas de estudo.

## Enxergue onde precisa melhorar

| Recurso | Como entra na rotina |
| --- | --- |
| Objetivo e contagem regressiva | Manter a prova em vista |
| Planejamento semanal | Distribuir o esforço entre matérias |
| Cronômetro e histórico | Acompanhar as sessões concluídas |
| Questões e caderno de erros | Identificar dificuldades e tentar novamente |
| Revisões agendadas | Retomar assuntos em datas escolhidas |
| Simulados e acertos por assunto | Avaliar o desempenho e ajustar o planejamento |
| Rankings opcionais | Compartilhar participação conforme suas preferências |

**Exemplo ilustrativo:** acertar **15 de 20 questões** significa **75% de acertos**. Compare os assuntos para decidir onde dedicar a próxima sessão. As revisões são agendadas manualmente; não há notificações externas.

## Privacidade faz parte da rotina

O cronograma semanal é privado. Compartilhar suas horas e visualizar as horas de outras pessoas são escolhas separadas. Os registros são associados à conta autenticada.

## O caminho da preparação

```mermaid
flowchart LR
    A["Objetivo e data"] --> B["Matérias e edital"]
    B --> C["Planejamento"]
    C --> D["Estudo registrado"]
    D --> E["Questões e simulados"]
    E --> F["Erros e revisões"]
    F --> C
```

## Conheça cada parte da Caverna

### Objetivo e Meu Edital

O objetivo mantém o concurso e a data da prova em vista. No edital, os assuntos são organizados em tópicos. Marcar um tópico como concluído altera o acompanhamento do edital selecionado; desmarcá-lo permite retomar o estudo.

**Exemplo:** para Matemática, comece com porcentagem, razão e proporção. Concluir porcentagem não significa encerrar a matéria inteira: os demais tópicos continuam compondo o progresso.

### Planejamento, foco e registros

Distribua os blocos da semana conforme sua disponibilidade. Durante o estudo, use o cronômetro e conclua a sessão para construir o histórico.

Se você reservou **60 minutos** e estudou **40**, são informações diferentes: a primeira descreve o plano; a segunda descreve a execução. A comparação ajuda a ajustar os próximos blocos sem tratar intenção como resultado.

### Questões e caderno de erros

Cadastre a questão com matéria e assunto, incluindo resposta e observações para consulta posterior. No modo de refazer, tente responder antes de revelar o gabarito. A revelação exige uma resposta; reabrir o modo de refazer inicia uma nova tentativa com o conteúdo novamente oculto.

A tentativa registra seu desempenho sem reescrever o cadastro original da questão. Assim, a mesma questão pode apoiar um histórico de retomadas.

### Revisões

Escolha manualmente uma data para voltar à questão. Reagendar uma revisão pendente atualiza essa pendência. Concluir a revisão mantém o histórico, permitindo agendar outra retomada depois.

O calendário permite localizar a revisão. O fluxo não envia notificações externas nem escolhe automaticamente um intervalo de repetição.

### Simulados e resultados por assunto

Um resultado geral ajuda a acompanhar a preparação; o recorte por assunto ajuda a decidir o que estudar em seguida. Se Matemática está abaixo das demais matérias, examine quais assuntos concentram os erros antes de simplesmente aumentar todas as horas da semana.

## Um exemplo completo: de um erro à revisão

| Etapa | Exemplo ilustrativo |
| --- | --- |
| Objetivo | Prova de um concurso em uma data futura |
| Tópico do edital | Matemática → Porcentagem |
| Bloco planejado | Resolver questões de aumentos sucessivos |
| Questão | Um valor sobe 10% e depois cai 10%. Ele volta ao valor inicial? |
| Primeira tentativa | Registrar sua resposta antes de revelar a resolução |
| Observação | As duas porcentagens incidem sobre bases diferentes |
| Revisão | Escolher uma data para refazer a questão |
| Nova tentativa | Responder novamente e comparar com a tentativa anterior |

Para um valor inicial de **100**, o cálculo é **100 × 1,10 × 0,90 = 99**. Esse exemplo mostra o tipo de raciocínio que pode ser registrado; não representa um banco de questões incluído automaticamente.

## Compartilhamento e comunidade

As preferências de compartilhar suas horas e visualizar as horas de outras pessoas são independentes. Participar de uma comparação pública não torna seu planejamento semanal público.

O acesso aos dados passa pelo servidor e pela identificação do usuário. A interface não acessa diretamente o banco D1.

## Experimentar localmente

O projeto inclui uma prévia local baseada em SQLite em memória. Use **Node.js com suporte ao módulo nativo `node:sqlite`**, utilizado pelo adaptador da prévia.

```sh
git clone https://github.com/diego08av/caverna-estudos.git
cd caverna-estudos
npm install
npm run build
node preview.mjs
```

Abra **http://127.0.0.1:4321**. A prévia cria um banco em memória a partir das migrações. **Os dados da prévia desaparecem quando o processo é encerrado.** Ela não se conecta às contas da plataforma publicada.

Essa opção permite explorar o projeto no computador antes de configurar uma implantação Cloudflare com persistência.

## Como a aplicação se organiza

```text
Navegador
   └─ Interface JavaScript
       └─ Worker / rotas da aplicação
           ├─ Autenticação e sessões
           ├─ Planejamento e registros
           ├─ Questões e revisões
           └─ Banco D1 em produção

Prévia local → adaptador SQLite em memória
```

| Caminho | Responsabilidade |
| --- | --- |
| `src/index.html` e `src/style.css` | Estrutura e aparência |
| `src/app.js` e módulos de interface | Interações no navegador |
| `src/server.js` e módulos `*-server.js` | Regras e acesso aos dados |
| `drizzle/` | Migrações SQL |
| `preview.mjs` | Ambiente local temporário |
| `wrangler.jsonc` | Configuração da implantação |

## Perguntas frequentes

**Posso entrar na prévia com minha conta do site?**  
São ambientes separados. A prévia usa seu próprio banco temporário.

**Por que minha revisão foi movida em vez de duplicada?**  
Uma questão mantém no máximo uma revisão pendente. Uma revisão concluída permanece no histórico.

**Refazer uma questão aumenta minhas horas no ranking?**  
A tentativa não altera automaticamente sessões de estudo nem rankings.

**A página reclama de `node:sqlite`?**  
Confira a versão do Node.js. A prévia depende desse módulo nativo; versões antigas não o oferecem.

**Onde encontrar detalhes dos módulos?**  
Consulte [aprendizado e revisões](LEARNING.md) e [comunidade](COMMUNITY.md).

## Executar as verificações

Requer **Node.js**:

```sh
npm install
npm run build
npm test
```

Esses comandos preparam o projeto e executam as verificações; para usar uma instância própria com contas, configure também o Worker e seu banco D1.

<details>
<summary>Publicar uma instância própria</summary>

Autentique o Wrangler, crie um banco D1 e configure o binding `DB` em `wrangler.jsonc` com o identificador do seu banco:

```sh
node node_modules/wrangler/bin/wrangler.js login
node node_modules/wrangler/bin/wrangler.js d1 create caverna-do-dragao-db
node node_modules/wrangler/bin/wrangler.js d1 migrations apply caverna-do-dragao-db --remote
node node_modules/wrangler/bin/wrangler.js deploy
```

Sua instância utiliza um banco separado. As contas e os registros da plataforma publicada não acompanham o código. A versão online pode evoluir em relação a esta cópia.

</details>

**JavaScript · Cloudflare Workers · Cloudflare D1 · SQLite · Migrações SQL**

Desenvolvido por **Diego**.
