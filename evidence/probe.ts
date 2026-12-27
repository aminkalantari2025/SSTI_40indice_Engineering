import {it,expect} from 'vitest'
import {initial} from './lib/initial'
import {calculate,reportFor} from './lib/indicators'
import {capitalScore,surveyScore} from './lib/nexus/scientific'
import {runNexusCycle} from './lib/nexus/agents'
import {computeNexus} from './lib/nexus/bridge'
import {evaluateInterventions} from './lib/nexus/intervention'
import * as schema from '../db/schema'
import {getTableConfig} from 'drizzle-orm/pg-core'
import {writeFileSync} from 'node:fs'
it('observations only',()=>{
 const a={...initial,city:'نمونه',name:'الف'}, rows=reportFor(initial,{}),r=computeNexus(initial,rows)
 const p=(x:number)=>{const v=calculate('P1',[x]);return [x,v,computeNexus(a,rows.map(t=>({...t,value:t.code==='P1'?v:null}))).normalizedValues.P1]}
 const empty=runNexusCycle(a,rows.map(t=>({...t,value:null})))
 const sv=surveyScore({ C1:4,C2:4,C3:1,A1:4,A2:4,A3:4,U1:4,U2:4,U3:4,E1:5,E2:4,E3:4,O1:4,O2:1,O3:4 })
 const evals=evaluateInterventions(r.interventions,{K:45,Q:45,T:45,R:45},{axes:{K:30,Q:30,T:30,R:30},completedAt:'2026-01-01'})
 const o={fiveAnswers:computeNexus(initial,rows,{survey:surveyScore({C1:4,A1:4,U1:4,E1:4,O1:4})}).decisionCard.calibration,P1:[p(10),p(80)],weighted:capitalScore({H1:70},'human',{H1:3}),empty:[empty.state.progress,empty.state.quality,empty.result.lesson!=null,empty.steps.map(s=>s.agent)],vanak:[initial.id,rows.length,rows.filter(v=>v.value!==null).length,r.calibratedIndicators,r.decisionCard.calibration,r.chain,r.bottlenecks.map(b=>[b.capital,b.drop]),r.hypotheses.length,r.interventions.length,r.lesson!=null],after:computeNexus(initial,rows,{survey:sv}).decisionCard.calibration,evals:evals.map(x=>x.verdict),schema:Object.values(schema).map(t=>{let z=getTableConfig(t);return [z.name,z.columns.map(c=>c.name)]})}
 writeFileSync('../observed.json',JSON.stringify(o,null,1));expect(rows).toHaveLength(40)
})
