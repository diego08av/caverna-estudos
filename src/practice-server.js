async function practiceApi(p,req,b,db,u){
if(req.method!=='POST')return json({error:'Método não permitido.'},405);
if(!['save','delete'].includes(p))return json({error:'Não encontrado.'},404);
if(b.id&&!await db.prepare('SELECT id FROM question_practice WHERE id=? AND user_id=?').bind(b.id,u.id).first())return json({error:'Registro não encontrado.'},404);
if(p==='delete'){if(!b.id)return json({error:'Escolha um registro.'},400);await db.prepare('DELETE FROM question_practice WHERE id=? AND user_id=?').bind(b.id,u.id).run();return json({ok:true})}
const topic=typeof b.topic==='string'?b.topic.trim().replace(/\s+/g,' '):'',total=Number(b.total),correct=Number(b.correct),date=b.date;
if(!topic||topic.length>200||!Number.isInteger(total)||total<1||total>100000||!Number.isInteger(correct)||correct<0||correct>total||b.correct===''||!/^\d{4}-\d{2}-\d{2}$/.test(date||'')||!Number.isFinite(Date.parse(date+'T12:00:00Z'))||new Date(date+'T12:00:00Z').toISOString().slice(0,10)!==date||date>today())return json({error:'Informe assunto, data válida até hoje e quantidades inteiras. Acertos devem ficar entre zero e o total.'},400);
if(typeof b.subject!=='string'||!await db.prepare('SELECT id FROM subjects WHERE id=? AND user_id=?').bind(b.subject,u.id).first())return json({error:'Escolha uma matéria da sua conta.'},400);
const id=b.id||crypto.randomUUID();if(b.id)await db.prepare('UPDATE question_practice SET subject_id=?,topic=?,date=?,total=?,correct=? WHERE id=? AND user_id=?').bind(b.subject,topic,date,total,correct,id,u.id).run();else await db.prepare('INSERT INTO question_practice VALUES(?,?,?,?,?,?,?,?)').bind(id,u.id,b.subject,topic,date,total,correct,Date.now()).run();return json({id,ok:true});
}
