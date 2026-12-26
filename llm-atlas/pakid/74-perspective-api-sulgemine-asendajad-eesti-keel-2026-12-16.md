# Pakk 74 — Perspective API sulgemine: kes võtab üle, eesti keel

Kuupäev: 2026-12-16 03:27 EET. Järjekorra teema 53 (pakist 22).
Küsimus: Perspective API suletakse 31.12.2026. Kes mõõdab edasi
uudisteportaalide kommentaaride toksilisust, millised avatud asendajad
on olemas ja kas eesti keel on kuskil sees?

## 1. Mis kaob

**Fakt:** Perspective API (Google Jigsaw, alates 2017) lõpetas uute
taotluste ja kvooditõstmiste vastuvõtu veebruaris 2026, teenus töötab
31.12.2026 ja pärast seda enam mitte. Google migratsiooniabi ei anna.
Põhjendus tootja sõnul: AI võimekus on edasi arenenud, eraldi tööriista
järele on vähem nõudlust, Jigsaw sihib uusi väljakutseid.

**Fakt:** See ei olnud väike tööriist. Jigsaw enda teatel üle 1000
partneri, 18 keelt, peaaegu kaks miljardit päringut päevas; 2021
teatel 500 miljonit päringut päevas. Loendusmeetod: tootja enda arvud,
mitte sõltumatu mõõtmine — kaks arvu (500M 2021, ~2B hiljem) ei ole
sama meetodiga võrreldavad, suund on kasv.

**Fakt:** Kasutajad olid just uudisteportaalid: New York Times
(Moderator tööriist, kommentaarium avanes kolm korda rohkematele
artiklitele), Wall Street Journal, Vox Media Coral platvorm, OpenWeb,
El País, Le Monde, Cofina (inimmodereerimise vajadus langes 60
protsenti, tootja teade). Coral Talk vaikimisi lävi 0,8: üle läve
kommentaar hoiatab autorit enne postitamist, ikka üle läve läheb
moderaatori järjekorda.

**Fakt:** Ka teadus kaotab mõõdiku. 2026. aasta ülevaade loendas 241
paberit, mis Perspective'i kasutasid või uurisid: 83 hindasid seda
baasjoonena, 50 mõõtsid sellega diskursust, 29 filtreerisid
eelt treeningandmeid, 61 hindasid LLM väljundit. Autorid avaldavad
Perspective'i skoorid 5,9 miljoni tekstikatke kohta 77 andmestikust,
et instrument jääks pärast sulgemist uuritavaks.

**Teooria:** Sulgemine on mõõdiku, mitte ainult teenuse surm. Kui sama
tööriist filtreeris treeningandmeid ja hindas neist treenitud mudeleid,
siis tema vead kinnistusid mõlemal pool. Asendaja valik otsustab, mis
loeb järgmise kümne aasta jooksul "toksiliseks" — see on definitsiooni
otsus, mitte ainult tehniline vahetus.

## 2. Asendajad: kolm teed

Loendusmeetod: allpool on kandidaadid, mis leiti 16.12.2026 otsinguga
nime, kaardi või hinnakirjaga. See ei ole kõigi müüjate loendus.

### Tee A: avatud kaalud, ise majutatud

| Mudel | Firma / tegija | Riik | Parameetrid | Litsents | Keeled hinnatud | Eesti |
|---|---|---|---|---|---|---|
| Smaug-Toxicity-Perspective | Abacus.AI | USA | 308M | Apache 2.0 | 21 + Hinglish | ei |
| Horizon-Labs multilingual-toxicity-base | Horizon-Labs | teadmata | 308M | Apache 2.0 | 34 nimetatud | ei |
| Horizon-Labs multilingual-toxicity-small | Horizon-Labs | teadmata | 141M | Apache 2.0 | sama pere | ei |
| Detoxify multilingual (XLM-R base) | Unitary | UK/USA | 278M | Apache 2.0 | 7 | ei |
| TextDetox XLM-R large v2 | TextDetox (PAN/CLEF) | rahvusvaheline | 560M | OpenRAIL++ | 15 | ei |

**Fakt:** Smaug-Toxicity-Perspective on otsene järeltulija kujult:
samad seitse atribuuti (TOXICITY, SEVERE_TOXICITY, IDENTITY_ATTACK,
INSULT, PROFANITY, THREAT, SEXUALLY_EXPLICIT), sama JSON server,
koodis vahetub ainult URL. Baas mmBERT-base (Johns Hopkins CLSP,
ModernBERT encoder, 307,5M), õpetaja XLM-R-large 560M samadel
andmetel, treeningus ka Perspective'i enda avaldatud skoorid.

**Fakt:** Tootja mõõtmisel (Horizon-Labs avaldatud benchmarki kood ja
read, Smaug kordusjooks): TextDetox 15 keele ROC AUC 89,0 versus
Horizon base 85,4 ja Detoxify multilingual 67,8; F1 lävel 0,5 on
65,2 versus 43,3 ja 35,2. Perspective'i lävel 0,8 hoiab Smaug
inglise keeles 94,6 protsenti Perspective'i lipudest, Horizon base
17,7 protsenti. Kiirus: 22 ms kommentaar 4 CPU lõime peal 8-bitise
ONNX-iga, umbes 2200 kommentaari sekundis ühel H100-l, tootja arvud.

**Fakt:** Ka väike encoder võidab guard-LLM-i selles töös: Qwen3Guard-
Gen-8B on 27 korda suurem, AUC 84,6 versus Smaug 88,4, ja liputab
38,8 protsenti puhtaid kommentaare versus 8,1 protsenti (sama
benchmark, tootja jooks). Paki 22 teooria kinnitub: maht läheb
encoderi juurde, poliitika vaidlused guard-LLM-i juurde.

**Fakt:** Horizon-Labs base treeniti Civil Comments 518 854 inglise
kommentaaril pluss Qwen3.8-27B tõlked 390 862 kommentaarist 33
keelde, umbes 12 000 keele kohta. Keeled: en, de, fr, es, pt, it, nl,
pl, ru, uk, cs, ro, sv, da, fi, hu, el, tr, ar, he, fa, hi, bn, ur,
zh, ja, ko, vi, th, id, sw, am, tt. Eesti keelt nimekirjas ei ole,
soome, rootsi ja taani on. ONNX CPU ja brauseri jaoks kaasas.

### Tee B: kinnine API, tasuta või tasuline

| Teenus | Firma | Hind | Kuju |
|---|---|---|---|
| OpenAI omni-moderation-latest | OpenAI, USA | 0 USD | tekst + pilt, 13 kategooriat, fikseeritud poliitika |
| Azure AI Content Safety | Microsoft, USA | 0,375 USD / 1000 tekstikirjet, 5000 tasuta kuus | raskusaste kategooria kohta, kirje kuni 1000 märki |
| Hive / Deploy text moderation | Deploy (endine Hive), USA | 0,50 USD / 1000 päringut | tekst, pilt 3,00 USD / 1000 |
| Stream AI Moderation | Stream, USA | lepinguline | tekst/pilt/video/heli, tootja väitel 50+ keelt |
| Supervisor | Supervisor | 13,99 GBP kuus krediidipakett | 16 silti, otsus koos kontekstiga |

Hinnad: müüjate hinnakirjad, loetud 2026. aasta novembri-detsembri
ülevaadetes, lugemiskuupäev 16.12.2026. Üks miljon lühikest
tekstikontrolli kuus maksab seega OpenAI juures 0, Azure juures umbes
375-380, Hive juures 500 USD. Perspective maksis 0 ja maksab edasi
migratsiooniga.

**Teooria:** Tasuta kinnine API kordab sama riski: OpenAI moderatsioon
on täna tasuta nagu Perspective oli, ja selle lõpp oleks sama kujuga
sündmus. Avatud kaalud + ise majutus on ainus tee, kus mõõdiku
versiooni saab kinni naelutada (commiti räsi) ja aastaid hiljem sama
skoori taastoota.

### Tee C: sõnaloend

**Fakt:** Sõnaloend ei asenda klassifikaatorit: ta leiab roppuse, aga
mitte viisakalt sõnastatud ähvardust ega identiteedirünnakut ilma
roppuseta. Migratsioonijuhendid soovitavad seda ainult esimese
kihina. Atlase jaoks: sõnaloend on reegel, mitte keelemudel.

## 3. Eesti keel: auk igal pool

**Fakt:** Ükski ülal loendatud asendaja ei nimeta eesti keelt
hinnatud keelte seas. Loendus: 5 avatud mudelit, 0 eesti keelega
hinnatud; Perspective'i enda 17-18 keele seas eesti keelt samuti ei
olnud (ar, zh, cs, nl, en, fr, de, hi, id, it, ja, ko, pl, pt, ru,
es, sv). Eesti portaal ei kaota seega teenust, mida tal kunagi
ametlikult ei olnud — ta kaotab võimaluse, et keegi teine selle
eest ära teeb.

**Fakt:** Baas on siiski olemas. mmBERT treeniti 3T tokenil 1833
keeles, faasid 60, 110, 1833 keelt; väikesed keeled lisati
lagunemisfaasis 100B tokeniga. **Tõenäoline:** eesti keel on 1833
seas (FineWeb2 ja Wikipedia katvus), aga atlase loetud allikad
keelte nimekirja rida-realt ei kinnita — see on kontroll järjekorda,
mitte fakt.

**Fakt:** Eesti kommentaarifiltreerimist on varem tehtud: EMBEDDIA
projekt (Horizon 2020, lõppraport 31.10.2021, partner TEXTA) ehitas
ristkeelseid kommentaarifiltreid uudismeedia jaoks ja eraldi mudeli
eesti keelele, mBERT baasil. See on viis aastat vana töö; kas sellest
elab täna avalik mudel või teenus, otsing 16.12 ei näidanud.

**Teooria:** Eesti tee on sama mis pakkides 12 ja 37: kohandus
võidab mitmekeelsuse üksi. Smaug või Horizon base (Apache 2.0,
mmBERT) + eesti kommentaaride märgendatud valim + lävi oma
portaali poliitika järgi annaks esimese mõõdetud eesti toksilisuse
skoori. Takistus ei ole mudel ega arvutus (22 ms CPU peal), vaid
märgendatud eesti andmed ja otsus, mis loeb toksiliseks eesti
keeles — definitsioon, mida ükski välismaine silt ei anna.

## 4. Mõõtmise protokoll eesti keelele (ettepanek)

1. Valim: 2000 eesti kommentaari, pool liputatud inimmoderaatori
   poolt, pool läbinud; kaks märgendajat, lahkarvamus eraldi rida.
2. Kandidaadid: Smaug, Horizon base, Detoxify multilingual,
   TextDetox v2, OpenAI moderatsioon API kaudu, EMBEDDIA mudel kui
   leitav. Kõik samadel ridadel.
3. Mõõdikud: ROC AUC, F1 lävedel 0,5 ja 0,8, puhaste liputamise
   osakaal, kategooriad eraldi (solvang, ähvardus, identiteet).
4. Eraldi plokid: vene-eesti segakeel, inglise-eesti segakeel,
   iroonia ja tsitaat (uudise tsitaat ei ole autori toksilisus).
5. Tulemus registrisse koos mudeli commiti räsiga ja lävega.

## 5. Uudiste kontroll

**Fakt:** 16.12.2026 uudiste aknas uut lipulaeva ei ilmunud; eelmiste
päevade mudelid (Gemini Decision 2, Nemotron 3.5 Decision, Lyria 4,
DeepSeek V4.1-Flash-1214 Blackbox Arena) on juba järjekorras.
Uus nimi changelogis: ReaSyn v3 (16.12, lihtsustatud autoregressiivne
versioon ilma Edit Flow mudelita) — kaart järjekorda.

## Kuumad leiud

1. **Fakt:** Perspective API (2017-2026, üle 1000 partneri, 18 keelt,
   tootja teatel peaaegu 2B päringut päevas) suletakse 31.12.2026
   ilma migratsiooniabita. NYT, WSJ, Coral ja OpenWeb kaotavad
   vaikimisi mõõdiku korraga.
2. **Fakt:** Otsene avatud järeltulija on olemas: Smaug-Toxicity-
   Perspective 308M Apache 2.0, samad 7 atribuuti ja JSON, lävel 0,8
   hoiab 94,6 protsenti Perspective'i inglise lipudest, 22 ms CPU
   peal. Koodis vahetub URL, lävi vajab uuesti häälestamist (liputab
   1,2-1,9 korda rohkem).
3. **Fakt:** Eesti keel on auk igal pool: 5 avatud asendajat, 0 eesti
   keelega hinnatud; Horizon base 34 keele seas on fi, sv, da, aga
   mitte et. mmBERT baas 1833 keelt on tõenäoline kandja, eesti
   rida kinnitamata.
4. **Fakt:** Hind pärast tasuta ajastut: 1M tekstikontrolli kuus on
   OpenAI juures 0, Azure juures umbes 375, Hive juures 500 USD;
   ise majutatud encoderi marginaalhind on CPU aeg. Tasuta kinnine
   API kordab Perspective'i riski.
5. **Teooria:** Sulgemine on definitsiooni, mitte ainult teenuse surm:
   241 paberit, treeningandmete filter ja hindaja olid sama tööriist.
   Kes valib asendaja, valib järgmise kümnendi toksilisuse mõiste;
   eesti keele jaoks seda otsust ei ole keegi teinud, EMBEDDIA 2021
   töö on viimane avalik jälg.

## Allikad

- Perspective sulgemine ja migratsioon: https://getstream.io/blog/perspective-api-alternative/
- Perspective sulgemise juhend: https://supervisor.gg/blog/perspective-api-migration-guide
- Asendajate võrdlus: https://api.market/blog/tidydata/profanity-filter/perspective-api-alternatives
- Sulgemise ülevaade: https://coastweb.dev/posts/perspective-api-shutting-down-january-1
- Jigsaw partnerid ja maht: https://jigsaw.google/our-work/supporting-online-conversations/
- 500M päringut päevas 2021: https://www.prnewswire.com/news-releases/googles-jigsaw-announces-toxicity-reducing-api-perspective-is-processing-500m-requests-daily-301223600.html
- Bye Bye Perspective, 241 paberit: https://arxiv.org/html/2604.25580
- Smaug-Toxicity-Perspective kaart: https://huggingface.co/abacusai/Toxicity-Lens
- Horizon-Labs multilingual-toxicity-base: https://huggingface.co/Horizon-Labs/multilingual-toxicity-base
- Detoxify: https://pypi.org/project/detoxify/
- TextDetox v2: https://huggingface.co/textdetox/xlmr-large-toxicity-classifier-v2
- mmBERT paber: https://arxiv.org/html/2509.06888
- Coral Talk lävi 0,8: https://legacy.docs.coralproject.net/talk/toxic-comments/
- Hinnad 2026 lõpp: https://cms.llms.blog/free-to-3-per-1-000-the-four-price-lanes-of-ai-content-moderation-in-late-2026/
- EMBEDDIA eesti kommentaarifilter: http://embeddia.eu/wp-content/uploads/EMBEDDIA-D36-FinalCrosslingualCommentFiltering-T32-submitted.pdf
- Uudiste kontroll 16.12: https://tpsreport.news/changelog
