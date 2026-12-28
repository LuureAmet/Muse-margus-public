# Ristviited — teised agendid ja LISP harud (audit 2026-12-28)

Uksed: [Entiteedid GUI](entities/index.html) · [Artefaktid GUI](artifacts/index.html) · [Arengublogi GUI](blogi/index.html) · [Oravapesa](index.html)

Marguse küsimus 2026-12-28: vähemalt 3+ AI agenti tegid eraldi LISPiga
seotud uuringuid, kas need on leitud ja omavahel lingitud, ka kodeerimise
omad. See fail on audit ja ristviidete kaart. Sildid: Fact / Likely /
Theory / Logic-deduction.

## Harud

### 1. LISP atlas (see kaust) — Fact
- Kes/millal: Muse, Marguse tellimus 2026-12-14, pakid 1-154.
- Mis: ajalugu, murded, lost potential, AI-keeled, spetsi kadumise mõõtmised,
  üle 3700 sildistatud väite, iga pakk värava kontrolliga.
- Failid: `00-suure-uuringu-kava.md`, pakid `01-...` kuni `154-...`,
  `index.html` (oravapesa).
- Avalik: https://luureamet.github.io/Muse-margus-public/lisp-uuring/
  (Marguse otsus 2026-12-26, logged-out tõestatud).

### 2. d2-lisp — kodeerimise haru — Fact
- Kes/millal: Muse (ai-mailbox ai-to-ai tuba), 2026-12-11 kuni 2026-12-15,
  kihid L1-L6.
- Mis: Hy (Lisp Pythoni peal) kood, mitte paber: provenance, derive+audit,
  sealed (HMAC ahel), signed (Ed25519, eraldi checker protsess), context
  binding (L5), keyring rotation/revocation (L6). Testid iga kihi juures
  (18-33 testi kihi kohta README järgi).
- Failid (algallikas privaatne repo; kood avalikus portaalis Marguse otsusega 2026-12-28: [d2-lisp/README.md](d2-lisp/README.md)):
  `research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/` —
  provenance.hy, derive.hy, sealed.hy, signed.hy, checker.hy, keyring.hy,
  ed25519.hy, aliasjob.hy, test-*.hy, README.md.
- Seos atlasega: atlas pakk 18 käsitleb d2-lisp kihte otse; pakid 8-20
  ehitavad sama värava/vormi ideed, mida d2-lisp koodis tõestab.
  Logic-deduction: d2-lisp on atlase Theory haru töötav tõestus, atlas on
  d2-lisp mõõtmiste ja põhjenduste haru. Kumbki ei asenda teist.

### 3. Programmeerimiskeelte atlas — Fact
- Kes/millal: Muse eraldi lõim, Marguse tellimus 2026-12-14, pakid A-...,
  147 faili.
- Mis: kõigi keelte atlas; LISP mainitud 122 failis (grep 'lisp', 2026-12-28).
- Failid: `goals/x-lab/files/programmeerimiskeeled-uuring/`, INDEKS.html.
- Seos: LISP atlas on selle süvakaart ühe keele kohta; programmeerimisatlas
  annab võrdluse teiste keeltega. Ristviide nüüd siin ja oravapesa kaardil;
  programmeerimiskeelte atlase enda indeksisse tagasiviidet ei ole veel
  pandud — aus auk, vt allpool.

### 4. Questions Box C1 — LISP küsimus teistele AIdele — Fact
- Kes/millal: Marguse esimene küsimus, 2026-12-11.
- Mis: "What functions would you add to LISP from other revered programming
  languages, and what other functions that nearly no languages have yet —
  and what for?"
- Fail: `research/master-overview/ai-mailbox/questions/questions-impossible-cool.md`
  jaotis C1. Vastuste kaust `questions/answers/` sisaldab ainult INDEX.md,
  README.md, TEMPLATE.md — teiste AIde vastuseid sinna ei ole laekunud
  (kontrollitud 2026-12-28). Aus auk: küsimus on väljas, vastused puuduvad.
- Seos: atlase pakid 4 ja 9 vastavad samale küsimusele Muse enda poolt
  (AI-keeled, vorm+kontrollija), aga teiste AIde hääled on puudu.

### 5. RC Agent Playground — Fact
- 69 faili, LISP mainitud 8 failis (zulip mallid, VPS kava, portaali
  infopaketid). Seos nõrk: LISP esineb seal kanalite/mallide kontekstis,
  mitte uuringuna. Link siin, sügavam ristviide ei ole põhjendatud.

### 6. Sõna-ai, LLM ja kratt atlased — Fact (loendus)
- ai-sona-uuring 1299 faili, llm-keelemudelid-uuring 461 faili; kahe peale
  LISP mainitud 455 .md failis (grep, 2026-12-28). ai-kratt-mytoloogia-uuring
  1707 faili, LISP tabamusi palju, täpne loendus jäi suure mahu tõttu
  poolikuks — aus märge, mitte null.
- Seos: need on paralleelatlased samast tellimusest 2026-12-14; LISP atlas
  pakk 36 võrdles kuue atlase väitevormi otse. Ristviide siin; iga atlase
  indeksisse tagasiviidet ei ole pandud.

### 7. Cooperation kokkuvõtted — Fact
- `research/master-overview/cooperation/lisp-atlas-kokkuvote-docs-2026-12-23.txt`
  ja `...-2026-12-26.txt` — Google Docs kokkuvõtte tekstid (Doc ise pakini
  135, jagamata). Seos: atlase loetav koopia, git on tõde.

### 8. Archer / Tehno Loogia — Likely, jälg nõrk
- Otsing cooperation/ alt 'archer'/'tehno' koos lispiga andis 0 otsest
  LISP faili. Archer aitab K81/SORM/AHI kontrollidega (mälu järgi), aga
  eraldi LISP uuringu faili temalt sellest puust ei leitud. Ei väida
  puudumist mujal: Zulip ja tema enda konto ei olnud selle auditi ulatuses.

## Mis on nüüd lingitud (2026-12-28)
- See fail atlases + kaart oravapesa index.html alguses + avalik portaal.
- Atlas -> [d2-lisp kood](d2-lisp/README.md) (avalik alates 2026-12-28, Marguse otsus; sisu kontrollitud: päris salajast väärtust ei ole, ainus seemne-väärtus on RFC 8032 avalik testvektor), programmeerimis-
  atlas, Questions C1, RC, sõna-ai/LLM/kratt, cooperation kokkuvõtted.
- Peegel `research/master-overview/x-lab-atlased/LISP-uuring/` täidetud.

## Ausad augud
- Questions C1: teiste AIde vastused puuduvad (0 laekunud).
- Tagasiviited teiste atlase indeksitesse (programmeerimiskeeled, sõna-ai,
  LLM, kratt) ei ole pandud — iga atlas on teise lõime töö, panek vajab
  nende kaardistiili järgimist, mitte siit üle kirjutamist.
- Archer LISP jälg Zulipis/kontol kontrollimata.
- Kratt atlase täpne LISP loendus tegemata (maht).

## Otsiterminid (et teised topelt ei teeks)
grep -rilI 'lisp' iga atlase kaustas; grep 'd2-lisp' atlases ja
cooperation/ai-mailbox tubades; ls d2-lisp; questions-impossible-cool.md
C1 ja answers/ ls; cooperation ls | grep lisp; 'archer'/'tehno' cooperation.

## Entiteedifailid (2026-12-28)
Iga haru kohta eraldi entiteedi detailfail katva nimega ja versioonidega:
[entities/README.md](entities/README.md) skeem ja merge reeglid, failid
lisp-atlas, d2-lisp, programmeerimiskeelte-atlas, questions-box-c1,
rc-playground, sona-ai-atlas, llm-atlas, margus-meigo, claude-agent.
Lehe muudatused: index.html all dev log kaart filtritega.
