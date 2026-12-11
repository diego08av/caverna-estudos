import {test} from 'node:test';import assert from 'node:assert/strict';import {score,elapsed,periodStart,calendarDays,validDay,plannedMinutes,focusSeconds,daysUntilExam} from './src/core.js';
test('correção conta branco como erro e anulada como acerto',()=>{assert.deepEqual(score(['A','B','X'],['A','-','-']),{correct:2,total:3});assert.throws(()=>score(['A'],['Z']));assert.throws(()=>score(['A'],[]))});
test('cronômetro calcula tempo transcorrido mesmo sem ticks',()=>{assert.equal(elapsed({running:true,start:1000,acc:5000},3661000),3665);assert.equal(elapsed({running:false,acc:8000},999999),8)});
test('períodos do ranking seguem segunda-feira e início do mês',()=>{assert.equal(periodStart('2026-11-13','week'),'2026-11-09');assert.equal(periodStart('2026-11-13','month'),'2026-11-01')});

test('calendário alinha segunda-feira e inclui todos os dias do mês',()=>{let days=calendarDays('2026-11');assert.equal(days[0],'2026-10-26');assert.equal(days.at(-1),'2026-12-06');assert.equal(days.length,42);assert.equal(calendarDays('2027-02').length,28);assert.equal(validDay('2026-02-30'),false);assert.equal(validDay('2028-02-29'),true);assert.equal(plannedMinutes([{date:'2026-12-01',minutes:120},{date:'2026-12-02',minutes:60}],'2026-12-01'),120)});

test('salvar foco limita Pomodoro e exclui pausas',()=>{assert.equal(focusSeconds({mode:'pomo',phase:'focus',focus:1500,running:true,start:1000,acc:0},2000000),1500);assert.equal(focusSeconds({mode:'pomo',phase:'break',running:false,acc:300000}),0);assert.equal(focusSeconds({mode:'free',phase:'focus',running:false,acc:45000}),45)});

test('contagem da prova usa dias de calendário, incluindo hoje e datas passadas',()=>{assert.equal(daysUntilExam('2026-11-20','2026-11-13'),7);assert.equal(daysUntilExam('2026-11-13','2026-11-13'),0);assert.equal(daysUntilExam('2026-11-12','2026-11-13'),-1);assert.equal(daysUntilExam('2027-01-01','2026-12-31'),1)});
