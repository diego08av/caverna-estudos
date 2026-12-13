# Caverna do Dragão
### Sua preparação para a prova, organizada em ações diárias.

Defina o objetivo, distribua as matérias na semana e acompanhe o estudo realizado. A Caverna reúne cronômetro, questões, revisões e simulados para dar continuidade à preparação.

**[Entrar na Caverna ↗](https://caverna-do-dragao.diego08av.workers.dev/)**

![Tela de acesso da Caverna do Dragão em preto e vermelho](docs/images/acesso.png)
*Captura real da versão publicada. O painel de estudos é acessado após o login.*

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

**Exemplo ilustrativo:** acertar **15 de 20 questões** significa **75% de acertos**. Compare os assuntos para decidir onde dedicar a próxima sessão. As revisões são agendadas manualmente; não há promessa de notificações externas.

## Privacidade faz parte da rotina

O cronograma semanal é privado. Compartilhar suas horas e visualizar as horas de outras pessoas são escolhas separadas. Os registros são associados à conta autenticada.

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
