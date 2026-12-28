# Pakk 442 — vaikimisi värav otsustab: Uni-Merge 0.8B, Blood Browser ja GitHubi push-kaitse

Kuupäev: 2026-12-27 14:42 EET. Järjekorra teema 13: uued
mudelid uudistest. Uut baasmudelit 27.12 uudistes ei ole:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, Sage-NCP, ETA-RL-27B, Cale, Proteo-R2,
MultiVerse, Agent-Venus, RSIBench ja KVBits on juba
kaetud, Grok 4.8 ikka ilmumata. Katmata kolm asja
jagavad üht kuju: vaikimisi seis otsustab tulemuse enne,
kui mudel või kasutaja midagi teeb. Uni-Merge 0.8B
baas saab vaikimisi mõtlemisprotokolliga nulli, sest ta
ei lõpeta; Blood Browser annab agendile brauseri ilma
Chromiumita, aga vaikimisi ilma turvaauditita ja oma
nimega; GitHub blokeerib Anthropicu OAuth saladused
vaikimisi ainult siis, kui push-kaitse on sisse
lülitatud.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Uni-Merge 0.8B: null ei ole teadmise, vaid lõpetamise skoor

| Väli | Sisu |
|---|---|
| Nimi | Uni-Merge-Qwen3.5-0.8B-DomainMix-16in1, inclusionAI, üles laetud 24.12.2026 |
| Firma / riik | inclusionAI, Ant Groupi avatud lähtekoodi organisatsioon, Hiina |
| Tüüp | multimodaalne merge-mudel, pilt ja tekst sisse, tekst välja |
| Arhitektuur | Qwen3.5-0.8B baas, 16 spetsialisti (10 üldist + 6 vertikaalset) ModuleFit meetodil, ümbertreeninguta |
| Parameetrid | 873 438 784 checkpointis, neist 20 452 864 MTP tensorites; BF16 fail 1,75 GB |
| Kontekst | 262 144 tokenit ühe kajastuse järgi, vLLM näites 20 480 |
| Juurdepääs | Apache 2.0, kõik 16 vanemat Apache 2.0, üks vanem eraisiku kontolt |
| Äpid | kohalik CPU/GPU jooks Transformers ja vLLM kaudu, kogukonna GGUF |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** tootja kaardil tõuseb Common-8 keskmine
43,54 pealt 54,09 peale, +10,55 punkti seitsmel
benchmarkil, säilimine 123,81 protsenti ja spetsialistide
neelamine 91,73 protsenti 13 benchmarkil, tootja
mõõtmisel. Suurimad read on MMLU 3,9 pealt 52,8 peale
ja GSM8K 0,0 pealt 49,0 peale, mõlemad +49,0 punkti,
MATH-500 0,0 pealt 30,6 peale. Kaart ise ütleb põhjuse:
vaikimisi mõtlemisprotokolliga Qwen3.5-0.8B baas jääb
mõtlemisbenchmarkidel tsüklisse ega sulge mõtlemist,
merge taastab normaalse lõpetamise. Seega mõõdab osa
+49,0 punktist lõpetamise parandust, mitte uut teadmist.
Sõltumatu CPU jooks 25.12 mõõtis ahne dekodeerimise
18,5–19,1 tokenit sekundis 8 vCPU peal ja tippmälu
2,0–2,3 GB; teine sõltumatu jooks Q4_K_M GGUF-iga
mõõtis 6,69 tokenit sekundis Neoverse-N1 CPU peal
3 lõimega, fail 0,51 GB. Esimene jooks leidis ka, et
repos puudub generation_config.json, nii et Transformers
peatub ainult lõputokenil.

**Teooria, vaikimisi värav:** siin on värav lõpetamine.
Baas ei ole GSM8K peal nulli väärt teadmises, vaid
protokolli vaikimisi seisus, ja merge võidab esmalt
värava, alles siis sisu. See on sama kuju mis pakis 438
jagatud osa juures, ainult nimetaja on protokoll: kui
baasi rida on 0,0 lõpetamise pärast, ei saa +49,0
punkti lugeda võimekuse kasvuks ilma protokolli
väljata. Register vajab iga merge-skoori kõrvale
baasi protokolli välja: kas baas lõpetas, millise
mõtlemisprotokolliga mõõdeti ja kas generation_config
on repos olemas. Eesti keel on 16 spetsialisti seas
nimetamata; prantsuse, aafrika keeled ja tai OCR on
sees, eesti mitte. Järjekorda 1441.

## 2. Blood Browser: agendi brauser ilma Chromiumita, vaikimisi ilma auditita

| Väli | Sisu |
|---|---|
| Nimi | Blood Browser, context-dot-dev, repo avalik 25.12.2026, v0.1.6 27.12 |
| Firma / riik | Context.dev, riik kajastustes nimetamata |
| Tüüp | headless brauser agendile ja kraapimisele, mitte keelemudel |
| Arhitektuur | nullist Blood keeles, HTML, CSS, paigutus, tekst, maalimine ja JavaScript oma mootoris, Chromiumit sees ei ole |
| Skaala | üks 26 MB fail, Chromiumi headless install 273 MB |
| Juurdepääs | MIT, Linux x64 ja Arm64, Apple silicon Mac, Windows ainult WSL või Docker |
| Äpid | Playwright, Puppeteer, Selenium ja MCP server Claude Code, Codex ja Cursori jaoks |
| Staatus | elus ja noor, turvaaudit tegemata, eesti keel nimetamata |

**Fakt:** tegija mõõtmisel kraapis Blood Browser 933
lehekülge 29 MB mäluga ja 3,8 sekundiga, headless
Chromium 1 011 MB ja 14,5 sekundiga; arvutusena 34,9
korda vähem mälu ja 3,8 korda kiirem sellel komplektil,
fail arvutusena 10,5 korda väiksem. Repo kogus kahe
päevaga üle 2 000 tähe, ühes loenduses 2 628 tähte ja
+2 501 uut tähte alates 26.12. Piirid on tegija enda
nimekirjas: heli ja video ei mängi, botte blokeerivad
saidid blokeerivad ka seda, sest brauser annab oma nime
ega peida ennast, väga rasked veebirakendused võivad
olla aeglased, Windowsi versiooni ei ole ja turvaauditit
ei ole tehtud, TLS kood kaasa arvatud. Sõltumatut
kordusmõõtmist kajastustes ei ole.

**Teooria, vaikimisi värav:** siin on värav identiteet
ja usaldus. Väike fail ja MCP liides lasevad agendil
brauseri kohe käivitada, aga vaikimisi seis on oma nimi
ilma peitmiseta ja auditeerimata mootor masinas, kus
võivad olla saladused. Kiiruse arv 34,9 korda on
tegija komplekti oma; kasu otsustab see, kas saidid
lasevad selle nimega brauseri sisse ja kas kasutaja
julgeb selle oma masinas käivitada. Register vajab iga
agendi tööriista kõrvale vaikimisi identiteedi ja
auditi välja koos platvormi piiridega. Eesti saitide
katse, näiteks riigiportaal ja eesti käändevormidega
vorm, on mõõtmata. Järjekorda 1442.

## 3. GitHubi push-kaitse: Anthropicu OAuth blokeeritakse ainult sisselülitatud värava taga

| Väli | Sisu |
|---|---|
| Nimi | GitHub secret scanning detektorid, changelog 26.12.2026 |
| Firma / riik | GitHub, Microsoft, USA |
| Tüüp | saladuste tuvastus ja push-blokeerimine, mitte mudel |
| Skaala | 6 uut saladuse tüüpi 4 pakkujalt, neist 3 Anthropicu OAuth tüüpi |
| Juurdepääs | avalikes repodes tasuta, organisatsiooni privaatsetes repodes GitHub Secret Protection tellimusega |
| Äpid | iga repo, kuhu agent või inimene koodi pushib |
| Staatus | elus 26.12, eesti keel ei puutu asjasse |

**Fakt:** GitHub lisas 26.12 detektorid Anthropicu
OAuth tokenitele ja kliendisaladustele, Baseteni API
võtmetele, LogicMonitori SCIM tokenitele ja Stone
Pagamentos võtmetele. Push-kaitse vaikimisi
blokeerimise nimekirja läksid ainult kolm Anthropicu
tüüpi: anthropic_oauth_access_token,
anthropic_oauth_refresh_token ja
anthropic_oauth_client_secret, arvutusena 3 kuuest ehk
50,0 protsenti uutest tüüpidest. Tingimus on changelogis
selge: blokeerimine töötab siis, kui push-kaitse on
sisse lülitatud; uuendus ei lülita seda sisse repos, kus
see oli väljas. Üks 27.12 loendus GitHubi mustrite
failist leidis 8 Anthropicu kirjet ja kõik 8 on
push-kaitsega, aga OAuth tüüpidel kehtivuse kontrolli
ei ole; Google Gemini ja Baseteni võtmed saavad
hoiatuse, aga push-kaitset mitte. Kasutaja taseme
push-kaitse on GitHub.com peal vaikimisi sees ja
peatab saladuste pushi avalikesse repodesse, repo
taseme kaitse on vaikimisi väljas. Push-kaitse toetab
ainult uusimaid tokenivorme, mida tuvastus kindlalt
tunneb.

**Teooria, vaikimisi värav:** siin on värav lüliti.
Pealkiri ütleb, et Anthropicu OAuth blokeeritakse
vaikimisi, aga vaikimisi tähendab nimekirja, mitte
lülitit: repo tasemel väljas olev kaitse annab ainult
hoiatuse pärast pushi. Agendi ajastul, kus Claude
Code ja teised tööriistad kirjutavad koodi masinates,
kus OAuth token on sisse logitud, otsustab repo
lüliti seis, kas saladus jõuab üldse kaugreponi.
Register vajab iga kaitseväite kõrvale lüliti välja:
millisel tasemel kaitse on sees, kas kehtivust
kontrollitakse ja milliseid tokenivorme tuntakse.
Eesti nurk on praktiline: iga Marguse repo puhul on
küsimus sama lüliti seis, mitte detektori olemasolu.
Järjekorda 1443.

## Kokkuvõte ja loendus

**Teooria:** vaikimisi värav otsustab kolmes kohas:
Uni-Merge 0.8B baasi null on lõpetamise protokolli
vaikimisi seis ja +49,0 punkti GSM8K peal mõõdab
esmalt värava parandust, Blood Browseri 26 MB ja MCP
värav on lahti aga identiteet on oma nimega ja audit
tegemata, GitHubi Anthropicu blokeerimine on
vaikimisi nimekirjas aga repo lüliti on vaikimisi
väljas. Ühine küsimus on sama mis pakis 441 peidetud
asja juures, ainult enne skoori: mis on vaikimisi
seadistatud ja kes selle muutis. Register vajab iga
skoori ja kaitseväite kõrvale vaikimisi seisu välja
koos lüliti omanikuga.

Loendusmeetod: katmata asjad selles pakis, igaüks üks
rida, seis 2026-12-27 14:42 EET. Katmata 3, uut
baasmudelit 0/3, kaalud või kood avalikud 2/3
(Uni-Merge Apache 2.0, Blood Browser MIT), arvulisi
skoore või mõõtmisi 3/3, sõltumatu mõõtmine 1/3
(Uni-Merge CPU jooks), eesti keel nimetatud 0/3,
järjekorda 1441-1444. Uudised: Ling-3.3-flash, Hy4.1
Flash, Dory 2.0, LLM-jp-4.2, Neutrino-2, Sage-NCP,
ETA-RL-27B, Cale, Proteo-R2, MultiVerse, Agent-Venus,
RSIBench ja KVBits juba kaetud, Grok 4.8 ikka
ilmumata.

## Allikad

- Uni-Merge 0.8B kaart kogukonna GGUF repos, arXiv
  2612.38977 viitega:
  https://huggingface.co/prithivMLmods/Uni-Merge-Qwen3.5-0.8B-DomainMix-16in1-GGUF
- Uni-Merge 0.8B parameetrite ja vanemate kontroll
  25.12:
  https://github.com/QuaanNguyen/q.it/issues/164
- Uni-Merge 0.8B sõltumatu CPU jooks 25.12:
  https://aimodels.blog/run-uni-merge-qwen3-5-0-8b-locally-cpu-transformers/
- Uni-Merge 0.8B Q4_K_M CPU mõõtmine:
  https://localmodelwatch.tsuchitsuchi.com/en/2026/12/25/uni-merge-qwen3-5-0-8b-domainmix-16in1-2/
- Blood Browser repo ja tegija mõõtmised:
  https://github.com/context-dot-dev/blood-browser
- Blood Browser projektileht:
  https://bloodbrowser.context.dev/
- GitHubi changelog 26.12 detektorite kohta:
  https://blog.github.com/changelog/2026-12-26-secret-scanning-adds-anthropic-and-baseten-detectors/
- GitHubi mustrite loendus 27.12, 8 Anthropicu kirjet:
  https://janemernai.com/en/news/github-push-protection-anthropic-oauth-tokens/
- Push-kaitse tingimuse kajastus 27.12:
  https://www.upinel.com/2026/12/27/github-push-protection-anthropic-oauth-tokens-december-2026/
