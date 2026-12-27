import {Client} from 'pg'
import fs from 'node:fs'
let c=new Client({host:"127.0.0.1",port:54469,user:'postgres',database:'postgres'}); await c.connect()
let root='../repo/netlify/database/migrations/'
try{
if(process.argv[2]==='init')for(let p of fs.readdirSync(root).sort()){
let f=root+p+(p.endsWith('.sql')?'':'/migration.sql');let r=await c.query(fs.readFileSync(f,'utf-8'));console.log(p,[r].flat().map(i=>[i.command,i.rowCount]))
}
let res={}
for(let [name,q] of Object.entries({
tables:"select table_name,column_name,data_type,is_nullable from information_schema.columns where table_schema='public' order by 1,ordinal_position",
indexes:"select tablename,indexdef from pg_indexes where schemaname='public'",
counts:"select relname from pg_class where relnamespace='public'::regnamespace and relkind='r'",
districts:"select count(*),count(distinct geography->>'cityId') groups,count(*) filter(where geography->>'cityId' is null) unassigned,count(*) filter(where not exists(select 1 from cities where cities.id=d.geography->>'cityId')) orphan,count(*) filter(where jsonb_array_length(geography->'outline')>0) polygon,count(*) filter(where geography->'metrics'<>'{}'::jsonb) metrics,count(*) filter(where geography->>'population' is not null) pop from districts d",
cities:"select count(*),count(distinct name) names,count(distinct province) provinces,count(*) filter(where jsonb_array_length(geography->'outline')>0) polygon,count(*) filter(where geography->'metrics'<>'{}'::jsonb) metrics,count(*) filter(where geography->>'population' is not null) pop from cities",
sources:"select geography->>'source' src,count(*) from districts group by 1 order by 2 desc limit 12",
pilot:"select c.id,c.name,c.province,count(d.id) as n,count(*) filter(where d.name like '%عباس%آباد%' or d.name like '%صافی%' or d.name like '%چهارصد%') candidates from cities c left join districts d on c.id=d.geography->>'cityId' where c.name in ('خمین','اهواز','تهران') group by 1",
metrics:"select k,count(*) from districts d,cross join lateral jsonb_object_keys(geography->'metrics') k group by k order by k".replace(',cross',' cross'),
}))res[name]=(await c.query(q)).rows
for(let x of res.counts)x.count=(await c.query('select count(*) from '+x.relname)).rows[0].count
fs.writeFileSync('../db.json',JSON.stringify(res,null,1));delete res.tables;delete res.indexes;console.log(res)
}catch(e){console.log(e.message.slice(0,300));process.exitCode=1}finally{await c.end()}
