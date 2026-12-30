/* K81 entiteedi miniprofiili pop-up, 2026-12-23.
   Klikk entiteedi nimel avab miniprofiili. Hiire pealeviimine ainult
   joonib alla (vähem koormav kui hover pop-up, mobiilis töötab klikk). */
(function(){
"use strict";
var script=document.currentScript;
var base=script?script.src.replace(/[^/]*$/,""):"";
var ents=[],byId={},aliasMap={};
var css=".entiteet{border-bottom:2px dotted #7a0d0d;cursor:pointer;color:#7a0d0d;font-weight:600;text-decoration:overline;text-decoration-color:#c9a0a0;text-decoration-thickness:1px}"
+".entiteet:hover{border-bottom:2px solid #7a0d0d;background:#fdf0f0}"
+"#ent-pop{position:fixed;z-index:9999;max-width:380px;width:calc(100vw - 24px);background:#fff;color:#111;border:1px solid #999;border-left:5px solid #a00;box-shadow:0 8px 30px rgba(0,0,0,.35);padding:.8rem 1rem;font-size:.95rem;line-height:1.45;max-height:80vh;overflow:auto}"
+"#ent-pop h3{margin:.1rem 2rem .2rem 0;font-size:1.15rem}"
+"#ent-pop .logo{max-height:44px;max-width:160px;vertical-align:middle;margin:0 .6rem .3rem 0}"
+"#ent-pop .tyyp{color:#555;font-size:.85rem;text-transform:uppercase;letter-spacing:.04em}"
+"#ent-pop .sulge{position:absolute;top:.3rem;right:.5rem;border:0;background:none;font-size:1.3rem;cursor:pointer}"
+"#ent-pop .kopi{cursor:pointer;border:1px solid #a00;background:#fff;color:#a00;border-radius:3px;padding:.05rem .4rem;font-size:.85rem}"
+"#ent-pop .kopi:hover{background:#a00;color:#fff}"
+"#ent-pop ul{margin:.3rem 0;padding-left:0;list-style:none}"
+"#ent-pop li{margin:.25rem 0;word-break:break-all}"
+"#ent-pop details{margin:.3rem 0}#ent-pop summary{cursor:pointer;color:#a00}"
+"@media(max-width:640px){#ent-pop{left:0!important;right:0;bottom:0;top:auto!important;max-width:none;width:auto;max-height:70vh;border-left:0;border-top:5px solid #a00}}";
var st=document.createElement("style");st.textContent=css;document.head.appendChild(st);
var pop=null;
function esc(s){return String(s).replace(/[&<>"']/g,function(c){return{"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]})}
function abs(u){return new URL(u,base||location.href).href}
function failUrl(f){return /\.md$/i.test(f)?abs("loe.php?f=K81/"+f):abs(f)}
function lingid(e){
  var q=encodeURIComponent(e.otsing),L=[];
  L.push(["Entiteedi profiilifail",failUrl(e.fail)]);
  L.push(["Kõik mainimised otsingus: "+e.otsing,abs("otsi.html?q="+q)]);
  L.push(["Mainimised uues otsingus v2",abs("otsi-v2.html?q="+q)]);
  L.push(["Entiteetide indeks",failUrl("protei-entities-INDEX.md")]);
  L.push(["Registrite kaart",failUrl("17-registrite-kaart.md")]);
  L.push(["Baasid ja registrid",abs("baasid-ja-registrid.html")]);
  (e.ametlikud||[]).forEach(function(a){L.push(["Ametlik: "+a.nimi,a.url])});
  return L;
}
function kopiTekst(t,btn){
  function ok(){if(btn){var v=btn.textContent;btn.textContent="kopitud";setTimeout(function(){btn.textContent=v},1400)}}
  if(navigator.clipboard&&navigator.clipboard.writeText){navigator.clipboard.writeText(t).then(ok,function(){fallback()})}else fallback();
  function fallback(){var ta=document.createElement("textarea");ta.value=t;document.body.appendChild(ta);ta.select();try{document.execCommand("copy")}catch(e){}ta.remove();ok()}
}
function sulge(){if(pop){pop.remove();pop=null}}
function ava(e,x,y){
  sulge();
  pop=document.createElement("div");pop.id="ent-pop";pop.setAttribute("role","dialog");
  var L=lingid(e);
  function li(l){return '<li><button class="kopi" data-kopi="'+esc(l[1])+'" title="Kopi link, et käsitsi minna">⧉</button> <a href="'+esc(l[1])+'">'+esc(l[0])+"</a><br><small>"+esc(l[1])+"</small></li>"}
  var esimesed=L.slice(0,5).map(li).join(""),ylejaanud=L.slice(5);
  var expand=ylejaanud.length?'<details><summary>expand: veel '+ylejaanud.length+" linki</summary><ul>"+ylejaanud.map(li).join("")+"</ul></details>":"";
  pop.innerHTML='<button class="sulge" aria-label="Sulge">×</button>'
    +'<div class="tyyp">'+esc(e.tyyp)+'</div><h3>'+(e.logo?'<img class="logo" src="'+esc(e.logo)+'" alt="" onerror="this.remove()">':"")+esc(e.nimi)+"</h3>"
    +"<p>"+esc(e.kirjeldus)+"</p>"
    +'<p><button class="kopi" id="ent-kopi-info">⧉ kopi entiteedi info</button></p>'
    +"<b>Seotud failid ja lingid</b><ul>"+esimesed+"</ul>"+expand;
  document.body.appendChild(pop);
  var w=pop.offsetWidth,h=pop.offsetHeight;
  pop.style.left=Math.max(8,Math.min(x,window.innerWidth-w-8))+"px";
  pop.style.top=Math.max(8,Math.min(y+14,window.innerHeight-h-8))+"px";
  pop.querySelector(".sulge").addEventListener("click",sulge);
  pop.querySelector("#ent-kopi-info").addEventListener("click",function(ev){
    var t=e.nimi+" ("+e.tyyp+")\n"+e.kirjeldus+"\n"+L.map(function(l){return l[0]+": "+l[1]}).join("\n");
    kopiTekst(t,ev.currentTarget);
  });
  pop.querySelectorAll("[data-kopi]").forEach(function(b){
    b.addEventListener("click",function(){kopiTekst(b.getAttribute("data-kopi"),b)});
  });
}
document.addEventListener("keydown",function(ev){if(ev.key==="Escape")sulge()});
document.addEventListener("click",function(ev){
  if(pop&&!pop.contains(ev.target)&&!ev.target.closest(".entiteet"))sulge();
});
var SKIP={A:1,SCRIPT:1,STYLE:1,INPUT:1,TEXTAREA:1,SELECT:1,BUTTON:1,SUMMARY:1,OPTION:1};
function margi(juur){
  if(!ents.length)return;
  var walker=document.createTreeWalker(juur,NodeFilter.SHOW_TEXT,{acceptNode:function(n){
    var p=n.parentElement;
    while(p&&p!==juur){if(SKIP[p.tagName]||p.id==="ent-pop"||p.classList.contains("entiteet"))return NodeFilter.FILTER_REJECT;p=p.parentElement}
    return n.nodeValue.trim()?NodeFilter.FILTER_ACCEPT:NodeFilter.FILTER_REJECT;
  }});
  var nodes=[];while(walker.nextNode())nodes.push(walker.currentNode);
  var aliases=Object.keys(aliasMap).sort(function(a,b){return b.length-a.length});
  var re=new RegExp("(?<![\\p{L}\\p{N}])("+aliases.map(function(a){return a.replace(/[.*+?^${}()|[\]\\]/g,"\\$&")}).join("|")+")(?![\\p{L}\\p{N}])","gu");
  nodes.forEach(function(node){
    var t=node.nodeValue;re.lastIndex=0;if(!re.test(t))return;re.lastIndex=0;
    var frag=document.createDocumentFragment(),last=0,m;
    while((m=re.exec(t))){
      frag.appendChild(document.createTextNode(t.slice(last,m.index)));
      var s=document.createElement("span");s.className="entiteet";
      s.dataset.ent=aliasMap[m[1]];s.title="Entiteedi miniprofiil: "+m[1];
      s.textContent=m[1];frag.appendChild(s);last=m.index+m[1].length;
    }
    frag.appendChild(document.createTextNode(t.slice(last)));
    node.parentNode.replaceChild(frag,node);
  });
}
document.addEventListener("click",function(ev){
  var s=ev.target.closest?ev.target.closest(".entiteet"):null;
  if(s&&byId[s.dataset.ent]){ev.preventDefault();ava(byId[s.dataset.ent],ev.clientX,ev.clientY)}
});
fetch(abs("entiteedid.json")).then(function(r){return r.json()}).then(function(d){
  ents=d.entiteedid;
  ents.forEach(function(e){byId[e.id]=e;e.alias.forEach(function(a){if(!(a in aliasMap))aliasMap[a]=e.id})});
  margi(document.body);
  var timer=null;
  new MutationObserver(function(muts){
    var vaja=muts.some(function(m){return m.addedNodes.length&&!(pop&&pop.contains(m.target))});
    if(!vaja)return;clearTimeout(timer);
    timer=setTimeout(function(){margi(document.body)},350);
  }).observe(document.body,{childList:true,subtree:true});
}).catch(function(){});
})();
