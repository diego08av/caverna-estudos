export function score(key,answers){if(!Array.isArray(key)||!key.length||key.length>300||key.length!==answers.length||key.some(x=>!['A','B','C','D','E','X'].includes(x))||answers.some(x=>!['A','B','C','D','E','-'].includes(x)))throw Error('Confira o gabarito e as respostas.');return {correct:key.reduce((n,x,i)=>n+(x==='X'||x===answers[i]?1:0),0),total:key.length};}
export function elapsed(t,now=Date.now()){return Math.max(0,Math.floor(((t.acc||0)+(t.running?now-t.start:0))/1000));}
export function validDay(day){return typeof day==='string'&&/^\d{4}-\d{2}-\d{2}$/.test(day)&&day>='2000-01-01'&&day<='2100-12-31'&&new Date(day+'T12:00:00Z').toISOString().slice(0,10)===day;}
export function calendarDays(month){const first=new Date(month+'-01T12:00:00Z'),start=new Date(first);start.setUTCDate(1-(first.getUTCDay()+6)%7);const last=new Date(first);last.setUTCMonth(last.getUTCMonth()+1,0);const count=Math.ceil(((first.getUTCDay()+6)%7+last.getUTCDate())/7)*7;return Array.from({length:count},(_,i)=>{const d=new Date(start);d.setUTCDate(d.getUTCDate()+i);return d.toISOString().slice(0,10)});}
export function plannedMinutes(tasks,day){return tasks.filter(t=>t.date===day).reduce((n,t)=>n+t.minutes,0);}
export function periodStart(day,p){let d=new Date(day+'T12:00:00Z');if(p==='week')d.setUTCDate(d.getUTCDate()-(d.getUTCDay()+6)%7);if(p==='month')d.setUTCDate(1);return p==='all'?'0000-01-01':d.toISOString().slice(0,10);}

export function focusSeconds(t,now=Date.now()){if(t.phase==='break')return 0;return t.mode==='pomo'?Math.min(elapsed(t,now),t.focus):elapsed(t,now);}

export function daysUntilExam(examDate,day){return Math.round((Date.parse(examDate+'T12:00:00Z')-Date.parse(day+'T12:00:00Z'))/86400000);}
