# Pakk 187 — Gemini Decision 1 ja Strands Decider v2 kaardid algallikatest

Valmis 2026-12-19 15:27 EET run. Järjekorra teema 116 (pakist 36).
Uudiste kontroll: 19.12 pealkirjad (Gemini Helium, GPT-Live-1.2,
Muse Glimmer 1.5, Anthropicu võimekuslagi, INTELLECT-4) on pakkides
161–184 kaetud; uut katmata keelemudelit ei ilmunud. Anthropicu
Rattle on programmeerimiskeel, kuulub teise atlasesse, siin ei korda.

Otsustusmudel ei kirjuta teksti. Ta loeb oleku (dokument, pilet,
agendi jälg) ja kinnise küsimuse ning tagastab iga lubatud vastuse
tõenäosuse ühe forward pass'iga. See pakk paneb kõrvuti klassi kaks
poolust: Google kinnise API ja AWS avatud kaalud.

## Kaardid

| Väli | Gemini Decision 1 | Strands Decider v2 |
|---|---|---|
| Firma/labor | Google DeepMind, USA | AWS Strands Labs, USA |
| Release | 11.11.2026 | 23.11.2026 |
| Tüüp | otsustusmudel, multimodaalne sisend | otsustusmudelite perekond, tekst+pilt+video |
| Parameetrid | avaldamata | 5 suurust: E2B, E4B, 12B, 26B-A4B, 31B |
| Kontekst | kuni 262 144 tokenit jagatud sisendit | kaardil eraldi nimetamata |
| Juurdepääs | kinnine API, 0,10 USD / 1M sisendtokenit, väljund 0 | Apache 2.0 kaalud Hugging Face'is, kood GitHubis, ise hostida |
| Küsimusetüübid | noul (jah/ei), choice 2–255, score 2–255 astet | choice 2–255, noul, score 2–10 astet |
| Küsimusi päringu kohta | kuni 1000 ühe jagatud sisendi peal | olek kodeeritakse korra, iga küsimus eraldi |
| Äpid/kasutus | YouTube kvaliteedisignaal, Shopping pakkumised, Gemini Notebook ruuter (tulemas) | Amazoni sisemine piletisüsteem, Strands agendid |
| Staatus | elus, aga Decision 2 (15.12) on juba peal | elus, Bedrockis veel ei ole |
| Silt | Fakt | Fakt |

## Faktid

**Fakt:** Gemini Decision 1 ilmus 11.11.2026 Decisions API taga.
Hind 0,10 USD 1M sisendtokeni kohta, väljund tasuta, sest väljundit
ei genereerita. Jagatud sisend arveldatakse päringu kohta ühe korra,
kuni 1000 küsimust sama sisendi peal. Arvutusena maksab
1000-tokenine otsus 0,0001 USD ja 100 küsimust sama 10 000-tokenise
dokumendi peal maksab sisendi eest sama mis üks küsimus, ainult
küsimuste enda tokenid lisanduvad.

**Fakt:** Decision 1 eluiga tipmudelina oli 34 päeva. Decision 2
ilmus 15.12, sama hind, AA Decision Index 79 ehk 13 punkti üle
Decision 1 arvutusliku 66, viivitus 120–170 ms Decision 1
150–250 ms vastu (Google arvud). Google ütleb, et esimese kuu
jooksul skooriti API kaudu üle 30 miljardi otsuse. Loendusmeetod:
tootja enda loendus, otsuse definitsioon avaldamata — kas üks
küsimus on üks otsus, ei ole öeldud.

**Fakt:** Strands Decider v2 on viis Gemma 4 instruct-baasi peale
LoRA-ga ühendatud checkpointi Apache 2.0 all: E2B (2,3B efektiivne),
E4B (4,5B), 12B, 26B-A4B MoE ja 31B dense. v1 oli seitse nädalat
varem, Qwen3.5-2B pluss neli Gemma 4 suurust. v2 muutused:
pointer-head asendati 255-rea tokeni readout'iga, kausaalne
tähelepanu prefix-bidirektsionaalsega (olek kodeeritakse korra,
varajased detailid loetakse hilisema konteksti valguses), LoRA
rank 16 pealt 64 peale, treeningandmed 136 000 näite pealt
17,48 miljoni peale — arvutusena 128,5x rohkem näiteid ühe epohhi
jooksul. Kalibreerimistemperatuur on checkpointi sisse küpsetatud.

**Fakt:** AWS enda tabelis keskmistab 31B kuuel avalikul
tekstibenchmarkil 82,1, v1 suurim 70,0 ja Gemini Decision 1 79,4.
Kalibreerimisviga ECE langes v1 0,062 pealt 0,027 peale, aga
Gemini Decision 1 ECE 0,025 on ikka klassi madalaim. 31B kaotab
kolmel kuuest benchmarkist: Perplexity Decider v1.3 võidab
PubMedQA ja When2Call, vLLM Semantic Router d3-ultra
New Yorkeri karikatuuritestis. Decision Index AWS maatriksis:
E2B 57,1 kuni 31B 71,5. See ei ole sama skaala mis AA indeks
(Decision 1 arvutuslik 66, Decision 2 79) — kahte indeksit ei
tohi ühte ritta panna ilma meetodita.

**Fakt:** viivitus ei ole võrreldav otse. Strands mediaan H100
peal ühe küsimuse kohta 62 ms (E2B) kuni 99 ms (31B). Gemini
Decision 1 AA mõõtmisel 211 ms ülesande kohta, Google enda
150–250 ms otsast otsani API-s. Üks on küsimus kohalikul GPU-l,
teine ülesanne võrgu kaudu. Registri väli: mõõtmisühik.

**Fakt:** Amazoni piletijuhtum on klassi kõige konkreetsem
tootmisnäide. Sisemine piletisüsteem asendas Claude Sonnet 4.6
v1 E4B Decideriga 20 kategooriasse sildistamisel: keskmine kutse
4215 ms pealt 897 ms peale (arvutusena 4,7x, -78,7 protsenti),
hind umbes 22 200 USD pealt umbes 500 USD peale miljoni pileti
kohta (arvutusena 44,4x, -97,7 protsenti, nimekirjahinna hinnang).
Märkus: asendus tehti v1 mudeliga, v2 teade kasutab seda v2
müügiks. Täpsuse arvu juhtumis ei avaldatud.

**Fakt:** kummalgi ei ole keelekaupa tulemusi avaldatud. Eesti
keel ei ole nimetatud ei Google kaardil ega Strands kaartidel.
Gemma 4 baas on mitmekeelne, aga Decideri treeningnäidete keeled
on avaldamata. Eesti mõõtmine on paki 171 protokollis, kandidaatide
hulgas mõlemad pooled: API ja avatud kaalud.

## Tõenäoline ja teooria

**Tõenäoline:** otsustuskiht jaguneb kaheks majanduseks. Kinnine
API müüb jagatud sisendi arveldust ja multimodaalsust (heli ja
video ilma eraldi kõnetuvastuseta), avatud kaalud müüvad
arvesti puudumist ja andmete jäämist oma kontosse. Hind tokeni
kohta ei otsusta, otsustab, kus olek elab ja mitu küsimust ühe
oleku peale tuleb (pakk 186 murdepunkt).

**Teooria:** v2 suurim hüpe ei ole arhitektuur, vaid andmed:
128,5x näiteid ja kalibreerimine checkpointi sees. Kui see peab,
on otsustusmudeli retsept odav kopeerida igale avatud baasile ja
klass ei jää kahe firma kätte. Kontroll: kas järgmine avatud
otsustusmudel teise baasi peal jõuab samasse ECE vahemikku
0,02–0,03 ilma 17 miljoni näiteta.

**Teooria:** Decision 1 34-päevane tipueluiga ja 30 miljardi
otsuse väide näitavad, et Google jaoks on otsustuskiht taristu,
mitte toode: YouTube ja Shopping kasutavad seda sees, Notebook
ruuter tuleb peale. Mudel vahetub, liides ja arveldusühik jäävad.
Sama muster mis varjatud mudelitel pakis 22, aga nüüd nime ja
hinnaga.

## Allikad

- Google, Gemini Decision 2 teade 15.12.2026 (Decision 1 hind,
  30 mld otsust, YouTube/Shopping kasutus):
  https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-decision-2/
- Decision Model Tracker (Decision 1 kuupäev 11.11, Strands v2
  23.11, hinnad): https://decisionmodeltracker.com/
- AlphaGazette, Strands Decider v2 (82,1 vs 79,4, ECE 0,027 vs
  0,025, kaotused kolmel benchmarkil):
  https://alphagazette.com/article/206/aws-releases-five-open-strands-decider-v2-models-up-to-31b
- i-scoop, Strands Decider v2 (suurused, GPU, viivitus, Bedrock
  puudub): https://www.i-scoop.eu/strands-decider-v2/
- aitecharchive (Decision Index maatriks 57,1–71,5, 17,48M
  näidet): https://aitecharchive.com/articles/strands-decider-v2-vs-v1-ai-decision-models
- llms.blog (piletijuhtum 4215→897 ms, 22 200→500 USD):
  https://cms.llms.blog/aws-ships-five-open-decision-models-that-replaced-claude-sonnet-on-an-internal-ticket-queue/
- explainx, Gemini Decision 2 (Decision 1 vs 2 tabel):
  https://explainx.ai/blog/gemini-decision-2-decisions-api-79-decision-index-120-170-ms-free-output-december-2026
