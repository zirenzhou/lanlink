<!DOCTYPE html>
<html lang="zh-CN"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>内网直达</title>
<!-- native-begin -->
<link rel="preload" href="/require/modules/menuTree.js" as="script">
<link rel="stylesheet" href="/index_style.css"><link rel="stylesheet" href="/form_style.css">
<link rel="stylesheet" href="/css/element.css"><link rel="stylesheet" href="/res/softcenter.css">
<script src="/js/jquery.js"></script><script src="/state.js"></script><script src="/popup.js"></script>
<script src="/help.js"></script><script src="/validator.js"></script><script src="/general.js"></script>
<script src="/res/softcenter.js"></script>
<style>#ll{--back:url("/images/backprev.png");--back-hover:url("/images/backprevclick.png")}</style>
<style>#ll{--link:#a4dfff;--line:#65767b;--field:#36474e;--paper:#4b595e;--pale:#d5dfe2;--switch:#209dd2;--alert:#ffda94;background:var(--paper);font:13px/1.45 Arial,"PingFang SC","Microsoft YaHei",sans-serif;color:#fff;border-radius:7px;text-align:left;letter-spacing:normal;color-scheme:dark;text-shadow:none}
#ll *,#ll{box-sizing:border-box}
#ll [hidden]{display:none!important}
#ll button,#ll input{background:none;border:0;border-radius:0;float:none;width:auto;height:auto;color:inherit;font:inherit;text-shadow:none;box-shadow:none;letter-spacing:normal;margin:0;padding:0;text-align:left}
#ll button{display:inline-flex;align-items:center;justify-content:center;cursor:pointer;white-space:nowrap}
#ll button:disabled{opacity:.55;cursor:default}
#ll :is(button,a,input):focus-visible{outline:2px solid #b2e4ff;outline-offset:1px}
#ll header,#ll footer,#ll .lldev,#ll .lloption,#ll .llurl{display:flex;align-items:center}
#ll header{height:70px;padding:0 14px 0 17px;gap:10px}
#ll header svg{height:33px;width:33px}
#ll h1{padding:0;margin:0;color:#fff;background:none;font:bold 20px/1.2 Arial,sans-serif;letter-spacing:0;text-shadow:0 1px 1px #24343c}
#ll #llback{width:40px;height:40px;background:var(--back) center/contain no-repeat;margin-left:auto}
#ll #llback:hover{background-image:var(--back-hover,var(--back));filter:brightness(1.12)}
#ll button[role=switch]:disabled i{filter:grayscale(1)}
#ll button[role=switch]{height:34px;min-width:43px;border-radius:6px}
#ll button[role=switch] i{display:block;width:34px;height:19px;padding:2px;background:#2f3e44;border-radius:20px;box-shadow:inset 0 0 0 1px #82959d;transition:background .16s}
#ll button[role=switch] i:before{display:block;content:"";width:15px;height:15px;border-radius:50%;background:#f9fbfc;box-shadow:0 1px 2px #0005;transition:transform .16s}
#ll button[aria-checked=true] i:before{transform:translateX(15px)}
#ll .llgrid{display:grid;grid-template-columns:minmax(0,1.26fr) minmax(0,1fr) 142px 46px 25px;column-gap:15px;padding:0 17px 0 21px;align-items:center}
#ll .llhead{height:36px;color:#dce6eb;font-size:12px;background:#33444c;border-top:1px solid #344147;border-bottom:1px solid var(--line)}
#ll .llhead span:nth-child(4){text-align:center}
#ll .llrow{min-height:59px;border-bottom:1px solid var(--line)}
#ll .llrow:hover{background:#ffffff05}
#ll .llurl{min-width:0;gap:6px;color:var(--link);text-decoration:none;font-size:14px;line-height:24px}
#ll .llurl span,#ll .lldev span,#ll .lloption span{white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0}
#ll input{background:#2d3e45;height:33px;border:1px solid #738990;padding:0 9px;width:100%;min-width:0;border-radius:4px}
#ll input::placeholder{color:#afc1c9}
#ll .lldev{width:100%;justify-content:flex-start;height:35px;gap:7px;font-size:13px;background:var(--field);border:1px solid #73878e;padding:0 10px;border-radius:8px}
#ll .lldev:after{content:"";margin-left:auto;width:6px;height:6px;flex-shrink:0;transform:translateY(-1px) rotate(45deg);border:solid #e2eff5;border-width:0 1.5px 1.5px 0}
#ll .lldev:hover,#ll .lldev[aria-expanded=true]{border-color:#abdef7}
#ll .llpic{display:none;width:21px;height:21px;flex:none;color:#ddeaf0}
#ll .llpic{background:currentColor;mask:var(--pic) center/contain no-repeat;-webkit-mask:var(--pic) center/contain no-repeat}
#ll .llip,#ll .lloption>small{font:13px Arial,sans-serif;font-variant-numeric:tabular-nums}
#ll .lloff .llurl,#ll .lloff .llip{color:#c2ced3}
#ll .lloff .lldev{background:#435157;color:#d7dfe2}
#ll .lloff .llurl{text-decoration:none}
#ll .llremove{font-size:21px;color:#d0dce1;width:25px;height:29px;border-radius:4px}
#ll .llremove:hover{background:#35464e;color:white}
#ll .llempty{margin:0;padding:22px;text-align:center;color:var(--pale);border-bottom:1px solid var(--line)}
#ll footer{padding:10px 18px 10px 20px;min-height:53px;gap:10px}
#ll #lladd{gap:4px;color:var(--link);height:30px;font-size:13px}
#ll #lladd span:first-child{font:bold 19px Arial;line-height:1}
#ll #lladd:hover{color:white}
#ll #llmsg{flex:1;min-width:0;color:#d5e4eb;font-size:12px;overflow-wrap:anywhere;text-align:right}
#ll #llver{color:#c3cfd4;font-size:11px}
#ll #llcancel,#ll #llapply{height:31px;width:72px;border-radius:4px;background:#34434b}
#ll #llapply{border:1px solid var(--switch);color:#fff}
#ll #llapply:hover,#ll #llcancel:hover{filter:brightness(1.12)}
#ll #llmenu{position:fixed;z-index:10010;padding:7px;background:#2e4049;box-shadow:0 5px 14px #10242e60;border:1px solid #82969f;border-radius:12px;width:330px;max-width:96vw}
#ll #llfind{background:#23343c;border-color:#7496a6;border-radius:8px;height:35px;padding:0 11px;outline:none}
#ll #llchoices{overflow:auto;margin-top:5px;overscroll-behavior:contain}
#ll .lloption{width:100%;justify-content:flex-start;padding:0 8px;gap:9px;height:50px;border-radius:7px}
#ll .lloption>small{margin-left:auto;color:var(--pale);font-size:12px}
#ll .lloption[aria-selected=true]{color:#b1e5ff;background:#285b72}
#ll .lloption.llfocus,#ll .lloption:hover{background:#466370;color:#fff}
#ll .llwarn,#ll #llmsg.llwarn{color:var(--alert)}
#ll [aria-invalid=true]{border-color:var(--alert)}
@media(prefers-reduced-motion:reduce){#ll *{transition:none!important}}
#ll a.llurl:hover span{text-decoration:underline;text-underline-offset:3px}
#ll .llpen{border-radius:4px;width:27px;height:29px;flex:none;color:#c0d1d8}
#ll .llpen:hover,#ll .llpen:focus-visible{color:white;background:#283c46}
#ll .llpen svg{width:15px;height:15px}
#ll .llfield:focus{border-color:var(--link)}
#ll :is(.llfield,.lldev)[aria-invalid=true]{border-color:var(--alert)}
#app[skin=ROG] #ll{--link:#ffb5b6;--switch:#c83144;--paper:#332f32;--field:#292529;--line:#615256}
#app[skin=TUF] #ll{--link:#ffd080;--switch:#c8740e;--paper:#373533;--field:#2a2927;--line:#635c54}
#app[skin=TS] #ll{--link:#98e6eb;--switch:#168c97;--paper:#30464c;--field:#27393e;--line:#516a72}
#ll button[aria-checked=true] i,#ll #llapply{background:var(--switch);border-color:var(--switch);box-shadow:inset 0 0 0 1px #ffffff26}
#ll #llapply{background:color-mix(in srgb,var(--switch) 76%,black)}
#ll .llheading{display:flex;align-items:center;gap:3px}
#ll .llheading .llpen{color:#c4dae4}
#ll .llheading .llpen:hover,#ll .llheading .llpen[aria-pressed=true]{color:#fff;background:#536a75}
#ll.llicons .llpic{display:block}
#ll .llidentity,#ll .llnetwork{display:flex;flex-direction:column;gap:3px;min-width:0}
#ll .llmac{color:#c0cfd5;font:11px/1.26 ui-monospace,Menlo,Consolas,monospace;letter-spacing:.05px;white-space:nowrap}
#ll .llip{font-size:13px;line-height:17px}
#ll span.llurl{color:#d3dfe3}
#ll .lloption .llmac{font-size:11px}
#ll .lloption>small{font-size:13px}
#ll #llfind:focus{box-shadow:inset 0 0 0 1px var(--link)}</style></head>
<body id="app" skin="ASUSWRT" onload="init();"><div id="TopBanner"></div><div id="Loading" class="popup_bg"></div>
<form name="form" id="form"><input type="hidden" name="group_id"><input type="hidden" name="modified" value="0"><input type="hidden" name="action_mode"><input type="hidden" name="action_script"><input type="hidden" name="action_wait" value="5"><input type="hidden" name="first_time"><input type="hidden" name="current_page" value="Module_lanlink.asp"><input type="hidden" name="next_page" value="Module_lanlink.asp"><input type="hidden" name="preferred_lang" id="preferred_lang" value="<% nvram_get("preferred_lang"); %>"><input type="hidden" name="firmver" value="<% nvram_get("firmver"); %>"></form>
<table class="content" align="center" cellpadding="0" cellspacing="0" style="table-layout:fixed;width:998px">
<tr><td width="17">&nbsp;</td><td valign="top" width="202"><div id="mainMenu"></div><div id="subMenu"></div></td>
<td valign="top"><div id="tabMenu" class="submenuBlock"></div>
<table border="0" align="left" cellpadding="0" cellspacing="0" style="width:calc(100% - 6px);table-layout:fixed"><tr><td align="left" valign="top">
<input type="hidden" id="llmac" value="<% nvram_get("lan_hwaddr"); %>"><div id="ll">
<header><svg xmlns="http://www.w3.org/2000/svg" width="84" height="84" viewBox="0 0 84 84"><g fill="none" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"><path stroke="#ade4ff" d="M32 33l15-15a14 14 0 0 1 20 20L52 53"/><path stroke="#f5fbff" d="M52 51L37 66a14 14 0 0 1-20-20l15-15"/><path stroke="#62c6f5" d="M31 53l22-22"/></g></svg><h1>内网直达</h1><button type="button" id="llback" aria-label="返回软件中心" title="返回软件中心"></button></header>
<div id="llbody">
<div class="llgrid llhead"><div class="llheading"><span>访问地址</span><button class="llpen" type="button" id="lledit" aria-pressed="false" hidden></button></div><span>目标设备</span><span>IP / MAC</span><span>启用</span><span></span></div>
<div id="llrows"></div>
<footer><button type="button" id="lladd" disabled><span>＋</span> <span>添加域名</span></button>
<span id="llmsg" role="status"></span><small id="llver">v1.2.1</small>
<button type="button" hidden id="llcancel">撤销</button><button type="button" hidden id="llapply">应用</button></footer>
</div>
<div id="llmenu" hidden><input id="llfind" placeholder="搜索设备名、IP 或 MAC" autocomplete="off" aria-label="搜索设备" role="combobox" aria-expanded="true" aria-controls="llchoices" spellcheck="false"><div id="llchoices" role="listbox" aria-label="局域网设备"></div></div>
</div>
</td></tr></table></td><td width="10" align="center" valign="top"></td></tr></table><div id="footer"></div>
<script>
const firmwareLang=(document.querySelector('#form [name=preferred_lang]')?.value||'').toUpperCase();
const english=!/^(CN|TW|ZH)/.test(firmwareLang)&&!/^zh/i.test(navigator.language);
const llTitle=english?'LAN Link':'内网直达';
document.title=llTitle;
document.documentElement.lang=english?'en':'zh-CN';
document.querySelector('#ll h1').textContent=llTitle;
if(english){
document.querySelectorAll('#ll .llhead span').forEach((s,i)=>s.textContent=['Address','Device','IP / MAC','Enabled',''][i]);
document.querySelector('#lladd span:last-child').textContent='Add domain';
document.getElementById('llcancel').textContent='Undo';
document.getElementById('llapply').textContent='Apply';
const back=document.getElementById('llback'),find=document.getElementById('llfind');
back.setAttribute('aria-label',back.title='Back to Software Center');
find.setAttribute('aria-label','Search devices');find.placeholder='Search by name, IP or MAC';
document.getElementById('llchoices').setAttribute('aria-label','LAN devices');
}
function tr(zh,en){return english?en:zh}
function menu_hook(title,tab){
if(typeof tabtitle!=='undefined'&&typeof tablink!=='undefined'){
tabtitle[tabtitle.length-1]=['',llTitle];
tablink[tablink.length-1]=['','Module_lanlink.asp'];
}
}
function init(){
const skin='<% nvram_get("sc_skin"); %>'.trim().toUpperCase();
document.getElementById('app').setAttribute('skin',skin==='TX'?'TS':['TS','ROG','TUF'].includes(skin)?skin:'ASUSWRT');
}
show_menu(menu_hook);
const demo=false;
(()=>{
'use strict';
const $=name=>document.getElementById('ll'+name);
function el(name,cls,text){
const n=document.createElement(name);if(cls)n.className=cls;if(text!==undefined)n.textContent=text;return n;
}
const icons={
pen:'M4 16L16.8 3.2a1.6 1.6 0 0 1 2.3 0l1.7 1.7a1.6 1.6 0 0 1 0 2.3L8 20l-5 1zM14.6 5.4l4 4',
done:'M4 12l5 5L20 6'
};
function icon(key){
const n=document.createElementNS('http://www.w3.org/2000/svg','svg');
n.setAttribute('viewBox','0 0 24 24');n.setAttribute('aria-hidden','true');
n.innerHTML='<path fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" d="'+icons[key]+'"/>';return n;
}
function message(s,cls=''){$('msg').textContent=s;$('msg').className=cls}
const errors={lan:tr('仅支持主网掩码 255.255.255.0','Main LAN must use 255.255.255.0'),refresh:tr('版本已更新，请刷新页面','New version installed. Refresh the page.'),busy:tr('正在同步，请稍后重试','Sync in progress. Try again shortly.'),invalid:tr('请检查域名、地址和端口，最多 48 条','Check address and port. Up to 48 domains.'),stale:tr('其他窗口已修改记录，请刷新页面','Mappings changed elsewhere. Refresh the page.'),cron:tr('定时更新未启动，请检查计划任务','Unable to schedule updates. Check cron.'),include:tr('固件没有加载 dnsmasq.d','Firmware has not enabled dnsmasq.d.'),missing:tr('尚未找到设备，请先连接主网','Device unavailable. Connect it to the main LAN.'),syntax:tr('DNS 配置检查未通过，未应用','DNS check failed. No changes applied.'),rollback:tr('DNS 未通过验证，已撤回本次配置','DNS verification failed. Changes rolled back.'),recover:tr('DNS 恢复失败，请检查路由器','DNS recovery failed. Check your router.'),dns:tr('本地 DNS 未就绪','Local DNS is not ready.'),path:tr('请检查插件安装路径','Check the installation path.'),occupied:tr('已有其他同名配置','Another configuration uses the same name.')};
async function call(s){
if(demo)return sample(s);
const ctrl=new AbortController(),timer=setTimeout(()=>ctrl.abort(),35000);
try{
const r=await fetch('/_api/',{method:'POST',credentials:'same-origin',signal:ctrl.signal,headers:{'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8','X-Requested-With':'XMLHttpRequest','Accept':'application/json'},body:JSON.stringify({id:Math.floor(Math.random()*90000000)+100000,method:'lanlink_config.sh',params:['rpc',btoa(s)],fields:''})});
const out=(await r.json()).result;
if(typeof out!=='string'||!out.startsWith('OK'))throw Error(errors[String(out).slice(3)]||tr('未收到确认，请刷新核对','No response. Refresh to check.'));
return atob(out.slice(2));
}finally{clearTimeout(timer)}
}
let version='',lan='',rows=[],bindings={},published={},people={},editing=false,installed=false,busy=false,saved='',last='',picker=null;
function parse(s){
const [head,clients,hosts]=s.trimEnd().split(/^#$/m).map(x=>x.trim());
const [line,...list]=head.split('\n'),[ip,rev,on,master]=line.split('|');
if(!ip||!rev||clients===undefined||!['0','1'].includes(master))throw Error(tr('请刷新页面','Please refresh the page.'));
lan=ip;version=rev;installed=on==='1';
bindings=Object.fromEntries(clients.split('\n').filter(Boolean).map(l=>l.split('|')));
bindings.ROUTER=lan;
published=Object.fromEntries((hosts||'').split('\n').filter(Boolean).map(l=>l.split(' ').reverse()));
rows=list.map(l=>{
const [h,scheme,p,k,on,addr]=l.split('|');
const url=scheme+'://'+h+(p===(scheme==='https'?'443':'80')?'':':'+p);
return {url,k,on:master==='1'&&on==='1',addr,original:url,key:k};
});
editing=false;saved=s;last=state();
}
function state(){return JSON.stringify(rows.map(r=>[r.url,r.k,r.on]))}
const macRE=/^(?:[0-9A-F]{2}:){5}[0-9A-F]{2}$/;
const lanMAC=demo?'02:10:20:30:40:01':($('mac')?.value||'').toUpperCase();
function macOf(k){
const v=k==='ROUTER'?lanMAC:k;
return macRE.test(v)?v:'';
}
function info(k){
if(k==='ROUTER')return {name:tr('本路由器','This router'),type:2};
const d=people[k];
const name=d?.nickName||d?.name||d?.hostName||(k?tr('未命名设备','Unnamed device'):tr('选择设备','Select device'));
return {name,type:Number(d?.type)||Number(d?.defaultType)||0};
}
function label(n,k){
const d=info(k),mac=macOf(k);
if(k&&!demo){
const i=el('i','llpic');i.setAttribute('aria-hidden','true');
i.style.setProperty('--pic','var(--lltype'+d.type+',var(--lltype0))');n.append(i);
}
const group=el('span','llidentity');group.append(el('span','',d.name));
if(n.classList.contains('lloption')&&mac)group.append(el('small','llmac',mac));
n.append(group);n.title=mac?d.name+' · '+mac:d.name;
}
function btn(text,cls,fn){
const n=el('button',cls,text);n.type='button';n.onclick=fn;return n;
}
function switchOn(n,on){n.setAttribute('aria-checked',String(on))}
function address(url){
const m=url.trim().toLowerCase().match(/^(?:(https?):\/\/)?([a-z0-9.-]+)(?::([0-9]+))?\/?$/);
if(!m)throw Error(tr('请输入域名或网址，不含路径或参数','Enter a domain or URL without a path or query.'));
const h=m[2].replace(/\.$/,''),s=m[1]||'https',p=m[3]||(s==='https'?'443':'80');
if(!h.includes('.')||h.length>253||!/[a-z]/.test(h.split('.').pop())||h.split('.').some(x=>!/^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$/.test(x)))throw Error(tr('请输入完整域名','Enter a full domain name.'));
if(!/^[1-9]\d{0,4}$/.test(p)||+p>65535)throw Error(tr('端口应为 1 至 65535','Enter a port from 1 to 65535.'));
return [h,s,p];
}
function changes(){
const dirty=changesPending();
$('apply').hidden=$('cancel').hidden=!dirty;
$('ver').hidden=dirty;$('add').disabled=rows.length>=48;
let note=demo?tr('离线预览','Offline preview'):'';
if(dirty){
const original=JSON.parse(last);
note=tr('更改尚未应用','Unsaved changes');
if(!installed&&rows.some(r=>r.on))note=tr('首次启用会短暂重启 DNS 服务','First activation will briefly restart DNS.');
else if(original.length>rows.length)note=tr('应用后删除，撤销可恢复','Apply to remove. Undo to restore.');
else if(rows.some(r=>!r.on&&original.some(([url,,on])=>url===r.original&&on)))note=tr('停用后可能使用上游解析','Upstream DNS may answer for disabled entries.');
else if(rows.some(r=>!r.original||r.url!==r.original))note=tr('可直接粘贴含端口的网址','Paste a URL with an optional port.');
if(original.some(([url,k,on])=>k==='ROUTER'&&on&&!rows.some(r=>r.k===k&&r.on&&r.url===url)))note=tr('管理域名可能失效，请保留路由器地址 ','Keep the router IP handy in case the address stops working: ')+lan;
}
message(note,dirty?'llwarn':'');
}
function redraw(focus){
closePicker();
const body=$('rows');body.replaceChildren();
if(!rows.length)editing=false;
const pen=$('edit');
pen.hidden=!rows.length;
pen.setAttribute('aria-pressed',String(editing));
pen.title=editing?tr('完成地址编辑','Finish editing'):tr('编辑访问地址','Edit addresses');
pen.setAttribute('aria-label',pen.title);
pen.replaceChildren(icon(editing?'done':'pen'));
if(!rows.length)body.append(el('div','llempty',tr('暂无域名映射','No domains yet')));
rows.forEach((r,i)=>{
const active=r.on,addr=r.k===r.key?r.addr:bindings[r.k],old=r.url===r.original&&r.k===r.key;
const name=r.url.replace(/^https?:\/\//i,'')||tr('新域名','New domain');
const one=el('div','llgrid llrow'+(active?'':' lloff'));
if(editing||!r.original){
const input=el('input','llfield');input.value=r.url;input.autocomplete='off';input.spellcheck=false;input.maxLength=268;
input.placeholder='https://nas.lan:5001';input.setAttribute('aria-label',tr('访问地址 ','Address ')+(i+1));
input.oninput=()=>{r.url=input.value;input.removeAttribute('aria-invalid');changes()};
input.onkeydown=e=>{
if(e.key==='Escape'&&r.original){e.preventDefault();r.url=r.before??r.original;editing=false;redraw();$('edit').focus();return}
if(e.key!=='Enter')return;
e.preventDefault();
try{address(r.url)}catch(err){input.setAttribute('aria-invalid','true');message(err.message,'llwarn');return}
if(!r.k){device.click();return}
if(editing)finish();else $('apply').focus();
};
one.append(input);
}else{
const h=name.split(':')[0],linkOK=active&&old&&addr&&addr!=='!'&&published[h]===addr;
const link=el(linkOK?'a':'span','llurl');link.append(el('span','',name));
if(linkOK){link.href=r.url+'/';link.target='_blank';link.rel='noopener noreferrer';link.title=r.url}
one.append(link);
}
const device=btn(undefined,'lldev',()=>pick(device,r));label(device,r.k);
device.setAttribute('aria-label',tr('目标设备 ','Device ')+info(r.k).name);
device.setAttribute('aria-expanded','false');device.setAttribute('aria-haspopup','listbox');
const ip=el('span','llip',!r.k?'—':addr==='!'?tr('地址冲突','IP conflict'):addr||tr('等待设备','Waiting for IP'));
if(active&&r.k&&(!addr||addr==='!'))ip.classList.add('llwarn');
if(active&&old&&r.k&&addr&&addr!=='!'&&published[name.split(':')[0]]!==addr){
ip.textContent=installed?tr('等待同步','Sync pending'):tr('待应用','Not applied');
}
const network=el('div','llnetwork');network.append(ip);
const mac=macOf(r.k);if(mac)network.append(el('small','llmac',mac));
const toggle=btn(undefined,'lltoggle',()=>{r.on=!r.on;redraw([i,'.lltoggle'])});
toggle.setAttribute('role','switch');toggle.setAttribute('aria-label',tr('启用 ','Enable ')+name);toggle.append(el('i'));switchOn(toggle,r.on);
const del=btn('×','llremove',()=>{rows.splice(i,1);redraw()});
del.setAttribute('aria-label',tr('删除 ','Remove ')+name);del.title=tr('删除 ','Remove ')+name;
one.append(device,network,toggle,del);body.append(one);
});
changes();
if(focus)body.children[focus[0]]?.querySelector(focus[1])?.focus({preventScroll:true});
}
function changesPending(){return state()!==last}
function closePicker(refocus=false){
if(!picker)return;
const n=picker.button;picker=null;$('menu').hidden=true;n.setAttribute('aria-expanded','false');
if(refocus)n.focus({preventScroll:true});
}
function place(){
if(!picker)return;
const b=picker.button.getBoundingClientRect(),m=$('menu');
if(b.bottom<0||b.top>innerHeight){closePicker();return}
const below=innerHeight-b.bottom-12,above=b.top-12,up=below<220&&above>below;
$('choices').style.maxHeight=Math.max(50,Math.min(270,(up?above:below)-56))+'px';
m.style.left=Math.max(6,Math.min(b.left,innerWidth-m.offsetWidth-6))+'px';
m.style.top=(up?Math.max(4,b.top-m.offsetHeight-4):b.bottom+4)+'px';
}
function pick(button,r){
if(picker?.button===button){closePicker(true);return}
closePicker();picker={button,r,index:-1};
button.setAttribute('aria-expanded','true');$('menu').hidden=false;
$('find').value='';options();$('find').focus({preventScroll:true});
}
function options(){
const q=$('find').value.trim().toLowerCase(),box=$('choices');box.replaceChildren();
const devs=Object.keys(bindings).filter(k=>k!=='ROUTER').sort((a,b)=>bindings[a].localeCompare(bindings[b],'en',{numeric:true}));
picker.index=-1;$('find').removeAttribute('aria-activedescendant');
for(const k of ['ROUTER',...devs]){
if(![k,macOf(k),info(k).name,bindings[k]].join(' ').toLowerCase().includes(q))continue;
const n=btn(undefined,'lloption',()=>{if(!picker)return;const r=picker.r;r.k=k;redraw([rows.indexOf(r),'.lldev'])});
n.id='lloption'+box.childElementCount;n.tabIndex=-1;n.setAttribute('role','option');
n.setAttribute('aria-selected',String(picker.r.k===k));label(n,k);n.append(el('small','',bindings[k]));box.append(n);
}
if(!box.childElementCount)box.append(el('div','llempty',tr('没有匹配的设备','No matching device')));
place();box.scrollTop=0;
const selected=box.querySelector('[aria-selected=true]');if(selected)box.scrollTop=Math.max(0,selected.offsetTop-box.offsetTop-60);
}
$('find').oninput=options;
$('find').onkeydown=e=>{
const items=$('choices').querySelectorAll('button');
if(e.key==='Escape'||e.key==='Tab'){closePicker(true);return}
if(!items.length)return;
if(e.key==='Enter'){e.preventDefault();items[picker.index>=0?picker.index:0].click();return}
if(!['ArrowUp','ArrowDown'].includes(e.key))return;
e.preventDefault();items[picker.index]?.classList.remove('llfocus');
picker.index=(picker.index+(e.key==='ArrowDown'?1:picker.index===-1?0:-1)+items.length)%items.length;
const n=items[picker.index];n.classList.add('llfocus');n.scrollIntoView({block:'nearest'});$('find').setAttribute('aria-activedescendant',n.id);
};
document.addEventListener('pointerdown',e=>{if(picker&&!$('menu').contains(e.target)&&!picker.button.contains(e.target))closePicker()});
window.addEventListener('scroll',place,{passive:true});window.addEventListener('resize',place);
function encode(){
const seen=new Set(),out=[];
let n;
try{
rows.forEach((r,i)=>{
const line=$('rows').children[i];n=line.querySelector('input')||line.querySelector('.llurl');
const [h,s,p]=address(r.url);
if(seen.has(h))throw Error(tr('域名重复，请修改','Duplicate domain. Choose a different name.'));
seen.add(h);n=line.querySelector('.lldev');
if(r.k!=='ROUTER'&&!/^([A-F0-9]{2}:){5}[A-F0-9]{2}$/.test(r.k))throw Error(tr('请选择目标设备','Choose a device.'));
out.push([h,s,p,r.k,Number(r.on)].join('|'));
});
}catch(e){
if(n?.classList.contains('llurl')){
const i=Array.from($('rows').children).indexOf(n.parentNode);
editing=true;redraw();n=$('rows').children[i].querySelector('.llfield');
}
if(n){n.setAttribute('aria-invalid','true');n.focus()}throw e
}
return 'save2|'+version+'\n'+out.map(l=>l+'\n').join('');
}
function finish(){
const seen=new Set();
for(const [i,r] of rows.entries()){
if(!r.original)continue;
try{
const [h]=address(r.url);
if(seen.has(h))throw Error(tr('域名重复，请修改','Duplicate domain. Choose a different name.'));
seen.add(h);r.url=r.url.trim();
}catch(err){
const n=$('rows').children[i].querySelector('input');
n.setAttribute('aria-invalid','true');n.focus();message(err.message,'llwarn');return;
}
}
editing=false;redraw();$('edit').focus();
}
$('edit').onclick=()=>{
if(editing){finish();return}
rows.forEach(r=>r.before=r.url);editing=true;redraw();
const first=$('rows').querySelector('input');
if(first){first.focus({preventScroll:true});first.select()}
};
async function save(){
if(busy||!changesPending())return;
try{
const s=encode();closePicker();busy=true;document.getElementById('ll').inert=true;message(tr('正在应用…','Applying…'));
parse(await call(s));redraw();if(!demo)message(tr('更改已应用','Changes applied'));
}catch(e){message(e.message,'llwarn')}
finally{busy=false;document.getElementById('ll').inert=false}
}
async function load(){
try{
const [s,c]=await Promise.all([call('list2'),demo?examples:fetch('/appGet.cgi?hook=get_clientlist()',{cache:'no-store'}).then(r=>r.json()).then(x=>x.get_clientlist).catch(()=>({}))]);
parse(s);people={};
for(const [m,d] of Object.entries(c||{})){const k=String(d?.mac||m).toUpperCase();if(d&&macRE.test(k))people[k]=d}
redraw();
}catch(e){message(tr('读取失败 · ','Unable to load · ')+e.message,'llwarn')}
}
$('add').onclick=()=>{rows.push({k:'',url:'',on:true});redraw([rows.length-1,'.llfield']);$('rows').lastChild.scrollIntoView({block:'nearest'})};
$('cancel').onclick=()=>{parse(saved);redraw()};
$('apply').onclick=save;
if(!demo){
$('back').onclick=()=>{if(typeof reload_Soft_Center==='function')reload_Soft_Center();else location.href='/Module_Softcenter.asp'};
fetch('/device-map/device-map.css').then(r=>r.text()).then(css=>{
for(const [,selectors,uri] of css.matchAll(/([^{}]+)\{\s*--svg:\s*url\(["']?(data:image\/(?:png|svg\+xml);base64,[\w+/=]+)["']?\)/g))
for(const [,id] of selectors.matchAll(/i\.type(\d+)/g))document.getElementById('ll').style.setProperty('--lltype'+id,'url("'+uri+'")');
if(document.getElementById('ll').style.getPropertyValue('--lltype0'))document.getElementById('ll').classList.add('llicons');
}).catch(()=>{});
}else $('back').hidden=true;
load();
})();
</script></body></html>