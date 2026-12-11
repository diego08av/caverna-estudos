import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
const base='https://caverna-do-dragao.diego08av.workers.dev';
const tag=crypto.randomUUID().replaceAll('-',''),username='qa_'+tag.slice(0,16),password=crypto.randomUUID()+crypto.randomUUID();let cookie='',id;
async function call(path,data){let r=await fetch(base+'/api/'+path,{method:data?'POST':'GET',headers:{origin:base,'content-type':'application/json',cookie},body:data?JSON.stringify(data):undefined});let body=await r.json();let c=r.headers.get('set-cookie');if(c)cookie=c.split(';')[0];if(!r.ok)throw Error(path+': '+r.status+' '+JSON.stringify(body));return body;}
try{
assert.equal((await fetch(base)).status,200);
await call('register',{username,email:username+'@example.test',name:'Teste temporário de publicação',password});
let state=await call('state');id=state.user.id;assert.equal(state.subjects.length,3);
await call('logout',{});await call('login',{identity:username,password});state=await call('state');assert.equal(state.user.id,id);assert.equal(state.tasks.length,0);
console.log('Publicação verificada: página, cadastro, login, banco e matérias iniciais.');
}finally{
const clause=id?`id='${id}'`:`username='${username}'`;
const sub=`SELECT id FROM users WHERE ${clause}`;
const sql=['tokens','tasks','sessions','results','subjects'].map(t=>`DELETE FROM ${t} WHERE user_id IN (${sub});`).join('')+`DELETE FROM users WHERE ${clause};DELETE FROM auth_limits;`;
execFileSync(process.execPath,['node_modules/wrangler/bin/wrangler.js','d1','execute','caverna-do-dragao-db','--remote','--command',sql],{stdio:'pipe',windowsHide:true});
console.log('Conta temporária removida; banco pronto para os usuários reais.');
}
