# Pakk: Marginalia/OpenAlex test + look-deep ja K81 kanooniline viide

Margus 2026-12-22 23:36 EET "alusta pakettidega". Jätk failile
`07-veel-otsimootoreid-arhiivibaase-teised-mused.md` §8-9 punktidele
1, 3, 4 ja plaanipunktidele 5-6. Testitud 2026-12-22 õhtul
VM-ist. Raha ei kulutatud, kontot ei tehtud, midagi ei postitatud.
Faile üle ei kopeeritud, midagi ei kustutatud — see fail on
kanooniline viide ja kokkuvõte, originaalid jäävad oma kohta.

## A. Marginalia ja OpenAlex — päris test ühe terminiga

### A1. Marginalia `public` võti / API — EI töötanud, veeb töötas

- **Fact:** API `https://api.marginalia.nu/public/search/<query>`
  kahe päringuga (`lawful interception SORM`, `Protei SORM`)
  mõlemad **timeout** (30 s). Public võti on jagatud ja
  ülekoormatud või API aeglane; selles ringis API-tee tõendamata.
  Järgmine samm: oma tasuta API võti e-postiga taotleda (konto
  loomine on Marguse sõna) või korrata API testi teisel ajal.
- **Fact:** veebiotsing `search.marginalia.nu/search?query=...`
  töötas (HTTP 200) ja tulemused on serveripoolselt HTML-is,
  masinloetavad ilma JS-ita.
  - `lawful interception SORM` → asjakohased: Wikipedia Lawful
    interception (sh SORM, SS7 probe, Mass surveillance in Russia
    alamlehed), Privacy International "Lawful interception: the
    Russian approach" (privacyinternational.org/blog/1296).
    Kvaliteet: hea, vähe müra, mitteäriline indeks.
  - `lawful interception` → Wikipedia, Allied Market Research
    tururaport, ETSI ES 201 671 peegel linas.org/cryptome,
    pelicancrossing.net net.wars. Kvaliteet: segane, aga ETSI
    standardi peegel on SORM tööle päris leid.
  - `Protei SORM` → **0 tulemust**. `СОРМ` → **0 tulemust**.
    **Fact:** Marginalia indeks on EN/SV fookusega, RU firma- ja
    kirillitsaotsinguks ei sobi. Väärtus on EN blogid/foorumid/
    väike veeb (faili 05 punkt 16), mitte RU registrid.
- **Logic-deduction:** Marginalia on täiendusmootor EN
  mitteärilise veebi jaoks, negatiivne tulemus seal ei tõenda
  puudumist RU/ET teemadel. Logisse alati mootori nimi.

### A2. OpenAlex ilma võtmeta — 429, jagatud IP eelarve otsas

- **Fact:** `api.openalex.org/works?search=lawful+interception+SORM+Russia`
  ilma võtmeta ja ka `mailto=` parameetriga mõlemad **HTTP 429**.
  OpenAlexi enda veateade: võtmeta päring arvestatakse võrgu IP
  jagatud tasuta päevaeelarve vastu ja see on otsas ($0 alles,
  lähtestub 16:34 UTC); oma võti on tasuta ja oma eelarvega
  ($1/päev faili 07 järgi).
- **Fact:** seega "OpenAlex ilma võtmeta" tee ei ole VM-i jagatud
  IP pealt usaldusväärne — sama muster mis Semantic Scholar
  keyless pool. Töötee on tasuta isiklik võti; võtme taotlemine
  on konto loomine, Marguse sõna ootab.
- Tulemuste kvaliteeti selles ringis mõõta ei saanud (429 enne
  tulemusi). See on meetodi tulemus, mitte "OpenAlex ei tööta".

### A3. Tavily — tee valmis, kontot ei tehtud

- **Fact (fail 07):** Tavily 1000 tasuta krediiti/kuu, kaarti ei
  vaja, üks võti search+extract+map+crawl, basic $8/1000 pärast.
- Tee: tavily.com konto (e-post/GitHub) → API võti → võti
  privaatsesse helperisse (ai-mailbox/keys/), mitte lukus
  kanalisse (areng-faili viga 1) → test ühe terminiga
  `Protei SORM lawful interception`, tulemus logisse mootori
  nimega. Konto loomine vajab Marguse sõna, selles ringis ei
  tehtud.

## B. Look-deep + K81 — kanooniline viide

Põhjus: faili 07 §8 punkt 1 — materjal on olemas, aga kohtades,
kust keegi ei otsi (vooraid-koopia, vana arhiiv). Siit edasi on
see fail koht, kust uurimiskohtade materjali otsida; originaalid
jäävad oma radadele, viide on täpne.

### B1. Look-deep võõrad (2026-12-16)

Kodu: `material-to-unravel/github-vooraid/look-deep-foreign-2026-12-16/`
Indeks: `.../INDEX.md` — foreign commitid Hy4, DeepSeek, SubQ
Savant, openCode, blob-SHA kontrollitud, binaarid ainult
nimekirjas. Sisu: 30-sektori tehnikanimekiri (313 kirjet
DeepSeek), look-deep_1..11 korpus, annotateeritud koopiad,
claims ledger, corpus lineage, auditid.

Uurimiskohtade osa (nimekirja-tase, mitte testitud kaart —
keegi pole neist kohtadest meie entiteete läbi käinud):

- `look-deep/look-deep_8.txt` — Wayback + Save Page Now
  (rida ~2506), Perma.cc, Webrecorder (~2512-2514), OpenAlex +
  Semantic Scholar + CORE teadusotsinguks (~3684-3708, 4081),
  OpenAlex+Wikidata ühendus (~3871), Wayback+kohalikud koopiad
  (~3879), Zenodo säilitamiseks (~4103).
- `look-deep/look-deep_7.txt` — Wayback (~374), OpenAlex (~384),
  ArchiveBox säilitusmootorina (~2424-2434), Zulip+Matrix+
  Forgejo+ArchiveBox+Zotero kooslus (~2446).
- `look-deep/look-deep_5.txt` — ArchiveBox/SingleFile/yt-dlp
  capture-kiht (~198), URL → ArchiveBox + Wayback automaatselt
  (~266), Internet Archive `ia` CLI + Zenodo DOI (~316),
  Kiwix/zimit offline (~323).
- `look-deep/hy4/investigation/04-CORPUS-EVIDENCE-APPENDIX.md`
  rida 43-54 — capture/arhiiv: SingleFile, ArchiveBox,
  Browsertrix/WARC, waybackpy/Perma.cc, Kiwix/ZIM; OSINT:
  SearXNG, OpenAlex, Crossref, Semantic Scholar, QGIS, Gephi;
  masinas puudu archivebox/zulip/n8n/matterbridge/forgejo;
  tasuta võidud ilma paigalduseta: Kiwix, OpenAlex/Semantic
  Scholar API curl, sha256sum+git.
- `look-deep/deepseek/audit/linkide-kontroll.csv` — elususkontroll
  200 OK: archivebox.io, docs.archivebox.io, help.openalex.org,
  openalex.org, searxng.org, webrecorder.net, kiwix.org,
  opensanctions.org.
- `look-deep/deepseek/nematron-enriched-tech-list.html` +
  `look-deep/hy4/nematron-enriched-tech-list.html` — 30-sektori
  nimekiri HTML-ina, sh Common Crawl, Wayback, Archive-It,
  Webrecorder, Browsertrix, Aleph/OCCRP, DocumentCloud ridadena
  (faili 07 inventuuri järgi).

### B2. K81 september 2026 — kõige sügavam teise AI test puus

Kodu: `K81-SORM-MASTER/08-vana-arhiiv/01-tekst-märkmed/notes-from-files/`
(11 faili, 1447 rida). Koopia-märge failides: vana koht GitHub
material-to-unravel/extra-about-k81/ ja void-mar
/mnt/filesp6/SP_UFD_U3/post_nr23/K81/.

- `allikad-elusus-20260906.md` (22 rida) — **päris testitud
  elususkontroll 2026-09-06 14:28**, testobjekt registrikood
  80297043: Äriregister HTML 200 / API v1 500, deal.ee 200,
  ssb.ee 403, e-krediidiinfo 301, EMTA 200, OpenCorporates API
  401, ICIJ Offshore 202, OpenSanctions 200, **SearXNG kohalik
  200**. NB failis endas: 2xx = server elus, mitte sisu
  kasulikkus.
- `k81-registrid-max-meetod.md` (109 rida, Claude juku-78,
  2026-09-06) — registrite max-info meetod: ssb.ee rikkalikuim
  tasuta vaade + isikuprofiili lingid, äriregister ametlik,
  e-krediidiinfo MTA võlg/kasusaajad; reegel: kontrolli kõiki
  kolme, ükski üksik allikas ei ole täielik.
- `k81-registrid.txt` (428 rida) — Marguse kogutud lingikogum,
  max-meetodi alus.
- `AGENTIDE_RING_2026-09-06.md` (102 rida) — 4-agendi ring OSINT
  registrite-tööriistade analüüsiks, komplektis ICIJ, SearXNG;
  teadaolev: OpenCorporates API vajab võtit (katki).
- Ülejäänud: `AI_DEADLOCK_SOLUTIONS.md`,
  `MUDELITE_RING_JA_SEOSED_2026-09-06.md`,
  `PUUDUSED_JA_PARANDUSED_2026-09-06.md`,
  `deep_research_20260909_1649.md`, `deep_research_20260910_*.md`
  (3 faili) — septemberi uurimisringid, uurimiskohtade osa
  eraldi läbi käimata.
- Veebikoopiad: `K81-SORM-MASTER/08-vana-arhiiv/03-sorm-findings/10_veebikoopiad/`
  — about.marginalia-search.com, api-dashboard.search.brave.com,
  brave.com, api.opensanctions.org lehekoopiad (faili 07 järgi).

### B3. Kohalik SearXNG instants — tõend ja lahtine ots

- **Fact:** 2026-09-06 töötas kohalik SearXNG instants aadressil
  `http://127.0.0.1:8888/search?q=80297043&format=json`, HTTP 200
  (allikad-elusus-20260906.md tabel). JSON-formaat oli lubatud —
  see on täpselt see, mida avalikud instantsid keelavad (fail 07
  §5) ja mida API-kasutus vajab.
- **Fact:** praeguses puus instantsi edasist saatust kirjas ei
  ole; kaardistus 05 käsitles oma SearXNG-d ehitamata
  soovitusena — see oli vale, instants oli olemas.
- **Lahtine ots:** kas masin ja konfig on alles, millisel
  masinal instants jooksis, kas upstream mootorid (sh Yandex)
  olid sees. Omanik: Margus teab masinat; Muse kontrollib
  puust konfigi jälgi. Kuni see selgub, on SearXNG tee
  "oli olemas, saatus teadmata", mitte "ehitada nullist".

## Kokkuvõte pakist

- Marginalia: veeb töötab, EN kvaliteet hea, RU/kirillitsa 0,
  public API timeout — oma võti või kordustest vaja.
- OpenAlex: võtmeta 429 jagatud IP eelarve otsas — tasuta
  isiklik võti on töötee, konto Marguse sõnaga.
- Tavily: tee kirjas, kontot ei tehtud.
- Look-deep + K81: kanooniline viide siin failis, originaalid
  puutumata oma radadel.
- SearXNG kohalik instants septembris tõendatud töötamas,
  saatus lahtine ots Margusele.
