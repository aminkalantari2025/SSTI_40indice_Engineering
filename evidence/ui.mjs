import chromium from '@sparticuz/chromium'
import {chromium as browser} from '../test/node_modules/@playwright/test/index.mjs'
const b=await browser.launch({args:chromium.args,executablePath:await chromium.executablePath(),headless:true})
const p=await b.newPage()
await p.route('**/*',r=>r.request().url().startsWith('http://127.0.0.1:4403/')?r.continue():r.abort())
p.on('pageerror',e=>console.log('pageerror',e.message.slice(0,120)))
p.on('response',r=>{if(r.request().resourceType()==='fetch') console.log('fetch',r.status(),r.url().split('?')[0].slice(0,75))})
for(let path of ['/','/nexus']){
let a=await p.goto('http://127.0.0.1:4403'+path,{waitUntil:'domcontentloaded'})
await p.waitForTimeout(5200)
console.log(path,a.status(),(await p.locator('body').innerText()).slice(0,170),await p.locator('button').count(),await p.locator('.leaflet-container').count())
if(path==='/nexus')console.log((await p.locator('button').allInnerTexts()).slice(0,22))
if(path==='/nexus'){await p.getByRole('button',{name:'پیمایش',exact:true}).click();await p.locator('.nx-survey-scale button').nth(2).click();await p.locator('.nx-survey-actions button').click();await p.waitForTimeout(2500);console.log('survey',await p.locator('.nx-survey-message').allInnerTexts())}}await b.close()
