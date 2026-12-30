/* K81 lause lõpu noole lisainfo, 2026-12-23.
   Marguse mõte: väike menüü nooleke lause lõppu, millele vajutades
   expand info — kuupäevalised lisakommentaarid, viited, notaarid jms.
   Andmed eraldi baasfailis lisainfo.json: võti on lause või entiteedi
   nimi, väärtus kuupäevalised kommentaarid. Uus info lisatakse sinna
   uue kommentaarina, lehti ei pea muutma. Logo valikuline kirje peal. */
(function(){
"use strict";
var script=document.currentScript;
var base=script?script.src.replace(/[^/]*$/,""):"";
var kirjed={},otsingud=[]; /* {tekst, voti} pikim enne */
var css=".lisainfo-nool{border:0;background:none;color:#a00;cursor:pointer;font-size:.85em;padding:0 .15em;line-height:1;vertical-align:baseline}"
+".lisainfo-nool:hover{color:#7a0d0d;background:#fdf0f0;border-radius:3px}"
+".lisainfo-nool .nool{display:inline-block;transition:transform .25s}"
+".lisainfo-nool[aria-expanded=\"true\"] .nool{transform:rotate(90deg)}"
+".lisainfo-paneel{background:#fffdf7;border:1px solid #999;border-left:5px solid #a00;padding:.7rem 1rem;margin:.5rem 0 .8rem;font-size:.95rem;line-height:1.5;max-height:0;overflow:hidden;opacity:0;transition:max-height .45s ease,opacity .35s ease,padding .3s ease}"
+".lisainfo-paneel.avatud{max-height:1400px;opacity:1;overflow:auto}"
+".lisainfo-paneel h4{margin:.1rem 0 .4rem;font-size:1.05rem}"
+".lisainfo-paneel .logo{max-height:44px;max-width:160px;vertical-align:middle;margin:0 .6rem .3rem 0}"
+".lisainfo-paneel .kommentaar{margin:.45rem 0;padding-left:.6rem;border-left:3px solid #d8b4b4}"
+".lisainfo-paneel .kuupaev{display:inline-block;background:#7a0d0d;color:#fff;border-radius:3px;padding:.02rem .4rem;font-size:.8rem;margin-right:.35rem}"
+".lisainfo-paneel .silt{font-weight:bold}"
+".lisainfo-paneel ul{margin:.25rem 0;padding-left:0;list-style:none}"
+".lisainfo-paneel li{margin:.2rem 0;word-break:break-all}"
+".lisainfo-paneel a{color:#7a0d0d}"
+".lisainfo-paneel .kopi{cursor:pointer;border:1px solid #a00;background:#fff;color:#a00;border-radius:3px;padding:.02rem .35rem;font-size:.82rem}"
+".lisainfo-paneel .kopi:hover{background:#a00;color:#fff}";
var st=document.createElement("style");st.textContent=css;document.head.appendChild(st);
function esc(s){return String(s).replace(/[&<>\"']/g,function(c){return{"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]})}
function abs(u){return new URL(u,base||location.href).href}
function viideUrl(u){if(/^https?:/i.test(u))return u;return /\.md$/i.test(u)?abs("loe.php?f=K81/"+u):abs(u)}
function kopiTekst(t,btn){
  function ok(){if(btn){var v=btn.textContent;btn.textContent="kopitud";setTimeout(function(){btn.textContent=v},1400)}}
  if(navigator.clipboard&&navigator.clipboard.writeText){navigator.clipboard.writeText(t).then(ok,function(){fallback()})}else fallback();
  function fallback(){var ta=document.createElement("textarea");ta.value=t;document.body.appendChild(ta);ta.select();try{document.execCommand("copy")}catch(e){}ta.remove();ok()}
}
function paneelHtml(voti){
  var k=kirjed[voti],pealkiri=k.pealkiri||voti;
  var h="<h4>"+(k.logo?'<img class="logo" src="'+esc(viideUrl(k.logo))+'" alt="" onerror="this.remove()">':"")+esc(pealkiri)+"</h4>";
  (k.kommentaarid||[]).forEach(function(c){
    h+='<div class="kommentaar"><span class="kuupaev">'+esc(c.kuupaev)+'</span>'
      +'<span class="silt">'+esc(c.silt)+":</span> "+esc(c.tekst);
    if(c.viited&&c.viited.length){
      h+="<ul>"+c.viited.map(function(r){
        var u=viideUrl(r.url);
        return '<li><button class="kopi" data-kopi="'+esc(u)+'" title="Kopi link, et käsitsi minna">⧉</button> <a href="'+esc(u)+'">'+esc(r.nimi)+"</a><br><small>"+esc(u)+"</small></li>";
      }).join("")+"</ul>";
    }
    h+="</div>";
  });
  var otsi=abs("otsi.html?q="+encodeURIComponent(voti));
  h+='<p><button class="kopi" data-kopi="'+esc(otsi)+'">⧉</button> <a href="'+esc(otsi)+'">Kõik mainimised otsingus: '+esc(voti)+"</a></p>";
  h+='<p><button class="kopi lisainfo-kopi-kogu">⧉ kopi lisainfo</button></p>';
  return h;
}
function lylita(btn){
  var blokk=btn.closest("p,li,td,th,h1,h2,h3,h4,h5,h6,blockquote,figcaption,dt,dd,summary,div");
  var voti=btn.dataset.voti;
  var paneel=blokk?blokk.nextElementSibling:null;
  if(paneel&&paneel.classList.contains("lisainfo-paneel")&&paneel.dataset.voti===voti){
    var avatud=paneel.classList.toggle("avatud");
    btn.setAttribute("aria-expanded",avatud?"true":"false");
    if(!avatud)setTimeout(function(){if(!paneel.classList.contains("avatud"))paneel.remove()},460);
    return;
  }
  /* sama võtme teine paneel samas blokis kinni */
  document.querySelectorAll('.lisainfo-paneel[data-voti="'+CSS.escape(voti)+'"]').forEach(function(p){p.remove()});
  paneel=document.createElement("div");
  paneel.className="lisainfo-paneel";paneel.dataset.voti=voti;
  paneel.innerHTML=paneelHtml(voti);
  if(blokk&&blokk.parentNode)blokk.parentNode.insertBefore(paneel,blokk.nextSibling);
  else document.body.appendChild(paneel);
  requestAnimationFrame(function(){paneel.classList.add("avatud")});
  btn.setAttribute("aria-expanded","true");
  paneel.querySelectorAll("[data-kopi]").forEach(function(b){
    b.addEventListener("click",function(){kopiTekst(b.getAttribute("data-kopi"),b)});
  });
  var kogu=paneel.querySelector(".lisainfo-kopi-kogu");
  if(kogu)kogu.addEventListener("click",function(ev){
    var k=kirjed[voti];
    var t=(k.pealkiri||voti)+"\n"+(k.kommentaarid||[]).map(function(c){
      return c.kuupaev+" "+c.silt+": "+c.tekst+((c.viited||[]).map(function(r){return "\n  "+r.nimi+": "+viideUrl(r.url)}).join(""));
    }).join("\n");
    kopiTekst(t,ev.currentTarget);
  });
}
/* bloki tekst koos kaardiga tekstisõlmedele, meie nooled ja paneelid välja */
var SKIP={SCRIPT:1,STYLE:1,INPUT:1,TEXTAREA:1,SELECT:1,OPTION:1};
function blokiTekst(blokk){
  var osad=[],tekst="";
  var walker=document.createTreeWalker(blokk,NodeFilter.SHOW_TEXT,{acceptNode:function(n){
    var p=n.parentElement;
    while(p&&p!==blokk){
      if(SKIP[p.tagName]||p.classList.contains("lisainfo-nool")||p.classList.contains("lisainfo-paneel")||p.id==="ent-pop")return NodeFilter.FILTER_REJECT;
      p=p.parentElement;
    }
    return NodeFilter.FILTER_ACCEPT;
  }});
  while(walker.nextNode()){
    var n=walker.currentNode;
    osad.push({node:n,algus:tekst.length,lopp:tekst.length+n.nodeValue.length});
    tekst+=n.nodeValue;
  }
  return {tekst:tekst,osad:osad};
}
function lauseLopp(tekst,alates){
  var i=alates;
  while(i<tekst.length){
    var ch=tekst[i];
    if(ch==="."||ch==="!"||ch==="?"||ch==="…"){
      var j=i+1;
      while(j<tekst.length&&"\"'”’)]".indexOf(tekst[j])>=0)j++;
      if(j>=tekst.length||/\s/.test(tekst[j]))return j;
    }
    i++;
  }
  return tekst.length;
}
function paneNool(blokk,koht,voti){
  var bt=blokiTekst(blokk);
  for(var x=0;x<bt.osad.length;x++){
    var o=bt.osad[x];
    if(koht>=o.algus&&koht<=o.lopp){
      var node=o.node,offset=koht-o.algus;
      var btn=document.createElement("button");
      btn.className="lisainfo-nool";btn.dataset.voti=voti;
      btn.setAttribute("aria-expanded","false");
      btn.title="Lisainfo: "+voti+" — kuupäevalised kommentaarid ja viited";
      btn.innerHTML='<span class="nool">▸</span>';
      btn.addEventListener("click",function(ev){ev.preventDefault();ev.stopPropagation();lylita(btn)});
      if(offset>=node.nodeValue.length){
        node.parentNode.insertBefore(btn,node.nextSibling);
      }else{
        var jarg=node.splitText(offset);
        node.parentNode.insertBefore(btn,jarg);
      }
      return true;
    }
  }
  return false;
}
function margi(){
  if(!otsingud.length)return;
  var blokid=document.querySelectorAll("p,li,td,th,h1,h2,h3,h4,h5,h6,blockquote,figcaption,dt,dd");
  blokid.forEach(function(blokk){
    if(blokk.closest("#ent-pop,.lisainfo-paneel"))return;
    if(blokk.querySelector("p,li,td,blockquote"))return; /* ainult leheblokid */
    var bt=blokiTekst(blokk);
    if(!bt.tekst.trim())return;
    var tehtud={};
    blokk.querySelectorAll(".lisainfo-nool").forEach(function(b){tehtud[b.dataset.voti]=1});
    var leitud=[];
    otsingud.forEach(function(o){
      if(tehtud[o.voti])return;
      var idx=bt.tekst.indexOf(o.tekst);
      if(idx<0)return;
      /* sõnapiir: eelmine ja järgmine märk ei ole täht/number, kui võti algab/lõpeb tähega */
      var enne=idx>0?bt.tekst[idx-1]:"",parast=bt.tekst[idx+o.tekst.length]||"";
      if(/[\p{L}\p{N}]/u.test(enne)&&/^[\p{L}\p{N}]/u.test(o.tekst))return;
      if(/[\p{L}\p{N}]/u.test(parast)&&/[\p{L}\p{N}]$/u.test(o.tekst))return;
      tehtud[o.voti]=1;
      leitud.push({voti:o.voti,koht:lauseLopp(bt.tekst,idx+o.tekst.length)});
    });
    /* tagant ette, et varasemad kohad ei nihkuks */
    leitud.sort(function(a,b){return b.koht-a.koht});
    leitud.forEach(function(l){paneNool(blokk,l.koht,l.voti)});
  });
}
fetch(abs("lisainfo.json")).then(function(r){return r.json()}).then(function(d){
  kirjed=d.kirjed||{};
  Object.keys(kirjed).forEach(function(voti){
    otsingud.push({tekst:voti,voti:voti});
    (kirjed[voti].alias||[]).forEach(function(a){otsingud.push({tekst:a,voti:voti})});
  });
  otsingud.sort(function(a,b){return b.tekst.length-a.tekst.length});
  margi();
  var timer=null;
  new MutationObserver(function(muts){
    var vaja=muts.some(function(m){
      if(!m.addedNodes.length)return false;
      var t=m.target;
      if(t.closest&&t.closest(".lisainfo-paneel,#ent-pop"))return false;
      return Array.prototype.some.call(m.addedNodes,function(n){
        return !(n.classList&&(n.classList.contains("lisainfo-nool")||n.classList.contains("lisainfo-paneel")));
      });
    });
    if(!vaja)return;clearTimeout(timer);
    timer=setTimeout(margi,400);
  }).observe(document.body,{childList:true,subtree:true});
}).catch(function(){});
})();
