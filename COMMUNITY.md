# Questões coletivas

Migração aditiva: `drizzle/0004_community_questions.sql`. Banco D1 existente, sem R2 ou serviços novos.

- Catálogo geral com 33 matérias escolares, jurídicas e militares, independente das matérias pessoais. É uma taxonomia ampla, não a afirmação de que cada edital cobra todas as disciplinas. Inclui as matérias mencionadas pelo criador e áreas de concursos das Forças Armadas e carreiras policiais. Referências consultadas: página oficial EsPCEx/Vunesp https://www.vunesp.com.br/EPCE2601 e relação de disciplinas militares na Resolução CNJ 75 https://atos.cnj.jus.br/atos/detalhar/100. A lista pode ser ampliada em `COMMUNITY_SUBJECTS`.
- Somente usuários autenticados acessam o banco coletivo. Todos podem contribuir; somente o autor pode editar ou excluir sua contribuição.
- Novas questões do Caderno de Erros mostram compartilhamento marcado por padrão. É possível desmarcar. A matéria coletiva é explicitamente selecionada, com sugestão pelo nome da matéria pessoal. Questões antigas continuam privadas até uma ação explícita do estudante.
- Compartilha somente matéria geral, assunto, enunciado, alternativas e gabarito. Resposta anterior, motivo, comentários, explicação pessoal e datas de revisão não existem na tabela coletiva e não são copiados.
- Uma cópia coletiva por questão pessoal, mantida por UPSERT. Alterar a questão pessoal com compartilhamento ativo atualiza a cópia; desmarcar retira a contribuição. Excluir a contribuição coletiva preserva a questão pessoal. Excluir a questão pessoal remove a cópia coletiva e suas tentativas. Vínculo composto impede associação da cópia ao caderno de outro proprietário.
- Lista paginada em 30 questões, filtros por matéria, texto e autoria. Gabarito não é enviado ao abrir a questão. É revelado após responder. Alternativas são corrigidas por comparação com o gabarito; questões escritas usam autoavaliação sem IA. Não altera rankings de estudos ou simulados.
- Testes em `community.test.mjs` cobrem participação entre contas, privacidade, respostas certas/erradas, resposta oculta, autoavaliação, permissões de edição/exclusão, publicação sem duplicação, retirada de compartilhamento e cascatas. O teste de publicação `learning-smoke.mjs` também verifica contribuição e correção em duas contas temporárias.

## Escopo suspenso pelo criador

Simulados globais com PDF e notificações foram suspensos a pedido do usuário. R2 não foi ativado e nenhuma assinatura de armazenamento foi criada. Os simulados individuais foram preservados. Para eventual retomada, ficou definido preencher o gabarito questão por questão; não interpretar PDF do gabarito automaticamente.
