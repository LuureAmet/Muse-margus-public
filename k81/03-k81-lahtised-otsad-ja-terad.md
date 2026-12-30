# 03 — K81 (Kopli tn 81): lahtised otsad, terad, kaudne/praht

Kaardistus 2026-12-22 õhtu, deep worker 3/4. Reeglid:
`sorm/kaardistus-2026-12-22/README.md` — midagi ei kustutata, põhifaile
ei muudeta, Fact/Likely/Theory/Logic-deduction täpselt, K81 vanade
iteratsioonide isikuandmeid (isikukoodid, telefonid, pangakontod) üle
ei kopeerita. Iga kirje: mis, kus, miks lahti, järgmine samm, kes saab.

Allikad loetud täies mahus: `docs/k81-review-2026-12-13.md` (429 rida),
`docs/what-k81-new-data-gave-us-2026-12-13.md` (72),
`entities/places/kopli-tn-81.md` (186),
`sorm/protei-entities/side-docs/2026-12-13-k81-*.md` (4 faili: negatiivne
test, SORM_findings inventuur, claim-check stage 6, duplikaatide kaart
stage 7). `docs/k81-subnotes.md` (2 498 rida) sirviud: pea + stage 1–8
read + saba; sisuline osa on esimesed ~46 rida, ülejäänu on 613
post-chain verification kordust (vt kiht 3, P-10).

Seis lühidalt — **Fact:** K81 = Tallinn Kopli tn 81 korteriühistu
(80297043, asutatud 28.10.2009) ja sama hoone võrgustik; Protei Europa
OÜ (14162440) registreeritud aadress Kopli tn 81-11, letterhead 11/12.
**Fact: PROTEI EUROPA OÜ registreeritud aadress e-äriregistris on Kopli tn 81-11, Tallinn, sama aadress asutamisest 02.12.2016 kuni kehtiva kirjeni (allikas: https://ariregister.rik.ee/est/company/14162440). Aadress tõestab ainult juriidilist aadressi, mitte tegevust ega seadmeid; sisuline tegevus aadressil ja SORM pakkumine Eestis on avalikult tõestamata (Theory).** Varasem test 2026-09-06 otsis sisulist seost kahel viisil ja ei leidnud seda; juriidiline aadress on registrifakt.
Originaalpakk ~140 MB on remote-only privaatses GitHubis
`material-to-unravel/extra-about-k81/` (K81 57 faili/48 MB, post_nr23
757 faili/113 MB, SORM_findings 668 faili/60,8 MB, õed porotei/, iran/);
kohalikus puus seda kausta ei ole.

---

## Kiht 1 — Lahtised otsad

### L-1. Ühikute 11/12 omanik — AINULT MARGUSE ID-SAMM
- Mis: kes omab korteriomandeid 11 (kinnistu 24404201) ja 12
  (24404301) — täpselt Protei Europa aadressiühikud; kes sai üüri,
  kas omanik kattub KÜ/Bekkeri inimestega.
- Kus: `docs/k81-review-2026-12-13.md` §1, §8.1, §12;
  `entities/places/kopli-tn-81.md` Open questions + stage 3 addendum
  (ühikute numbrid katastri väljavõttest, omanikunimesid failis EI ole
  — negatiivne tõend).
- Miks lahti: kinnistusraamat vajab ID-autentimist; üüri suhe ei
  paistaks ei grepist ega veebiotsingust välja (side-doc negatiivne
  test, Skeptical perspektiiv).
- Järgmine samm: kinnistusraamatu väljavõte objektidele 24404201 ja
  24404301. **Kes: ainult Margus** (ID-auth). See on ainus samm, mis
  võib K81↔Protei nulljäreldust muuta. Kui omanik on tavaline
  üürileandja ilma seosteta, on soovitus K81 teema negatiivse
  tulemusega sulgeda (review §8.6) — otsus Marguse.

### L-2. Post_nr23o_SORM.txt lugemine (43 336 B, P1)
- Mis: tõenäoliselt varajane (sep 2026) SORM kokkuvõte post_nr23
  juures; sisu ei ole keegi meie poolel veel lugenud.
- Kus: review §6 P1 rida, §8.3, §12; subnotes stage 1 järjekord
  punkt 4 ("read/compare later, not a chain stage").
- Miks lahti: chain'i plaanist jäi välja, pärast chain'i keegi ei
  võtnud ette (subnotes 613 verification'it kordavad seda lahtisena).
- Järgmine samm: loe tekst remote'ist, võrdle `sorm/sorm-data.md`-ga,
  kirjuta side-doc: mis on uut, mis kordub, iga väide Fact/Likely/
  Theory + allikas. **Kes: Muse / teine AI, ilma Marguseta.**

### L-3. SORM_findings P1 väikesed sünteesitekstid lugemata
- Mis: 668 failist ~545 on veebikoopiad (pointer-only), aga väikesed
  tekstikaustad on kandidaadid: `read.me.txt` + `00_ULESANNE/ULESANNE.md`,
  `findings_per_model_cross_tested.txt`, `40_kokkuvotted/AI_JATKUFAIL*`
  + `VALVUR.md`, `60_jagamine/` briefingud (PROTEI_POLIITILINE_BRIEFING,
  PROTEI_LOPPUJATLUS, PROTEI_LÕPPKOKKUVÕTE, KORRELATSIOON_subfinder),
  `90_tooriistad/OSINT_TOORIISTAD_2026-09-05.md`, `lisakokkuvote/` md-d,
  ET kokkuvõtted (`korvalinfo_estonian_summary.md`,
  `the_search_for_estonian_summary.md`).
- Kus: side-doc `2026-12-13-k81-sorm-findings-inventory.md` P1 nimekiri
  punktid 1–7 (nimed/suurused, sisu kontrollimata).
- Miks lahti: inventuur tehti nimede/suuruste pealt, sisu ei loetud;
  **Likely:** see on septembri mitmemudeli SORM/Protei jooks, meie
  detsembri `sorm/` eelkäija — ilma lugemata ei tea, mida me kordame.
- Järgmine samm: loe P1 järjekorras (ULESANNE + AI_JATKUFAIL + VALVUR
  esimesena — need ütlevad, mida järgmine AI pidi jätkama), iga väide
  märgistatult, võrdlus sorm-data-ga. Skripte arhiivist EI käivita.
  **Kes: Muse / teine AI.**

### L-4. Bekkeri aruanded 2020–2025 kokkuvõte + aadress/juhatus ametlikult
- Mis: BEKKERI KINNISVARA OÜ (14940876) 6 väikest aruande-PDF-i
  (~13 KB tk) remote'is; kas käive kasvas Protei Europa aktiivsel
  perioodil (2016–2024) ja langes koos sellega. Korrelatsioon ei ole
  tõend, ajatelg on odav (review §8.4).
- Kus: review §6 P2, §8.4; claim-check stage 6 claim 3: aadress
  81-34 (aggregaator firmaotsing.ee) vs 81-59 (ametlikud esitatud
  aruanded 2021–2023) = **UNVERIFIED, ära vali**; juhatus tõendatud
  ainult Iljas Magdejev, Bratslavskiy Bekkeri juhatuses tõendamata;
  2023 käive 42 703 € (ametliku aruande koopia).
- Järgmine samm: (a) aruannete kokkuvõte aastate kaupa side-doc'ina;
  (b) värske ametlik äriregistri kaart — praegune aadress + juhatus,
  portaal + vaatamise kuupäev kirja (§11 reegel). **Kes: Muse / teine
  AI** (avalik register, ID-authi ei vaja; kui kaart nõuab login'i,
  märgi ausalt ja jäta Marguse sammuks).

### L-5. KÜ seis täna: järelevalve, trahv, kustutamine, juhatuse kuupäev
- Mis: **Likely** (deep_research lõppiteratsioonid 2026-09-10, meie
  poolt kontrollimata): aruanded esitamata alates 2016 (viimane 2015,
  esitatud 08.07.2016), Tartu Maakohtu registriosakonna järelevalve,
  trahv 200 € 13.04.2026 (asi 10135663/M12), maksuvõlg 0, KMKR puudub,
  töötajaid 0. Kas KÜ pärast trahvi kustutati — teadmata.
- Kus: review §2, §8.5; claim-check claim 1: juhatus alates 07.09.2015
  = **UNVERIFIED Likely** (ssb.ee koopia; iteratsioonid andsid ka
  06.01.2018 / 12.11.2015; ametlik ariregister fetch ebaõnnestus
  2026-12-13, ametlikku väljavõtet failides ei ole).
- Järgmine samm: üks ametlik äriregistri kontroll (80297043): staatus,
  juhatus + alguskuupäev, aruannete seis; portaal + kuupäev kirja,
  tulemus `entities/places/kopli-tn-81.md` addendum'ina (mitte
  ülekirjutus). **Kes: Muse / teine AI.**

### L-6. Katastri elav taaskinnitus
- Mis: maatükk 78408:808:0060, 1 068 m², **Ärimaa 100%** =
  **Likely, strong** (ametliku portaali koopia k81-registrid.txt-s +
  inforegister nõustuvad; elav ky.kataster.ee andis 2026-12-13 ainult
  JS-shelli, andmeridu ei saanud). "Elamumaa 100%" iteratsiooniväide
  on tagasi lükatud.
- Kus: claim-check claim 2; kopli entity stage 3 addendum.
- Järgmine samm: proovi elavat katastripäringut teise marsruudiga
  (avaandmed / maa-ameti teenus), et Likely-strong saaks Fact'iks
  värske kuupäevaga. **Kes: Muse / teine AI.**

### L-7. 113 MB binaaride hoiustamisotsus — MARGUSE OTSUS
- Mis: post_nr23 757 faili/113 MB ainult remote'is, teksti-sync neid
  ei halda; iga K81 failil ≥2 remote koopiat + originaal Files kettal
  (void-mar /mnt/filesp6, INDEX viide). Force-push/kustutus oht,
  clone aeglustub, isiku koondraportid sisaldavad tõenäoliselt
  isikuandmeid — iga uus AI, kes repo saab, saab ka need.
- Kus: review §4.5, §9; duplicate-map stage 7 §2; subnotes pea rida
  "risk marked, decision later".
- Valikud (review §9): (a) jääb nii, INDEX on kaart; (b) eraldi
  arhiiv (Dropbox/400 GB), giti jääb INDEX + tekst. **Kes: otsus
  ainult Margus;** teine AI saab ette valmistada manifesti (fail,
  suurus, hash INDEX-ist) ja koopiate arvu kontrolli ilma midagi
  kustutamata/liigutamata.

### L-8. Õed porotei/ ja iran/ inventuurimata (P2)
- Mis: post_nr23 õed SORM_findings kõrval; porotei nime järgi Protei
  variant-kaust **[unclear sisu]**, iran/ võimalik Citizen Lab Iraani
  liini eelkäija.
- Kus: review §1, §6 P2 read; subnotes stage 1 punkt 4.
- Järgmine samm: ainult nimede/suuruste inventuur nagu stage 5 tegi
  SORM_findings'ile, P1/P2/P3 kandidaadid, sisu ei tõmba. **Kes: Muse /
  teine AI** (remote ligipääs vajalik).

### L-9. sorm_eesti-justpasteit.pdf (1,5 MB) võrdlus (P2)
- Mis: võimalik avalik postitusversioon; kas sama mis Marguse
  POST 2025-04-24 (`sorm/post-2025-04-24-russian-surveillance-source.txt`).
- Kus: review §6 P2. Järgmine samm: tekstiväljavõte + diff meie
  failiga, tulemus side-doc. **Kes: Muse / teine AI.**

### L-10. P2 meetodifailid üle toomata: AGENTIDE_RING, registrid-max-meetod
- Mis: `AGENTIDE_RING_2026-09-06.md` (ajaloo-graaf +
  disambiguatsioon, 4 mudelit) ja `k81-registrid-max-meetod.md`
  (3 registri MAX-meetod, korduvkasutatav iga Eesti firma puhul).
- Kus: review §2 Perspective, §6 P2. MUDELITE_RING ja
  PUUDUSED_JA_PARANDUSED on juba üle toodud (side-doc + cooperation/),
  need kaks mitte.
- Järgmine samm: too üle märgistatud side-doc'ina nagu stage 2/4
  tegid (originaal verbatim + meie sildid eraldi). **Kes: Muse /
  teine AI.**

### L-11. Negatiivse testi augud: transliteratsioon + aadressi-multi-hop
- Mis: (a) **[unclear]** kas sep 2026 grep/SearXNG proovis nimevariante
  (Arkady/Arkadii, Bratslavskiy/Bratclavskii, Iljas/Illias) — originaal
  ei ütle; ühe kirjapildiga grep võib teisest mööda minna. (b) Hermes
  multi-hop käis isikute kaudu, MITTE kinnistu/aadressi kaudu —
  Marguse enda küsimus ("seos sama aadressi teiste hoonete registriga")
  jäi katmata nurk.
- Kus: side-doc negatiivne test, ET/RU perspektiiv + originaali §4.
- Järgmine samm: (a) korda grep SORM_findings tekstide vastu kõigi
  variantidega, tulemus kuupäeva+meetodiga negatiivsete logisse;
  (b) aadressi-põhine kontroll: Kopli tn 81 teised registreeritud
  firmad läbi aegade (ametlik register/aggregaatorid eristatult).
  **Kes: Muse / teine AI.** NB: samade nimede sama test kordamine
  ilma variantideta on keelatud kordus (review §7).

### L-12. Kohtulahendite otsing Kopli kohta — retsept olemas, tulemust ei ole
- Mis: k81-registrid.txt-s on Riigikohtu lahendite otsingu-URL
  (tekst=Kopli, 01.09.1993–01.09.2026) + Marguse märge, et nimesid/
  aadresse tuleb arvata ja vaja oleks scraperit; ühtegi lahendit
  failis ei tsiteerita. E-toimik ja kinnistusraamat on samuti ainult
  marsruudid, mitte tulemused.
- Kus: kopli entity stage 3 addendum, Official portals osa.
- Järgmine samm: avalik lahendite otsing Kopli tn 81 / KÜ kood /
  Bekkeri kood järgi, tulemus (ka null) meetodiga kirja. **Kes: Muse /
  teine AI** (avalik osa; e-toimik sisu = Marguse ID-samm, kui vaja).

### L-13. EMTA tulemused kirja panemata
- Mis: registrid.txt-s on EMTA avalike päringute lehed kaks korda
  täies mahus + EU VIES/TIN/EORI validaatorid — üldine tööriistade
  nimekiri, ühtegi K81 maksu/KMKR tulemust sealt kirja ei pandud.
  "Maksuvõlg 0, KMKR puudub" on deep_research Likely, mitte EMTA
  väljavõte.
- Kus: kopli entity stage 3 addendum; review §2.
- Järgmine samm: avalik maksuvõla/KMKR päring 80297043 ja 14940876
  kohta, portaal + kuupäev. **Kes: Muse / teine AI.**

### L-14. database/k81.db skeem + Storybook märgistus
- Mis: (a) `database/k81.db` 176 128 B + sql/json ekspordid — sees
  müra-isikud (vt P-2), aga skeem võib olla kasulik; (b) Storybook
  isiku/firma koondraportid (PDF/HTML) INDEX-is ilma "isikuandmed,
  ära kopeeri edasi" sildita.
- Kus: review §6 P3, §9 ettepanekud.
- Järgmine samm: (a) ainult skeem (tabelid/veerud, ridu ei loe)
  side-doc'ina; (b) märgistuse ettepanek INDEX-i jaoks — muutmine
  ise on remote fail, **kes: teine AI valmistab ette, Margus/põhiagent
  kinnitab.**

---

## Kiht 2 — Vb oluline (terad)

Väikesed detailid, mis võivad hiljem loeda. Alles märgistatult, ilma
isikukoodideta. Allikas iga tera juures.

- T-1. **Ühikud 10–13 kinnistunumbrid:** 10=24404101, 11=24404201,
  12=24404301, 13=24404401 (katastri väljavõte registrid.txt-s).
  Omaniku küsimus on seega täpselt sõnastatud kahe objektiga.
  (kopli entity stage 3)
- T-2. **Maatükk:** 78408:808:0060, 1 068 m², Ärimaa 100%, katastrisse
  09.01.1997, maksustamishind 314 633 €, eraomand. (registrid.txt
  koopia; Likely-strong, vt L-6)
- T-3. **Juhatuse ajalugu (Likely, ssb.ee koopia):** Alexey Poskachev
  28.10.2009–23.11.2012; Janar Viilver + Merike Lepp
  23.11.2012–21.08.2013; Arp-Mihkel Laht 23.11.2012–07.06.2013;
  Toomas Martin + Andrus Herkül 21.08.2013–07.09.2015; Iljas Magdejev
  + Arkady Bratslavskiy alates 07.09.2015 (kuupäev UNVERIFIED, L-5).
  Ajaloo-graaf praktikas — kustutatud juhatused võivad hiljem
  seoseid anda. (kopli entity stage 3)
- T-4. **Bekkeri tuum:** registreeritud 2020-03-20 (Likely,
  aggregaator), tegevus oma/renditava kinnisvara üür/käitus, 2023
  käive 42 703 € (ametlik aruanne), ainuomanik Iljas Magdejev 100%
  alates 2023-09-01 (aggregaator firmaotsing.ee — kontrollimata),
  üüri/majutus hoones (bekkeriapartments, kopli81rent kontaktid
  märkmetes, siia ei kopeeri). (claim-check claim 3; review §2)
- T-5. **Haldusfirmad:** Ellington Haldus OÜ / Arkaadia Halduse AS
  (K81 märkmed, kontrollimata). Kui hoone haldus kunagi loeb, on
  nimed olemas. (review §1)
- T-6. **Art Merikotka:** ssb/inforegister silt "otsustajate mõjukaim
  äripartner" — **Guess, mitte fakt**, roll tõestamata, kasusaajaks
  mitte merge'ida. Tera on silt ise + claim-lineage muster: silt →
  deep_research "potentsiaalne kasusaaja" → järgmine iteratsioon
  kindlamalt. (review §2, §5)
- T-7. **KÜ rahalised terad (Likely, deep_research lõpp):** riiklikud
  maksud 2026 II kv 56 €; Tallinna Linnavaraameti väikesed laekumised
  2023–2024 (158–2 003 €); töötajaid 0; KMKR puudub (inforegister
  "KMKR number: Puudub"). (review §2; kopli stage 3)
- T-8. **Domeen kopli81.ee:** nimeserveri kirjed tsoonis kustutatud
  18.12.2018 (Likely, allikas failis nimetamata — ära tsiteeri
  registrifaktina). Hoone veebijälg lõppes 2018. (kopli stage 3)
- T-9. **Nimevariandid otsinguks:** Arkady/Arkadii Bratslavskiy/
  Bratclavskii, Iljas/Illias Magdejev, Alexey Poskachev; ametlikes
  aruannetes ILJAS MAGDEJEV. Enne "ei leitud" väidet proovi kõiki
  vorme. (review §5; claim-check ET/RU)
- T-10. **Kolm nulli:** Eesti press Kopli 81/Protei = null (meie
  varasem otsing) + K81 nimed SORM_findings = null + K81 isikud meie
  master-overview's = null (grep 2026-12-13). Negatiivne tõend on
  väärtus; ära tee samade nimedega uuesti. (review §3.2, §5)
- T-11. **Meetodi terad (Fact, kontrollitud):** kaks "✅ Töötab"
  väidet olid valed (OpenCorporates API 401 võti katki; Äriregister
  API v1 500 Cloudflare) ja leiti 30 min curl-testiga; ssb/
  e-krediidiinfo vajavad nime-slugi, mitte ainult reg-koodi; teatmik
  CAPTCHA; muse-spark soovitatud `avaandmed.rik.ee` JSON-fallback
  ei tööta (tühi juur, 302/404, otse kontrollitud). (review §2;
  negatiivne test originaal §2)
- T-12. **Marguse enda registrid.txt on kõige usaldusväärsem kiht:**
  enda kogutud lingid, kataster, kohtulahendite otsingu-URL, enda
  portaalihinnangud (deal.ee "suht vähe infot"). Tuum on ~1/4 faili
  mahust, ülejäänu üldine linkide dump (vt P-6). (review §3.6;
  kopli stage 3 Skeptical)
- T-13. **Stiimulite kaart (Theory/perspektiiv, mitte fakt):** KÜ
  juhatus kattub vähemalt ühe nime osas Bekkeri juhatusega; ühistu
  paberimajandus surnud 10 aastat, 200 € trahv odavam kui
  raamatupidamine, üüriäri elus. Vaikne hoone = mugav registreeritud
  aadress; mugavus ei ole koostöö tõend. (review §5)
- T-14. **SORM_findings kuju:** 668 faili, 26 kausta, nummerdatud
  pipeline 00 ülesanne → 10 veebikoopiad → 20 leiud → 30 ristkontroll
  → 40 kokkuvõtted → 50 vastused → 60 jagamine → 90 tööriistad;
  PDF/DB/pilte ei ole — mass on veebikoopiad + mudelite tekst.
  Suurimad: recordedfuture html 2,3 MB, protei.me jäädvustused
  0,87–2,23 MB, deepwiki 1,55 MB, citizenlab txt 139 KB.
  (inventuuri side-doc)
- T-15. **Hermes ajalooline seis (Likely, sep 2026, mitte praegune):**
  Qwen 3.5:4b kohalik 4× päevas, phi4-mini/gemma3:4b plaanitud,
  multi-hop skriptid loodud 2026-09-06 14:34–14:35. Mudelite ring:
  mimo-v2.5-free ja muse-spark vastasid, kimi-k2.5 nõudis
  makseviisi, nemotron tühi vastus. (negatiivne test originaal §2–3)
- T-16. **Allikabaaside reegel (§11, Marguse tähelepanek):** ametlik
  register vs aggregaator/peegel; iga kuupäeva juurde portaal +
  vaatamise kuupäev; erinevad kuupäevad samal ajal = kontrollimata,
  ära vali meeldivamat; võltsimise võimalus on Theory, mitte fakt
  iga lahknevuse kohta. Kehtib kogu SORM/entities tööle. (review §11)
- T-17. **KÜ aruanded 2010/2013/2014/2015 PDF** remote'is — viimased
  esitatud aruanded, hoone rahaline ajalugu, pointer P3; maatüki
  väljavõte PDF samuti pointer, sisu juba registrid.txt-s.
  (review §6)
- T-18. **Kasusaaja riik "Eesti"** ssb.ee väljal (aggregaatori väli,
  kontrollimata) ja "Ettevõtluskogemuse algus: 12.07.2013"
  aggregaatori väli, mille kohta ei ole selge, kelle oma — ära
  kasuta. Terad alles, et keegi neid faktina ei võtaks.
  (kopli stage 3)

---

## Kiht 3 — Kaudne / praht

Alles märgistatult, ei kustutata. Praht = ei tohi põhitööd läbi
ujutada ega faktina edasi liikuda; väärtus on enamasti AI-vigade ja
meetodi ajalugu.

- P-1. **Fabritseeritud-laadsed isikukoodid:** deep_research 1044
  annab mõlemale juhatuse liikmele järjestikused ilmselgelt
  sünteetilised koodid; 0205/0233/0816/0905 annavad teised väärtused.
  Ühtegi deep_research isikuandmet ei võeta üle ilma registri
  kontrollita. Koode siia ei kopeerita. (review §4.1)
- P-2. **Navigeerimismenüü = "inimesed":** "Ametlikud Teadaanded",
  "Registration Department", "In English", "Google Analytics"
  loetud isikuteks (39–50 "personit"); andmebaasi persons/
  relationships arvud 49/142/159/222 eri iteratsioonides on müra,
  mitte seosed. (review §4.2)
- P-3. **"Seotud ettevõtted" ülepaisutamine:** Magdejevile 17+ ja
  Bratslavskiyle 16+ firmat (sh suured kinnisvara-/kaubandusfirmad,
  Riigi Kinnisvara AS) ilma rollita — aggregaatori võrgustikumüra,
  mitte juhatuse liikmelisus. Mitte merge'ida entities/personas
  failidesse. (review §4.3)
- P-4. **deep_research ×16 kordus:** 3 päevaga 16 iteratsiooni sama
  KÜ profiili, 2338/2339 76% identsed (mõõdetud), varajased
  masinlikult vigases eesti keeles ("KOKPLI", "$(date)" lahti
  kirjutamata, "Tulemuse täpsus: Kõrge" menüü-isikute kõrval).
  Lugemiseks ainult viimased kaks (20260910_0816, _0905); varajased
  on AI-vigade ajalugu, pointer-only. (review §4.4, §4.6;
  duplicate-map §1)
- P-5. **Storybook HTML paisumine:** 8 HTML = 38,3 MB (76% K81
  baitidest), koondraportid 7,9–9,8 MB tk, dubleerivad PDF print-
  versioone samadest isikutest/firmadest. Lugemiseks PDF, HTML
  ainult kui väli on ainult seal. Isikuandmed sees — ära tõmba
  konteksti ega kokkuvõtetesse. (duplicate-map §3; review §6 P3)
- P-6. **Üldised linkide dumpid registrid.txt-s:** EMTA lehed kaks
  korda täies mahus, EU validaatorid, dubleeritud SearXNG ekspordi
  märge — ei ole K81 faktid, ainult tööriistade nimekiri.
  (kopli stage 3)
- P-7. **allikad-elusus ×2:** 20260906 ja 20260909, mõlemad 1 163 B,
  identsed peale kuupäevarea (diff kontrollitud). Lugemiseks
  hilisem; varasem alles tõendina, et sama tulemus kehtis 3 päeva
  hiljem. (duplicate-map §1)
- P-8. **Tühjad/stub failid:** `k81.db` 0 B päris `database/k81.db`
  kõrval; SORM_findings `urls_juurde.txt` 0 B, kaks rbc.ru txt 0 B,
  27 B protei stubid. Tühi ≠ negatiivne tõend; alles ebaõnnestumise
  markeritena. (duplicate-map §4)
- P-9. **Veebikoopiate mass ja kaksikud:** ~545 html+txt paari
  `10_veebikoopiad/` all, `_backup/` koopiad, lisakokkuvote html =
  md kaksik, web.archive.org 154 266 B ×3, KOIK_VASTUSED md+json
  kaksik (216 500 / 224 533 B). Lugemiseks txt/md põhi + INDEKS.tsv,
  ülejäänu pointer. Hashid kontrollimata — "identne" on siin Likely.
  (inventuur P3; duplicate-map §5)
- P-10. **Subnotes verification-loop:** `docs/k81-subnotes.md`
  2 498 reast on sisuline osa stage 1–8 tabel + järjekord (~46
  rida); ülejäänu on **613 post-chain verification kirjet**
  2026-12-13 04:26 – 2026-12-16 20:08, igaüks kordab "kõik 8 etappi
  tehtud, lahti samad 5 asja, pane job pausile". See on tühi loop
  (#miinuskaheksaplus näide), aga alles ajaloo ja lahtiste otste
  kordusloendina — lugemiseks pea + saba piisab. HTML kaksik
  `k81-subnotes.html` sama sisu inimlugemiseks.
- P-11. **Üle-uuritud, enam ei tasu (review §7):** KÜ põhiprofiil
  (16 iteratsiooni küll, uuesti ainult registrimuutuse korral);
  tööriistade elusus 2× sama tulemus; samade nimede grep/SearXNG
  (null, korda ainult uute nimedega/variantidega L-11); Storybook
  täisteksti uuesti lugemine.
- P-12. **Vananenud plaanid/seisud:** Hermes mudeliplaanid ja
  multi-hop skriptide loomise aeg (T-15) on sep 2026 ajalugu, mitte
  praegune seis; "Temporary Muse mark in material-to-unravel/"
  subnotes reas — eemaldada, kui kausta rutiin küps (staatus
  kontrollimata 2026-12-22).

---

## Mida teine AI saab koduselt ilma Marguseta ette võtta

Täpsed ülesanded, järjekorras. Üldised reeglid kõigile: midagi ei
kustuta, põhifaile ei ülekirjuta (addendum/side-doc), Fact/Likely/
Theory/Logic-deduction täpselt, iga väite juurde portaal/allikas +
vaatamise kuupäev, ametlik register vs aggregaator lahus (§11),
K81 isikuandmeid vanadest iteratsioonidest üle ei kopeeri, arhiivi
skripte ei käivita. Tulemus postita Luure Zulip #sorm-k81 topicusse
k81 või lahtised-otsad, fail giti enne postitust.

1. **Post_nr23o_SORM.txt loe ja võrdle** (L-2): remote
   `material-to-unravel/extra-about-k81/post_nr23/Post_nr23o_SORM.txt`
   (43 336 B) → side-doc `sorm/protei-entities/side-docs/` alla:
   uued väited vs `sorm/sorm-data.md` kordused, märgistatult.
2. **SORM_findings P1 loe** (L-3): järjekord ULESANNE → AI_JATKUFAIL
   + puudujäägid → VALVUR → cross_tested → 60_jagamine briefingud →
   OSINT_TOORIISTAD → lisakokkuvote md → ET kokkuvõtted. Väljund:
   side-doc "mis septembris juba tehti, mida detsember kordab, mis
   on päriselt uus", iga väide sildiga. Veebikoopiaid ära tõmba.
3. **Ametlikud registrikontrollid ühe ringiga** (L-4b, L-5, L-13):
   äriregister 80297043 (staatus, juhatus+kuupäev, aruanded) ja
   14940876 (aadress 81-34 vs 81-59 lahendus, juhatus), EMTA
   maksuvõlg/KMKR mõlemale. Väljund: claim-check 2 side-doc +
   kopli entity addendum. Kui ametlik leht annab JS-shelli/login'i,
   kirjuta meetod ja mis otsimata jäi — tühi ei ole negatiivne.
4. **Bekkeri aruannete ajatelg** (L-4a): 2020–2025 PDF-id remote'ist,
   käive/kasum aastate kaupa tabelina side-doc'i, kõrvuta Protei
   Europa käibe ajateljega meie sorm materjalist; korrelatsioon
   märgi Theory'ks, mitte tõendiks.
5. **Negatiivse testi variantide kordus** (L-11a): grep
   SORM_findings tekstide vastu nimevariantidega (T-9) + Bekkeri/
   Merikotka variandid; tulemus (ka null) kuupäeva+meetodiga kirja,
   et keegi kolmandat korda sama ei teeks.
6. **Aadressi-multi-hop** (L-11b): Kopli tn 81 teised registreeritud
   firmad läbi aegade, ametlik vs aggregaator eristatult; kas mõni
   kattub Protei/Bekkeri/KÜ inimestega. Väljund side-doc.
7. **porotei/ + iran/ inventuur** (L-8): ainult nimed/suurused,
   P1/P2/P3 nagu stage 5 formaat. Sisu ei tõmba.
8. **justpasteit PDF võrdlus** (L-9) ja **P2 meetodifailide
   ületõomine** (L-10): AGENTIDE_RING + registrid-max-meetod
   märgistatud side-doc'idena.
9. **Kohtulahendite avalik otsing** (L-12): Kopli tn 81 / 80297043 /
   14940876, tulemus meetodiga kirja ka nullina.
10. **Katastri elav kinnitus teise marsruudiga** (L-6) ja
    **k81.db skeem** (L-14a, ridu ei loe).

Ainult Marguse sammud, ära proovi AI-na asendada: **L-1 ühikute
11/12 omanik (ID-auth)** ja **L-7 113 MB binaaride otsus**.
Nende ettevalmistus (objektinumbrid T-1, manifest) on juba olemas.

---
Footer: deep worker 3/4, 2026-12-22 õhtu. Allikad ülal loetletud;
subnotes sirviud pea/stage-read/saba + grep loendused (613
verification kirjet). Põhifaile ei muudetud, midagi ei kustutatud,
isikuandmeid üle ei kopeeritud. Git commit põhiagendi teha.
