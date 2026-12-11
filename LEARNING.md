# Meu Edital, Caderno de Erros e Revisões

## Arquitetura

Reutiliza sessão HttpOnly existente, matérias e calendário. A migração aditiva `drizzle/0002_learning.sql` cria editais (`syllabi`), tópicos, questões, tentativas e revisões. Não altera nem remove dados existentes.

Todas as consultas da API de aprendizado usam o usuário autenticado no servidor. IDs fornecidos pelo navegador são novamente validados. O banco D1 não é exposto ao cliente; não há chave administrativa no frontend. Chaves estrangeiras compostas com `user_id` também impedem associações entre proprietários diferentes no banco. D1 não oferece RLS com identidade individual por visitante; essa proteção combina acesso exclusivo pelo Worker, consultas delimitadas por usuário e integridade de propriedade dos relacionamentos.

## Comportamento

- Checkbox de tópico deriva do estado `done`. Desmarcar grava `studying`. O progresso usa todos os tópicos concluídos do edital selecionado.
- Listagem paginada de questões contém apenas resumos, sem respostas ou explicações. Filtros são combináveis.
- `learn/redo` retorna somente enunciado, alternativas, matéria e assunto. `learn/reveal` exige uma resposta e só então devolve gabarito e observações. A autoavaliação salva a tentativa sem atualizar o cadastro original, as sessões ou os rankings. Uma nova abertura do modo Refazer limpa a resposta e a revelação.
- Índice único parcial mantém no máximo uma revisão pendente por questão. Reagendar usa UPSERT da mesma pendência. Concluir mantém a linha histórica; uma próxima data após a conclusão cria a próxima pendência.
- Excluir questão remove tentativas e revisões por cascata. Excluir tópico preserva as questões e seu assunto, removendo apenas o vínculo com o tópico. Ambas as exclusões exigem confirmação na interface.
- Datas hoje/futuras/atrasadas usam o mesmo fuso America/Sao_Paulo. Não há notificações externas, IA ou espaçamento automático.

## Validar

```
node build.mjs
node --test tests.mjs learning.test.mjs
node integration.mjs
```

Os testes do aprendizado cobrem o fluxo completo, questões escritas e de alternativas, filtros combinados, revelação após resposta, tentativa e histórico, revisão concluída e reagendada, remoção sem evento órfão, ausência de impacto no ranking e tentativas de acesso/associação entre dois usuários. SQLite executa as mesmas migrações e as restrições de chaves estrangeiras.

`learning-smoke.mjs` verifica a implantação real usando duas contas temporárias aleatórias, removidas no bloco finally com exclusões limitadas aos IDs dessas contas. Não remove dados de outros usuários.

Migração remota: `node node_modules/wrangler/bin/wrangler.js d1 migrations apply caverna-do-dragao-db --remote`. Em seguida: `node node_modules/wrangler/bin/wrangler.js deploy`.

## Validação da publicação

Migração `0002_learning.sql` aplicada com sucesso em 13/11/2026. Publicação: `26169ceb-b074-436b-86f9-ff2bdbc8d4d9`.

Fluxo da interface conferido na prévia: edital, tópico e checkbox/estado sincronizados; questão vinculada; resposta escrita oculta antes da revelação; autoavaliação; próxima revisão; abertura pelo evento do calendário; nova tentativa com resposta novamente oculta; preservação do histórico concluído.

`learning-smoke.mjs` passou no endereço publicado com duas contas temporárias. Verificados cadastro de edital/tópico/questão, resposta oculta, revelação após resposta, tentativa, agendamento/reagendamento, conclusão, exclusão sem eventos órfãos e isolamento entre contas. As contas e dados temporários foram removidos de forma delimitada. Os testes locais também verificam a integridade dos vínculos de proprietários no banco e a ausência de alterações nos rankings. Nenhuma configuração externa adicional é necessária.
