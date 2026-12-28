#!/usr/bin/env python3
"""Sona "ai" atlase avaliku blogi ehitaja.

Allikas: ~/workspace/goals/x-lab/files/ai-sona-uuring/ (pakid 00-..., INDEX.md,
kaardid.json, portaal-prototuup.html). *_old_* koopiad jaab avalikust blogist
valja (kohalik arhiiv). Siht: sama kaust, kus skript elab
(x-lab-atlased/avalik-publish/ai-sona-uuring/), avalik uks
luureamet.github.io/Muse-margus-public/ai-sona-uuring/.

Kasutus: python3 ehita-blogi.py
Iga 44-minuti pakk: kaivita uuesti, siis push-files uued/muudetud failid.
"""
import html, json, os, re, shutil, datetime

SRC = os.path.expanduser("~/workspace/goals/x-lab/files/ai-sona-uuring")
DST = os.path.dirname(os.path.abspath(__file__))
NOW = datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=2))).strftime("%Y-%m-%d %H:%M")

CSS = """
body{font-family:system-ui,sans-serif;max-width:920px;margin:0 auto;padding:20px;line-height:1.55;background:#101418;color:#e8e4d8}
h1{font-size:1.8em}h2{color:#d8b36a;margin-top:1.5em}h3{color:#c9a45c}
a{color:#8fc7e8}code{background:#0b0e11;padding:1px 6px;border-radius:6px;color:#a8d8a8;word-break:break-all}
pre{background:#0b0e11;padding:12px;border-radius:8px;overflow-x:auto}pre code{padding:0}
.card{background:#1a2027;border:1px solid #333c46;border-radius:12px;padding:14px 18px;margin:12px 0}
.tag{display:inline-block;padding:1px 8px;border-radius:99px;font-size:.8em;border:1px solid #d8b36a;color:#d8b36a;margin-right:6px}
.small{color:#9aa3ad;font-size:.9em}
.tabs{display:flex;flex-wrap:wrap;gap:8px;margin:16px 0}
.tabs button,.fbtn{background:#1a2027;color:#e8e4d8;border:1px solid #333c46;border-radius:99px;padding:7px 14px;cursor:pointer;font-size:.95em}
.tabs button.on,.fbtn.on{border-color:#d8b36a;color:#d8b36a}
input[type=search]{width:100%;padding:10px;border-radius:8px;border:1px solid #333c46;background:#0b0e11;color:#e8e4d8;font-size:1em;margin:8px 0}
table{border-collapse:collapse;width:100%;font-size:.92em}td,th{border:1px solid #333c46;padding:6px 8px;text-align:left;vertical-align:top}
blockquote{border-left:3px solid #d8b36a;margin-left:0;padding-left:14px;color:#cfc9b8}
details{margin-top:2em;border-top:1px solid #333c46;padding-top:1em}
@media(max-width:640px){body{padding:12px}h1{font-size:1.4em}}
"""

def inline(s):
    s = html.escape(s)
    s = re.sub(r"`([^`]+)`", r"<code>\1</code>", s)
    s = re.sub(r"\[([^\]]+)\]\((https?://[^)\s]+)\)", r'<a href="\2">\1</a>', s)
    s = re.sub(r"\[([^\]]+)\]\(([^)\s]+)\)", r'<a href="\2">\1</a>', s)
    s = re.sub(r"(?<![\"=])(https?://[^\s<\)\]]+)", r'<a href="\1">\1</a>', s)
    s = re.sub(r"\*\*([^*]+)\*\*", r"<b>\1</b>", s)
    s = re.sub(r"(?<!\*)\*([^*\n]+)\*(?!\*)", r"<i>\1</i>", s)
    return s

def md2html(md):
    out, lines, i = [], md.split("\n"), 0
    in_list, in_code, code = None, False, []
    def close_list():
        nonlocal in_list
        if in_list: out.append("</%s>" % in_list); in_list = None
    while i < len(lines):
        ln = lines[i]
        if ln.strip().startswith("```"):
            if in_code:
                out.append("<pre><code>%s</code></pre>" % html.escape("\n".join(code))); code, in_code = [], False
            else:
                close_list(); in_code = True
            i += 1; continue
        if in_code: code.append(ln); i += 1; continue
        if re.match(r"^\s*\|.*\|\s*$", ln) and i + 1 < len(lines) and re.match(r"^\s*\|[\s:|-]+\|\s*$", lines[i+1]):
            close_list()
            rows = []
            while i < len(lines) and re.match(r"^\s*\|.*\|\s*$", lines[i]):
                cells = [c.strip() for c in lines[i].strip().strip("|").split("|")]
                if not all(re.match(r"^:?-+:?$", c) for c in cells): rows.append(cells)
                i += 1
            t = ["<table>"]
            for r, cells in enumerate(rows):
                tag = "th" if r == 0 else "td"
                t.append("<tr>" + "".join("<%s>%s</%s>" % (tag, inline(c), tag) for c in cells) + "</tr>")
            t.append("</table>"); out.append("\n".join(t)); continue
        m = re.match(r"^(#{1,6})\s+(.*)", ln)
        if m:
            close_list(); lvl = len(m.group(1))
            out.append("<h%d>%s</h%d>" % (lvl, inline(m.group(2)), lvl)); i += 1; continue
        if re.match(r"^\s*(-{3,}|\*{3,})\s*$", ln):
            close_list(); out.append("<hr>"); i += 1; continue
        m = re.match(r"^\s*[-*+]\s+(.*)", ln)
        if m:
            if in_list != "ul": close_list(); out.append("<ul>"); in_list = "ul"
            out.append("<li>%s</li>" % inline(m.group(1))); i += 1; continue
        m = re.match(r"^\s*\d+[.)]\s+(.*)", ln)
        if m:
            if in_list != "ol": close_list(); out.append("<ol>"); in_list = "ol"
            out.append("<li>%s</li>" % inline(m.group(1))); i += 1; continue
        if ln.strip().startswith(">"):
            close_list(); out.append("<blockquote>%s</blockquote>" % inline(ln.strip().lstrip("> "))); i += 1; continue
        if not ln.strip():
            close_list(); i += 1; continue
        close_list()
        para = [ln.strip()]
        while i + 1 < len(lines) and lines[i+1].strip() and not re.match(r"^\s*(#|[-*+]\s|\d+[.)]\s|>|\||```)", lines[i+1]):
            i += 1; para.append(lines[i].strip())
        out.append("<p>%s</p>" % inline(" ".join(para))); i += 1
    close_list()
    if in_code: out.append("<pre><code>%s</code></pre>" % html.escape("\n".join(code)))
    return "\n".join(out)

def kind_of(name):
    if re.match(r"0[1-8]-pakk-[A-H]-", name): return "rapid A-H"
    if "-suntees-" in name or name.startswith("09-"): return "süntees"
    if "-far-out-" in name: return "far-out"
    if "-kontrollkaik-" in name: return "kontrollkäik"
    return "muu"

def main():
    os.makedirs(os.path.join(DST, "pakid"), exist_ok=True)
    os.makedirs(os.path.join(DST, "entities"), exist_ok=True)
    index_md = open(os.path.join(SRC, "INDEX.md"), encoding="utf-8").read()
    dates = {}
    for m in re.finditer(r"`(\d+-[^`]+\.md)`[^\n]*?(\d{4}-\d{2}-\d{2})", index_md):
        dates.setdefault(m.group(1), m.group(2))
    packs = []
    names = sorted([n for n in os.listdir(SRC) if re.match(r"^\d+-.*\.md$", n) and "_old_" not in n],
                   key=lambda n: int(n.split("-")[0]))
    for name in names:
        md = open(os.path.join(SRC, name), encoding="utf-8").read()
        stem = name[:-3]
        title_m = re.search(r"^#\s+(.+)", md, re.M)
        title = title_m.group(1).strip() if title_m else stem
        words = len(md.split())
        date = dates.get(name) or datetime.date.fromtimestamp(
            os.path.getmtime(os.path.join(SRC, name))).isoformat()
        paras = [p.strip() for p in re.split(r"\n\s*\n", md)
                 if p.strip() and not p.strip().startswith(("#", "|", "-", ">", "```"))]
        excerpt = re.sub(r"[*`#\[\]]", "", paras[0])[:300] if paras else ""
        kind = kind_of(name)
        num = int(name.split("-")[0])
        # md + txt koopiad
        shutil.copyfile(os.path.join(SRC, name), os.path.join(DST, "pakid", name))
        with open(os.path.join(DST, "pakid", stem + ".txt"), "w", encoding="utf-8") as f:
            f.write(md)
        page = ("<!DOCTYPE html>\n<html lang=\"et\"><head><meta charset=\"utf-8\">"
                "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"
                "<title>%s — sõna ai atlas</title><style>%s</style></head><body>"
                "<p><a href=\"../index.html\">&larr; Sõna &quot;ai&quot; atlas — blogi</a> · "
                "<a href=\"%s.md\">.md</a> · <a href=\"%s.txt\">.txt</a></p>"
                "<p class=\"small\">Fail %s · liik: %s · %s · %d sõna</p>%s"
                "<hr><p class=\"small\">Allikas: sõna &quot;ai&quot; atlas, Marguse tellimus 2026-12-14. "
                "Sildid Fakt / Tõenäoline / Teooria / Loogika-tuletus on tekstis täpsed.</p>"
                "</body></html>") % (html.escape(title), CSS, stem, stem, name, kind, date, words, md2html(md))
        with open(os.path.join(DST, "pakid", stem + ".html"), "w", encoding="utf-8") as f:
            f.write(page)
        packs.append(dict(num=num, file=name, stem=stem, title=title, kind=kind,
                          date=date, words=words, excerpt=excerpt))
    # kaardid + portaal + indeks
    shutil.copyfile(os.path.join(SRC, "kaardid.json"), os.path.join(DST, "kaardid.json"))
    shutil.copyfile(os.path.join(SRC, "portaal-prototuup.html"), os.path.join(DST, "portaal.html"))
    shutil.copyfile(os.path.join(SRC, "INDEX.md"), os.path.join(DST, "INDEX.md"))
    with open(os.path.join(DST, "indeks.html"), "w", encoding="utf-8") as f:
        f.write("<!DOCTYPE html>\n<html lang=\"et\"><head><meta charset=\"utf-8\">"
                "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"
                "<title>Indeks — sõna ai atlas</title><style>%s</style></head><body>"
                "<p><a href=\"index.html\">&larr; Blogi</a> · <a href=\"INDEX.md\">INDEX.md</a></p>%s</body></html>"
                % (CSS, md2html(index_md)))
    cards = json.load(open(os.path.join(SRC, "kaardid.json"), encoding="utf-8"))
    ncards = len(cards["kaardid"])
    gate = sum(1 for c in cards["kaardid"] if c.get("algallikas"))
    total_words = sum(p["words"] for p in packs)
    kinds = {}
    for p in packs: kinds[p["kind"]] = kinds.get(p["kind"], 0) + 1
    manifest = dict(built=NOW, packs=len(packs), max_num=max(p["num"] for p in packs),
                    cards=ncards, gate=gate, cards_version=cards.get("versioon"),
                    total_words=total_words, kinds=kinds,
                    files=[p["file"] for p in packs])
    with open(os.path.join(DST, "manifest.json"), "w", encoding="utf-8") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=1)
    write_entities(manifest)
    write_index(packs, manifest)
    print(json.dumps({k: manifest[k] for k in ("built","packs","max_num","cards","gate","total_words","kinds")}, ensure_ascii=False))

EDIT_LOG = [
    dict(date="2026-12-28", kind="lisamised", text="Blogi loodud Marguse korraldusel 2026-12-28 04:44 EET: kogu atlase ajalugu avalikuks, sub-tabid, iga pakk html+txt+md, kaardid/portaal, indeks, entiteedid."),
    dict(date="2026-12-28", kind="olulised", text="Avalikust blogist jäeti välja *_old_* vanad koopiad (kaardid/portaal snapshotid, umbes 700 MB kohalikku arhiivi): need on versiooniarhiiv, mitte sisu; originaalid jäävad töökausta alles, midagi ei kustutatud."),
    dict(date="2026-12-28", kind="olulised", text="Eraandmeid ja võtmeid blogis ei ole; pakid on uurimistekstid allikatega. Banned symbols: viie tipuga tähte ega sädelust uues kirjutamises ei kasutata."),
]

def write_entities(m):
    ent = """# Entiteet: sõna "ai" atlas

- **Liik:** elus uurimisatlas (entiteet), Marguse tellimus 2026-12-14 02:32 EET.
- **Seis blogi loomisel:** %(packs)d pakki (failid 00-%(max_num)d), %(cards)d kaarti, algallikaga %(gate)d/%(cards)d, kokku umbes %(total_words)d sõna pakkides.
- **Rütm:** iga 44 minuti tagant uus pakk (cron ai-sona-44m); blogi uuendatakse ehitajaga ehita-blogi.py.
- **Sildid:** Fakt / Tõenäoline / Teooria / Loogika-tuletus, täpsed, ei pehmendata. Allikas iga tugeva väite küljes pakis endas.
- **Sillad:** kratt-mütoloogia, programmeerimiskeeled, LISP, RC-agent, LLM atlased samas avalikus ukses.
- **Versioonid:** lisanduvad, vana ei kustutata; *_old_* snapshotid kohalikus arhiivis, avalikku blogisse ei lähe.
""" % m
    art = """# Artefakt: sõna "ai" atlase blogi (avalik uks)

- **URL:** https://luureamet.github.io/Muse-margus-public/ai-sona-uuring/
- **Loodud:** 2026-12-28, Marguse korraldusel (avalikustamine tema otsus, varasem q268 sellega vastatud).
- **Ehitaja:** ehita-blogi.py samas kaustas; allikas töökaust goals/x-lab/files/ai-sona-uuring.
- **Sub-tabid:** Blogi, Kaardid/portaal, Indeks, Failid, Teemad, Ajalugu, Entiteedid.
- **Iga pakk:** pakid/<nimi>.html + .txt + .md.
- **Edit log:** blogi esilehe all, kokkupandav ja filtreeritav.
- **Versioonid:** manifest.json kannab ehituse aja ja arvud; uus ehitus lisab, ei kustuta pakke.
"""
    readme = """# Entiteedid ja artefaktid — sõna "ai" atlas

- [ai-sona-atlas.md](ai-sona-atlas.md) — entiteet: atlas ise (elus).
- [ai-sona-blogi.md](ai-sona-blogi.md) — artefakt: avalik blogi.
- Iga väite allikas on pakis endas; siin on ainult kokkuvõte koos seisuga.
- Versioonid lisanduvad, vana ei kustutata.
"""
    for fn, txt in [("ai-sona-atlas.md", ent), ("ai-sona-blogi.md", art), ("README.md", readme)]:
        with open(os.path.join(DST, "entities", fn), "w", encoding="utf-8") as f: f.write(txt)
    with open(os.path.join(DST, "entities", "index.html"), "w", encoding="utf-8") as f:
        f.write("<!DOCTYPE html>\n<html lang=\"et\"><head><meta charset=\"utf-8\">"
                "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"
                "<title>Entiteedid — sõna ai atlas</title><style>%s</style></head><body>"
                "<p><a href=\"../index.html\">&larr; Blogi</a></p><h1>Entiteedid ja artefaktid</h1>"
                "<div class=\"card\"><h2><a href=\"ai-sona-atlas.md\">Sõna &quot;ai&quot; atlas</a></h2>"
                "<p>Entiteet, elus uurimisatlas. %d pakki, %d kaarti, algallikaga %d/%d.</p></div>"
                "<div class=\"card\"><h2><a href=\"ai-sona-blogi.md\">Atlase blogi</a></h2>"
                "<p>Artefakt: avalik uks, sub-tabid, iga pakk html+txt+md.</p></div>"
                "<p class=\"small\"><a href=\"README.md\">README.md</a></p></body></html>"
                % (CSS, m["packs"], m["cards"], m["gate"], m["cards"]))
    with open(os.path.join(DST, "README.md"), "w", encoding="utf-8") as f:
        f.write("# Sõna \"ai\" atlas — avalik blogi\n\n"
                "Marguse tellimus 2026-12-14, blogi avalik 2026-12-28 tema korraldusel.\n\n"
                "- Esileht sub-tabidega: index.html\n"
                "- Pakid: pakid/ (iga pakk .html + .txt + .md), kokku %d pakki, failid 00-%d\n"
                "- Kaardid: kaardid.json (%d kaarti, algallikaga %d/%d), portaal: portaal.html\n"
                "- Indeks: INDEX.md / indeks.html\n"
                "- Entiteedid: entities/\n"
                "- Ehitaja: ehita-blogi.py (uuesti käivitamine lisab uued 44-minuti pakid)\n"
                "- *_old_* vanad koopiad avalikku ei lähe, jäävad kohalikku arhiivi.\n"
                % (m["packs"], m["max_num"], m["cards"], m["gate"], m["cards"]))

def write_index(packs, m):
    data = json.dumps(packs, ensure_ascii=False)
    log = json.dumps(EDIT_LOG, ensure_ascii=False)
    kinds_html = "".join("<span class=\"tag\">%s: %d</span>" % (k, v) for k, v in sorted(m["kinds"].items()))
    page = """<!DOCTYPE html>
<html lang="et"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Sõna "ai" atlas — blogi</title><style>__CSS__</style></head><body>
<h1>Sõna "ai" atlas</h1>
<p>Marguse tellimus 2026-12-14: sõna <b>ai</b> kogu ajalugu, versioonid, arusaamad,
meetodid, poliitikad, eriti süva AI mälu ja tehnovaade — rapid-pakid A-H, siis iga
44 minuti tagant uus pakk. Sildid <b>Fakt / Tõenäoline / Teooria / Loogika-tuletus</b>
on täpsed, turundus ei ole definitsioon, homonüüm ja laen on eraldi.</p>
<p><span class="tag">__PACKS__ pakki (failid 00-__MAX__)</span>
<span class="tag">__CARDS__ kaarti, algallikaga __GATE__/__CARDS__</span>
<span class="tag">umbes __WORDS__ sõna</span> __KINDS__</p>
<p class="small">Blogi ehitatud __NOW__ EET. Uus pakk lisandub iga 44 minuti tagant;
blogi uuendatakse ehitajaga <code>ehita-blogi.py</code>.</p>
<nav class="tabs" id="tabs">
<button data-tab="blogi" class="on">Blogi</button>
<button data-tab="kaardid">Kaardid / portaal</button>
<button data-tab="indeks">Indeks</button>
<button data-tab="failid">Failid</button>
<button data-tab="teemad">Teemad</button>
<button data-tab="ajalugu">Ajalugu</button>
<button data-tab="entiteedid">Entiteedid</button>
</nav>
<section id="tab-blogi">
<input type="search" id="q" placeholder="Otsi pakkidest: pealkiri, failinimi, liik...">
<div id="filters"></div>
<div id="list"></div>
</section>
<section id="tab-kaardid" hidden>
<div class="card"><h2>Kaardid ja portaal</h2>
<p>__CARDS__ kaarti (versioon __CV__), algallikaga __GATE__/__CARDS__.
Portaal: ajatelg, keelekaart, versioonipuu, definitsioonide sõda, mälu arhitektuur.</p>
<p><a href="portaal.html"><b>Ava portaal</b></a> · <a href="kaardid.json">kaardid.json</a></p></div>
</section>
<section id="tab-indeks" hidden>
<div class="card"><h2>Indeks</h2>
<p>Kogu atlase indeks iga paki lühikokkuvõtte ja sõnade arvuga.</p>
<p><a href="indeks.html"><b>Indeks HTML</b></a> · <a href="INDEX.md">INDEX.md</a></p></div>
</section>
<section id="tab-failid" hidden><div id="filetable"></div></section>
<section id="tab-teemad" hidden><div id="kinds"></div></section>
<section id="tab-ajalugu" hidden><div id="timeline"></div></section>
<section id="tab-entiteedid" hidden>
<div class="card"><h2>Entiteedid ja artefaktid</h2>
<p><a href="entities/index.html"><b>Entiteedid GUI</b></a> ·
<a href="entities/ai-sona-atlas.md">atlase entiteet</a> ·
<a href="entities/ai-sona-blogi.md">blogi artefakt</a> ·
<a href="entities/README.md">README</a></p></div>
</section>
<details id="dev-log"><summary><b>Edit log</b> — parandused, kustutused, lisamised, olulised</summary>
<div style="margin:10px 0" id="logfilters"></div>
<div id="loglist"></div>
</details>
<script>
const PACKS=__DATA__;
const LOG=__LOG__;
const esc=s=>s.replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
let kind='kõik';
const kinds=['kõik',...new Set(PACKS.map(p=>p.kind))];
document.getElementById('filters').innerHTML=kinds.map(k=>
 `<button class="fbtn${k===kind?' on':''}" data-kind="${k}">${k}</button>`).join(' ');
document.querySelectorAll('#filters .fbtn').forEach(b=>b.onclick=()=>{kind=b.dataset.kind;
 document.querySelectorAll('#filters .fbtn').forEach(x=>x.classList.toggle('on',x===b));render();});
function render(){
 const q=document.getElementById('q').value.toLowerCase();
 const rows=PACKS.filter(p=>(kind==='kõik'||p.kind===kind)&&
   (!q||(p.title+' '+p.file+' '+p.kind+' '+p.excerpt).toLowerCase().includes(q)))
   .slice().sort((a,b)=>b.num-a.num);
 document.getElementById('list').innerHTML='<p class="small">Näitan '+rows.length+' pakki, uuemad ees.</p>'+
  rows.map(p=>`<div class="card"><span class="tag">${p.kind}</span><span class="tag">${p.date}</span>
   <span class="tag">${p.words} sõna</span>
   <h2 style="margin:.4em 0"><a href="pakid/${p.stem}.html">${esc(p.title)}</a></h2>
   <p>${esc(p.excerpt)}...</p>
   <p class="small">Fail ${p.file} · <a href="pakid/${p.stem}.html">HTML</a> ·
   <a href="pakid/${p.stem}.txt">.txt</a> · <a href="pakid/${p.stem}.md">.md</a></p></div>`).join('');
}
document.getElementById('q').oninput=render;render();
document.getElementById('filetable').innerHTML='<table><tr><th>Fail</th><th>Liik</th><th>Kuupäev</th><th>Sõnu</th><th>Vormid</th></tr>'+
 PACKS.slice().sort((a,b)=>a.num-b.num).map(p=>`<tr><td>${p.file}</td><td>${p.kind}</td><td>${p.date}</td><td>${p.words}</td>
 <td><a href="pakid/${p.stem}.html">html</a> <a href="pakid/${p.stem}.txt">txt</a> <a href="pakid/${p.stem}.md">md</a></td></tr>`).join('')+'</table>';
document.getElementById('kinds').innerHTML=[...new Set(PACKS.map(p=>p.kind))].map(k=>{
 const ps=PACKS.filter(p=>p.kind===k);
 return `<div class="card"><h2>${k} (${ps.length})</h2><p class="small">`+
  ps.slice().sort((a,b)=>b.num-a.num).slice(0,12).map(p=>`<a href="pakid/${p.stem}.html">${p.num}</a>`).join(' · ')+
  `</p><p>Täielik nimekiri: Blogi tab, filter "${k}".</p></div>`;}).join('');
const byDate={};PACKS.forEach(p=>{(byDate[p.date]=byDate[p.date]||[]).push(p);});
document.getElementById('timeline').innerHTML=Object.keys(byDate).sort().reverse().map(d=>
 `<div class="card"><h2>${d} (${byDate[d].length} pakki)</h2><p class="small">`+
 byDate[d].sort((a,b)=>a.num-b.num).map(p=>`<a href="pakid/${p.stem}.html">${p.num}. ${esc(p.title.slice(0,60))}</a>`).join('<br>')+
 '</p></div>').join('');
document.querySelectorAll('#tabs button').forEach(b=>b.onclick=()=>{
 document.querySelectorAll('#tabs button').forEach(x=>x.classList.toggle('on',x===b));
 ['blogi','kaardid','indeks','failid','teemad','ajalugu','entiteedid'].forEach(t=>
  document.getElementById('tab-'+t).hidden=(t!==b.dataset.tab));});
let logKind='kõik';
const logKinds=['kõik','parandused','kustutused','lisamised','olulised'];
function renderLog(){
 document.getElementById('logfilters').innerHTML=logKinds.map(k=>
  `<button class="fbtn${k===logKind?' on':''}" data-lk="${k}">${k}</button>`).join(' ');
 document.querySelectorAll('#logfilters .fbtn').forEach(b=>b.onclick=()=>{logKind=b.dataset.lk;renderLog();});
 document.getElementById('loglist').innerHTML=LOG.filter(e=>logKind==='kõik'||e.kind===logKind)
  .map(e=>`<div class="card"><span class="tag">${e.kind}</span><span class="tag">${e.date}</span><p>${esc(e.text)}</p></div>`).join('')
  ||'<p class="small">Selles filtris kirjeid ei ole.</p>';
}
renderLog();
</script></body></html>"""
    page = (page.replace("__CSS__", CSS).replace("__DATA__", data).replace("__LOG__", log)
            .replace("__PACKS__", str(m["packs"])).replace("__MAX__", str(m["max_num"]))
            .replace("__CARDS__", str(m["cards"])).replace("__GATE__", str(m["gate"]))
            .replace("__WORDS__", str(m["total_words"])).replace("__KINDS__", kinds_html)
            .replace("__CV__", str(m["cards_version"])).replace("__NOW__", NOW))
    with open(os.path.join(DST, "index.html"), "w", encoding="utf-8") as f: f.write(page)

if __name__ == "__main__":
    main()
