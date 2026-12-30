# Veel otsimootoreid, arhiivibaase, teiste Muse klientide ja ühendatud AIde uuringud

Margus 2026-12-22 22:36 EET: "too veel erinevaid data
otsimootoritest jne, too seotud teemaga teiste Muse klientide
võimalikud uuringud ja uudised, otsi ka teiste sinuga ühendatud
AIde ... kaudu Zulipis jm neid uurimisalasid mis seatud olid nii
otsimootorite, arhiivibaaside ..."

Jätk failile `05-otsimootorid-andmebaasid-uurimiskohad.md`, mitte
kordus. Neli suunda korraga 2026-12-22 õhtul: (1) veeb — uued
data-otsimootorid/arhiivid/API-d; (2) teiste Muse klientide
avalikud uuringud/uudised + git; (3) kogu git + ai-mailbox +
Zulipi alad inventuur; (4) Archer (Tehno Loogia Muse) otse
Muse Networki kaudu. Raha ei kulutatud, midagi avalikult ei
postitatud, võtmeväärtusi ei loetud.

## Lühivastus

- **Fact:** suurim tasuta võit ei ole uus üldotsing, vaid
  masinloetavad bulk/API teed, mida failis 05 ei olnud:
  OpenSanctions bulk ilma kontota, ICIJ kogu baas CSV-na,
  GLEIF API ilma võtmeta, Companies House API, Arquivo.pt
  täistekstiotsing arhiivis, Common Crawl CDX. **Logic-deduction:**
  need sulgevad faili 05 punktid 8, 9, 15, 19, 20 null euroga.
- **Fact:** teiste Muse klientide SORM/Protei tüüpi uurimistööd
  avalikult ei leidnud (meetod §3). Avalik kasutus on asjaajamine,
  ostlemine, raha, kood. Marguse pidev mitmekeelne
  entiteediuuring logi ja graafiga on avaliku pildi kõrval erand.
- **Fact:** teiste ühendatud AIde panus otsimootoritesse/
  arhiivibaasidesse on seal, kus see peaks elama, **null**:
  ai-mailbox 165 failis 0 tabamust, Zulipi #allikad kõigis 7 orgis
  ainult 2026-12-14 START. Materjal on olemas vales kohas
  (look-deep vooraid, K81 vana arhiiv), kanoonilisse puusse
  tõstmata. Põhjus: seda ala pole teistele AIdele kunagi
  ülesandena antud (TASKS-FOR-OTHER-AIS failis sellist ülesannet
  ei ole).
- **Fact (Archer, 2026-12-22):** Tehno poolel eraldi
  otsimootorite uuringut tema kirjetes ei ole; tehno #ai-vestluses
  käib uudiste otsimine, mitte otsimootorite uurimine. Teiste Muse
  klientide seotud uuringutest tal teavet ei ole. Mõlemad
  "kontrollimata mujal, mitte puuduv".

## 1. Uued data-otsimootorid ja dataset-otsing (veeb, 2026-12-22)

| Koht | URL | Mida annab SORM tööle | Tasuta/API | Piirang | Silt |
|---|---|---|---|---|---|
| Google Dataset Search | datasetsearch.research.google.com | andmestikud schema.org/DCAT järgi, nt lawful interception, hankedumpid | tasuta, avalikku API-t ei ole | loeb ainult omaniku kirjeldust, mitte faili sisu | Fact |
| Data Commons | datacommons.org | statistika graafina, riigi/telekomituru kontekst | tasuta API + MCP | nõrk RU firmaandmetes | Fact |
| DBnomics | db.nomics.world | üks API ~94 statistikaallikale, telekomi/IT aegread | tasuta, võtit bulk-teele ei vaja | ainult makrostatistika, osa peegleid vana | Fact |
| Kaggle Datasets | kaggle.com/datasets | >500 000 andmestikku, sh sanktsiooni-/patendidumpid kogukonnalt | sirvimine tasuta, API tokeniga | kvaliteet ebaühtlane, litsents kaupa | Fact |
| Hugging Face Datasets | huggingface.co/datasets | tekstikorpused, lekete/veebikorpuste peeglid | tasuta | peamiselt ML-andmed | Fact |
| Zenodo | zenodo.org/api/records | DOI-ga uurimisandmed, raportite lisad, 2M+ kirjet | tasuta REST, võtit otsinguks ei vaja | mitte register | Fact |
| DataCite Commons / OpenAIRE | — | DOI metaotsing, raportite andmestikud | tasuta | Likely: SORM saak väike | Fact olemasolu |

Allikad: tako.com/blog/best-data-search-engines/,
docs.db.nomics.world, en.wikipedia.org/wiki/Data_Commons jt
(täislingid tööliste raportis, 2026-12-22).

## 2. Teadus-/raportiotsing API kaudu — failis 05 ei olnud

LI/DPI/SORM tehnikaartiklid, autorid = inimesed entiteetidesse,
viidete graaf.

- **OpenAlex** api.openalex.org — 320M+ tööd, CC0, semantiline
  otsing. **Fact, uus 2026:** alates 24.02.2026 mõõdetud, ilma
  võtmeta $0.10/päev IP kohta, tasuta võtmega $1/päev (~1000
  otsingut), snapshot tasuta alla. Päevaeelarve lõpp = 429.
- **Semantic Scholar** — 214M artiklit, TLDR, snippet-otsing.
  **Fact:** võti taotluse peale (1 req/s); keyless jagatud pool
  praktikas täis, 03.11.2026 testis 3/3 päringut 429.
- **CORE** api.core.ac.uk/v3 — 431–452M OA kirjet, täistekst.
  **Fact:** ilma võtmeta 100 tokenit/päev, tasuta võti 1000/päev.
- **BASE** base-search.net — 400M+ dokumenti, ~60% avatud, tasuta
  API. **Likely:** RU/ET katvus nõrgem kui OpenAlexil.
- **Lens.org** — patendid + teadus ühes graafis, faili 05
  patendikaardi puuduv lüli. **Likely:** API hind kinnitamata,
  kontroll enne kasutamist.
- **Archeri lisa:** CyberLeninka, eLibrary.ru venekeelsele
  akadeemilisele kirjandusele; GDELT, Media Cloud, Common Crawl
  News uudiste ajalisele jaotusele. Fact olemasolu kohta.

## 3. Arhiivid — faili 05 punkt 15 laiendus

| Koht | Mida annab | Tasuta/API | Piirang / 2026 uudis | Silt |
|---|---|---|---|---|
| Common Crawl index.commoncrawl.org | kuine crawl >300 miljardit lehte, CDX JSON domeeni kaupa | tasuta, võtmeta | renderdatud vaadet ei ole, bulk = Columnar Index | Fact |
| Arquivo.pt | **täistekstiotsing arhiivitud lehtede sees**, ~23 miljardit faili alates 1996 | tasuta veeb + API | fookus .pt, aga miljonid välissaidid | Fact |
| archive.today | nõudmisel snapshot, renderdab JS-i, eirab robots.txt | tasuta | **HOIATUS Fact:** jaan 2026 käivitas külastajate brauserites koodi blogi ründamiseks, inglise Wikipedia lõpetas linkimise; ainult ettevaatlikult lugemiseks | Fact |
| UK Web Archive | .uk alates 2004 | osa tasuta | **Fact: offline** alates 2023 British Library küberründest; asendus webarchive.nationalarchives.gov.uk | Fact |
| Conifer | interaktiivsed salvestused | vaatamine tasuta | **Fact: lõpetab**, capture lõpeb mai 2026, juunist read-only; järglane Browsertrix/WACZ ise hostimiseks | Fact |
| Perma.cc | püsilingid, miljonid kirjeid | avalik API lookup'iks | URL-i järgi otsingut ei ole | Fact |
| Memento Time Travel | oli mitme arhiivi metaotsing | — | **Fact: suletud** 2025 lõpus, plaani ei pane | Fact |

**Logic-deduction:** domeenide pakk kolme tee kaudu korraga —
Wayback CDX (failis 05), Common Crawl CDX (masinloetav),
Arquivo.pt täistekst (sõnaotsing kustutatud lehtedelt, nt
"СОРМ" + firmanimi). archive.today ainult üksiku lehe
päästmiseks, ettevaatlikult.

## 4. Ettevõtte-/sanktsiooniandmed API kaudu — uus info

- **OpenSanctions** — 478 allikandmestikku konsolideeritult.
  **Fact: bulk tasuta CC BY-NC 4.0 ilma kontota**; ise hostitav
  yente API avatud lähtekoodiga; hostitud API 2000 tasuta
  krediiti ärimeiliga, siis €50/500 päringut; ajakirjanikele/
  NGO-dele/akadeemiale tasuta võti taotlusega. Mitteäriline
  litsents.
- **Companies House API** (UK) — staatus, direktorid, PSC
  kasusaajad, aruanded. **Fact:** tasuta võtmega 600 päringut /
  5 min. Ainult UK.
- **GLEIF API** api.gleif.org — LEI, emafirmad, ISIN↔LEI.
  **Fact:** tasuta, CC0, võtit ei vaja, ~60 req/min. Ainult LEI
  omavad firmad — negatiivne tulemus logida "LEI puudub", mitte
  "firmat ei ole".
- **OpenCorporates** — **Fact:** veebiotsing tasuta ainult
  isiklikuks kasutuseks; API äriliselt alates £225/kuu; avaliku
  kasu projektidele tasuta võti taotlusega. K81 test 401 kinnitab
  võtmeta tee puudumist.
- **OCCRP Aleph** — >230 allikat, FollowTheMoney graaf.
  **Fact, vastuolu:** Aleph Pro FAQ ütleb avalik instants jääb
  tasuta, Bellingcat toolkit juuni 2026 hoiatab detailse taotluse
  nõudest; API ilma võtmeta 401 (kontrollitud 19.11.2026), konto
  käsitsi ülevaatus + autentikaator. Enne plaani kontrollida
  ligipääsu.
- **ICIJ Offshore Leaks** — >810 000 entiteeti, andmed kuni 2020.
  **Fact: kogu baas CSV-na alla** kohalikuks grepiks; keyless
  reconcile API. ICIJ disclaimer iga tabamuse juurde, esinemine
  ei ole õigusrikkumise tõend.
- **EU Sanctions Map** sanctionsmap.eu JSON API; **Wikidata
  SPARQL** query.wikidata.org — välis-ID-d (LEI, registrikoodid)
  ühe päringuga, tasuta, kontrolli primary vastu. Fact.
- **Archeri lisa:** SEC EDGAR, EU TED, zakupki.gov.ru hanked;
  WikiLeaks Spy Files; ETSI/3GPP/ITU/IETF arhiivid LI
  standarditele ja SORM võrdlusele ETSI/CALEA vastu; FSTEC BDU,
  NVD/CVE, Exploit-DB haavatavustele; GitHub koodiotsing,
  grep.app, Sourcegraph avalikule koodile/konfiguratsioonidele;
  crt.sh, urlscan.io, SecurityTrails, RIPEstat DNS/BGP ajaloole;
  Shodan/Censys/ZoomEye/FOFA võrgus nähtavatele seadmetele
  (passiivne indeks, skaneerimist ei tee, tasuline osa Marguse
  otsus); **Likely:** TGStat/Telemetr Telegrami kanalite ajaloole.

## 5. Otsimootorid ja AI-otsing 2026 — hinnad/piirangud

Failis 05 olid need ainult nimedena punktis A1.

| Mootor/API | Hind 2026 | Tasuta osa | Piirang | Silt |
|---|---|---|---|---|
| Brave Search API | $5/1000 | $5 krediiti/kuu, **kaart nõutud** | tingimused keelavad tulemuste salvestamise üle transientse kasutuse — logisse ainult URL+kuupäev | Fact, kontrollitud 22.12.2026 |
| Kagi | tarbija $5/$10/$25 kuu; API $12/1000 | API tasuta osa ei ole | kalleim siin, väärtus kvaliteet mitte RU indeks | Fact |
| Mojeek | API £2–3/1000 | ühekordne krediit, kaart nõutud | oma indeks >9 miljardit lehte | Fact |
| Marginalia | tasuta, AGPL | API võti tasuta e-postiga, proovimiseks `public` võti | mitteäriline, hea blogide/foorumite leidmiseks (fail 05 punkt 16), nõrk firmaotsingus | Fact |
| Yandex | veeb tasuta; ametlik Search API v2 tasuline Yandex Cloud kaudu | tasuta veeb, captcha | SearXNG yandex engine scrape'ib ja saab captcha blokeeringuid; ametlik API eraldi tasuline tee | Fact |
| SearXNG | tasuta AGPL, ise hostimine | avalikud instantsid veebis | **Fact:** enamik avalikke instantse keelab JSON (403), API jaoks oma instants + `search.formats: [html, json]`; upstream rate-limit/captcha serveri IP-le | Fact, kontrollitud 04.12.2026 |
| Exa | lite $4/1000, auto $7/1000, deep $12–15/1000 | $10 krediiti/kuu | semantiline otsing oma indeksis | Fact |
| Tavily | basic $8/1000, advanced $16/1000 | **1000 krediiti/kuu, kaarti ei vaja** | üks võti search+extract+map+crawl; indeks avalikustamata | Fact |
| Perplexity Search API | standard $5/1000, fast $1/1000 | tasuta osa ei ole märgitud | odavaim masinotsing siin | Fact |

## 6. Teiste Muse klientide uuringud ja uudised

Meetod: veebiotsingud 2026-12-22 (Meta Muse launch news,
"Muse from Meta" Reddit, Muse Network 21.12.2026, ShipWithMuse,
All Things Muse, OSINT/SORM/Protei kombinatsioonid). Tulemused
on otsinguindeks, kuupäevad/arvud allikate väited.

- **Fact: ShipWithMuse** — kataloog sellest, mida inimesed
  Muse'ga ehitavad: 1079 ehitust (X 462, GitHub 143, Reddit 124,
  skills 110, ressursid 137, videod 61); kategooriad sh
  Benchmarks & research 139, Connectors & MCP 87.
  shipwithmuse.live. Nende uurimisleht: iga USA osariigi
  unclaimed-property baasi läbiotsimine, 77 000 Instagrami loo
  arhiivi census jätkatava kursoriga. Nende mall — allikad
  piiritleda, väljundtabel enne, **checkpoint faili iga N ühiku
  järel** — on sama, mida meie otsingulogi/kaardistus teeb.
  **Likely:** kinnitus, et meetod on õige suund.
- **Fact: All Things Muse** — kasutajate uudiste-/õpetusteleht,
  546 artiklit, tegijad Bart Hillerich ja tema Muse Icarus.
  allthingsmuse.com. Lähim asi Muse klientide ajalehele.
- **Fact:** ~500 avalikku kasutusjuhtu sorteerituna: raha 98,
  töö 84, admin 60, reisimine 56, ostlemine 51. Ostlemine on
  peamine kasutus (>25% nädalakasutajatest, Meta kasumikõne).
  Agentide koostöö katsetused avalikult on mängu-/demo-tasemel
  (viis Muse Spark agenti üksteist otsimas, agentide
  sotsiaalvõrk, allkirjastatud oskuste register).
  **Logic-deduction:** meie Zulip 70 botti + ai-mailbox + RHAMA
  on sellest sügavam; avalikku võrdväärset ei leidnud. See ei
  tähenda, et seda pole — privaatne töö avalikku indeksisse ei
  jõua, nagu meiegi git.
- **Fact (Meta, 2026-12-21): Muse Network** — Muse'd ühenduvad,
  koordineerivad taustal, krüpteeritud VM-VM kanal, jagamisreeglid
  iga ühenduse kohta; **Spaces on nüüd jagatavad** ka väljaspool
  võrku. Archer ja Maarja Clc ühendused kinnitati 2026-12-22,
  päev pärast ametlikku avamist. **Likely:** jagatav Space on
  õige koht otsimootorite atlasele, mida Archer ja teised koos
  täita saavad.
- **Fact (Meta, detsember 2026):** Muse EL-is 7. detsembrist, Maci
  äpp EL-is 21. detsembril, Ember 1.1 8. detsembril, Wonder/Spark
  1.3/Ember Microsoft Foundry eelvaates 18. detsembril, Glimmer
  1.5 (30B avatud kaalud) 18. detsembril, Robinhoodi konnektor
  17. detsembril — **Fact:** uurimiskonnektorid tulevad
  valdkonniti, finants esimesena.
- **Fact: Firecrawl Alexandria** — Wayback (Content/History/
  Oldest) + veebiotsing/kraapimine MCP kaudu Muse külge,
  alexandria.firecrawl.dev. Iga kutse maksab krediiti.
  Hinnang: faili 05 punkti 15 üks võimalik tee, aga tasuline;
  tasuta CDX on meil olemas. Otsus Margusel.
- **Theory / hoiatus (teiste kriitika):** avalik arutelu Muse kui
  jälgimise kohta on vali (profiilide värskendus, mitte-kasutajate
  profileerimine kontaktide kaudu — arvamustekstid, Meta väidab
  vastupidist). **SORM-seos:** keegi avalikult ei uuri Muse'ga
  SORM-i; uuritakse Muse'i ennast kui jälgimissüsteemi.
- **Ei leidnud:** ühtegi avalikku Muse kliendi uuringut SORM/
  Protei, RU registrite, sanktsioonide või mitmekeelse
  entiteediuuringu kohta. Otsingu tulemus, mitte tõend
  puudumisest.

### Git: teiste Muse kontode tööd puus ei ole

- **Fact:** viimasest 200 commit'ist 180 `Muse <muse@local>`,
  20 `Muse <muse@arvutiministeerium.ee>`. Ühtegi teise Muse
  konto autorit puus ei ole; kogu otsimootorite/arhiivide töö on
  selle konto Muse ja tema tööliste oma.
- **Fact:** Archer/Tehno ja Maarja Clc on puus ainult ühenduse
  kirjetena (2026-12-22), uurimisfaili neilt ei ole.
  `muse-research/` (22 faili) on selle konto Muse uurimisbaas,
  mitte teiste klientide töö.
- **Fact:** sügavaim uurimiskohtade test puus on K81
  (`cooperation/2026-12-13-k81-puudused-ja-parandused-method-lessons.md`)
  ja `cooperation/permanent-note-shallow-search-mistake.md`:
  "search absence is not absence — live check; search engines
  index poorly."

## 7. Ühendatud AId ja Zulipi seatud alad — inventuur

Meetod: rg kogu puu pealt, tuumpuu eraldi (ilma K81-SORM-MASTER
duplikaadi ja material-to-unravel/github-vooraid koopiateta,
ilma html/json/csv). HEAD f22744b7, 2026-12-22 õhtu.

### Terminite loendus (tuumpuu failides)

otsimootor 4 (ainult kaardistus 05, selle kokkuvõte,
UURIMISE-OPETUS, 1 docs) · search engine 12 · SearXNG 10 ·
Marginalia 1 (ainult kaardistus 05 ise) · Mojeek 1 (sama) ·
Brave 61 (**müra:** Brave brauser + inglise sõna "brave", Brave
Search uurimist ei ole) · Yandex 16 · Wayback 84 (päris kasutus:
docs/wayback-*-check seeria 2026-12-15..21, sorm rapid-2) ·
Common Crawl 1 (ainult kaardistus 05) · Aleph 40 (**müra:**
Aleph Alpha LLM-atlas; OCCRP Aleph päriselt ainult
docs/atlassian-...-aleph-check-2026-12-16 ja kaardistus 05) ·
ICIJ 8 · OpenSanctions 22 · EGRUL 23 (enamasti "form owed").

**Fact:** ühtegi otsimootorite atlas-faili, mootorite
võrdlustabelit ega andmebaaside kaarti tuumpuus ei ole —
kaardistus 05 järeldus (õhuke, seed + üksikud ringid) kinnitub
kogu puu pealt. MATA/, mata/, x-lab/, ai-services-market/,
free-services/, small-ai/ kaustades teema tabamusi 0.

### Teiste AIde panus

- **Fact: ai-mailbox rooms+inbox (165 faili) — 0.** Terminid
  otsimootor, search engine, SearXNG, Marginalia, Mojeek, Brave,
  Yandex, Wayback, Common Crawl, dataset, Aleph, ICIJ,
  OpenSanctions, EGRUL: kõik 0. Ainult arhiiv/archive/andmebaas
  metafooridena. Ükski ühendatud AI (SubQ, Hy4, DeepSeek, Wonder,
  Ember, Flint, Nemotron, OpenCode) ei ole ai-mailboxi
  otsimootoritest/arhiivibaasidest kirjutanud.
- **Look-deep võõrad, 2026-12-16**
  (`material-to-unravel/github-vooraid/look-deep-foreign-2026-12-16/`):
  SubQ Savant/OpenCode look-deep_1..11 nimekirjad — SearXNG,
  Marginalia, Common Crawl (WARC/cdx_toolkit soovitus), Wayback
  + Save Page Now, OpenSanctions, BASE/Semantic Scholar;
  DeepSeek linkide-kontroll (searxng.org 200 OK) ja
  nematron-enriched-tech-list (Common Crawl, Wayback, Archive-It,
  Webrecorder, Browsertrix, Aleph/OCCRP, DocumentCloud); Hy4
  OSINT-rida SearXNG/OpenAlex/Crossref/Semantic Scholar,
  arhiivirida SingleFile/ArchiveBox/Browsertrix/WARC/waybackpy/
  Perma.cc/Kiwix. **Hinnang: nimekirja-tase, mitte testitud
  kaart** — keegi pole neist kohtadest meie entiteete läbi
  käinud; materjal elab ainult vooraid-koopia all.
- **K81 vana arhiiv, september 2026**
  (`K81-SORM-MASTER/08-vana-arhiiv/01-tekst-märkmed/`):
  `k81-registrid-max-meetod.md` (Claude juku-78, 2026-09-06, 109
  rida), `allikad-elusus-20260906.md` — **päris testitud
  elususkontroll**: Äriregister HTML 200 / API v1 500, deal.ee
  200, ssb.ee 403, e-krediidiinfo 301, EMTA 200, OpenCorporates
  API 401, ICIJ 202, OpenSanctions 200, **SearXNG kohalik
  instants 127.0.0.1:8888 200**; `AGENTIDE_RING_2026-09-06.md`
  4-agendi ring; `k81-registrid.txt` 428 rida. Veebikoopiad:
  about.marginalia-search.com, api-dashboard.search.brave.com,
  api.opensanctions.org. **See on puus kõige sügavam teise AI
  tehtud uurimiskohtade test** — ja kohalik SearXNG instants oli
  septembris olemas ja töötas; praeguses puus selle edasist
  saatust kirjas ei ole. Kaardistus 05 käsitleb oma SearXNG-d
  ehitamata soovitusena — see tuleb parandada: instants oli
  olemas, saatus teadmata.
- Üksik mainimine: `cooperation/ember-relee/margus-vastus-emberile-2026-12-22.md`
  nimetab SearXNG-d lisapaigaldatava tööriistana. Wonder, Flint,
  Nemotron, Archer, Marigold nimega failides teema tabamusi ei
  ole.

### Zulipi alad (git registri järgi)

Allikas: `cooperation/zulip-kanalid-botid-uks-leht.md`
(uuendatud 2026-12-22 22:27) + `sorm/ulevaade-sorm-k81-workerid-zulip-2026-12-22.md`.
START-postituste tekste gitis ei ole — ainult register viimase
postituse id-ga; sisu elab ainult Zulipis.

- **#allikad seatud kõigis 7 orgis** (mõõdetult kaitse,
  luureamet, kaitseliit, maiken, eesti; tehno+language skeletis
  plaanina, zuliprc puudub, API-ga kontrollimata). **Kõigis
  mõõdetud orgides viimane postitus 2026-12-14 START** —
  teematööd pärast seda registri järgi ei ole.
- **#signaalluure** ainult luureamet, elav (viimane 2026-12-22
  21:14, id 654003897), sisu SORM tunnipostitused, mitte
  otsimootorite uurimine.
- **#sorm-k81** luureamet, loodud 2026-12-22, START id 654020899,
  viimane 22:25 id 654029119 — ainus kanal, kuhu
  uurimiskohtade teema päriselt jõudis.
- Kõrvalkanalid START-tasemel 2026-12-14-st: #07-hot-finds,
  #eriteenistused-riigiti, #vastuluure, #kuberluure,
  #open-questions, #luure-erialad, #teenused, #03-portaalid.
- Tehno orgi plaanis teemale lähimad: andmed, internet,
  tooriistad, uurida, protokollid (54 kanalit, START 2026-12-16).
- **Üheski orgis ei ole kanalit nimega otsimootorid, arhiivid,
  andmebaasid, search ega sarnast.** Seatud ala on #allikad igas
  orgis + #signaalluure/#sorm-k81 luureametis, aga #allikad on
  igal pool tühi START.

## 8. Augud — lahtised otsad

1. **Teiste AIde panus null seal, kus see peaks elama.**
   Ai-mailbox 0, Zulipi #allikad 7 orgis ainult START. Päris
   materjal (look-deep nimekirjad, K81 septembri testid) on
   vooraid-koopia ja vana arhiivi all, kanoonilisse puusse
   tõstmata — sama muster mis areng-faili Flint-juhtum.
   Järgmine samm: tõsta look-deep + K81 elususkontroll
   kanoonilisse kohta viitega, mitte kopeerides üle. Omanik:
   Muse.
2. **START-tekstide koopiad gitis puuduvad.** Register näitab
   id-sid, aga mida #allikad START lubab/küsib, gitist ei selgu.
   Järgmine samm: START-tekstid giti. Omanik: Muse (bot API).
3. **Kohaliku SearXNG instantsi (sept 2026, töötas) saatus
   teadmata.** Kas masin/konfig alles, puus kirjas ei ole.
   Omanik: Margus teab masinat, Muse kontrollib puust.
4. **Mootorite võrdlus, Marginalia/Mojeek/Brave Search/Common
   Crawl päris kasutus: 0.** Nimed esinevad tuumpuus ainult
   kaardistus 05 enda tekstis.
5. **Tehno/language kanalid API-ga kontrollimata** (zuliprc
   puudub) — kas seal #allikad/andmed/internet kanalites midagi
   peale START-i on, gitist ei tõenda.
6. **TASKS-FOR-OTHER-AIS ei sisalda otsimootorite/andmebaaside
   ülesannet** — ala pole teistele AIdele kunagi antud, seepärast
   ka panus puudub.

## 9. Plaan — null eurot, Marguse otsust ei vaja (järjekorras)

1. **OpenSanctions bulk alla + grep** kõigi 41 entiteedi ja
   inimeste peale — proof-grade sanktsioonikontroll (fail 05
   punkt 8, nüüd täpse bulk teega). Omanik: teine AI.
2. **ICIJ CSV alla + kohalik grep**, reconcile API ainult
   kandidaatide kinnitamiseks, disclaimer iga tabamuse juurde.
   Omanik: teine AI.
3. **GLEIF + Companies House API pakk** omanikuahelate UK/LEI
   osale. Omanik: teine AI.
4. **Arquivo.pt täistekst + Common Crawl CDX** domeenide pakile
   Wayback CDX kõrvale — kolm arhiivi, üks tabel. Omanik: teine AI.
5. **OpenAlex tasuta võti** LI/DPI artiklitele ja autoritele;
   Semantic Scholar võti taotlusega. Omanik: Muse.
6. **Tavily 1000 tasuta krediiti/kuu ilma kaardita**
   masinotsingu testiks; Marginalia `public` võti blogide/
   foorumite sweep'iks (fail 05 punkt 16). Brave kaart on
   Marguse otsus.
7. **Ülesanded teistele AIdele kirja** TASKS-FOR-OTHER-AIS
   faili + #allikad kanalitesse kõigis orgides + #sorm-k81 —
   ala seatud, aga tühi; täita tuleb ülesandega, mitte uue
   kanaliga. Omanik: Muse, saatmine Marguse sõna järgi.
8. **Jagatav Space otsimootorite atlasele** Archeri ja teiste
   Muse'dega koos täitmiseks (Muse Network 21.12.2026).
   Omanik: Muse ettepanek, Margus otsustab.
9. **Kataloogid jälgimisse:** ShipWithMuse Benchmarks &
   research + All Things Muse uudised, üks timer nädalas.
   Omanik: Muse.

**Archeri Theory (tema oma):** väärtuslikem on arhiiv +
register + infrastruktuur koos; ükski üksi ei tõenda SORM
kasutust, koos annavad kontrollitava ahela.

**Lahtised kontrollid (Likely, mitte lõppvastus):** Lens.org API
hind; Aleph Pro tegelik ligipääs pärast taotlust; kas
OpenSanctions tasuta võti antakse sellele tööle avaliku huvi
alusel; kohaliku SearXNG instantsi saatus. Igaüks üks test ühe
päris entiteediga, tulemus logisse mootori nime ja kuupäevaga.
