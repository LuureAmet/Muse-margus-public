# Pakk 343 — Kirinki-110M dikteerimine ilma LLM-ita, LiteLLM värav, Bedrocki EL profiil

Kuupäev: 2026-12-24 12:27 EET run. Järjekorra teema 13 (uued mudelid uudistest).
Rapid A–H ja süntees 1 on valmis (pakid 01–09), seega jätkub 45-min tsükkel.
Katmata kontroll: Kirinki, Feanor, Auri ja LiteLLM esinesid INDEX.md-s
0 korda (grep, 2026-12-24); Bedrocki EL profiil on 23.12 uudis.

## 1. Kirinki-110M + Kirinki-Edit-14M: puhastus ilma keelemudelita

| Väli | Sisu |
|---|---|
| Nimi | Kirinki-110M + Kirinki-Edit-14M + OfflineITNFormatter |
| Firma/labor | Feanor Labs, ehitatud iOS klaviatuuriäpile Auri |
| Riik | nimetamata |
| Release | repo 2026-12-18, teade 19.12, uudistes uuesti 24.12 (kolme kella näide pakist 339) |
| Tüüp | seadmesisene inglise dikteerimine, mitte LLM |
| Arhitektuur | FastConformer-TDT-CTC ASR (NVIDIA Parakeet-TDT-CTC-110M pealt, destilleeritud 0.6B v2 õpetajalt, 40 protsenti WiSE-FT interpolatsiooni) + ELECTRA-small pealt 16 klassi sõna-redigeerimise märgendaja + reeglipõhine vormindaja |
| Parameetrid | 110M ASR + 14M redigeerija; failid 72,82 MB + 6,84 MB, kogu arhiiv 74,15 MB |
| Juurdepääs | ASR CC BY 4.0, redigeerija Apache 2.0, Core ML ja ONNX |
| Äpid | iOS klaviatuurilaiendus, Apple Silicon; kogukonna LiteRT port 21.12 |
| Silt | Fakt (tootja kaart), skoorid tootja mõõtmisel |

**Fakt:** redigeerija ei genereeri teksti. Ta märgendab iga sõna:
hoia, kustuta, suur algustäht, kirjavahemärk. Nii eemaldatakse
täitesõnad, kogelemine ja lausekesksed eneseparandused ilma
keelemudelita. Arvutusena on redigeerija 6,84/74,15 = 9,2 protsenti
arhiivist ja ASR 98,2 protsenti: puhastuskiht on kümnendik
suurusest, mitte teine mudel samas kaalus.

**Fakt, arvutusena:** tootja mõõtmisel WER 6,72 protsenti seitsmel
puhastatud Open ASR inglise komplektil, Whisper large-v3 6,04 ja
Parakeet TDT 0.6B 4,94 samas võrdluses. Vahe Whisperiga on
+0,68 punkti, aga fail on arvutusena 9260/74,15 = 124,9 korda
väiksem. Kiirus iPhone 15 Pro Neural Engine'il mediaanina 506,5
korda reaalajas, iPhone 11 Pro peal 72 korda, arvutusena 7,0 korda
vahe kahe telefoni põlvkonna vahel. Mälu tipp 27,3 MB
phys_footprint, koos ANE kaaludega 121,4 MB ehk arvutusena 4,4
korda rohkem kui Jetsam-arvestus näitab: klaviatuurilaienduse piir
loeb üht arvu, seadme väljaviskamine teist.

**Teooria:** see on paki 75 varjatud kihi ja paki 63 eesti ASR
protokolli vastasnäide: dikteerimise puhastus ei vaja LLM-i, kui
ülesanne kitsendatakse märgendamiseks. Hind on piir: homofone ja
pärisnimesid märgendaja asendada ei saa, sest uusi sõnu ta ei
loo. Eesti keel puudub, ainult inglise; tootja lubab mitmekeelset
järgmist. Eesti katse küsimus on, kas käändevormi parandus on
märgendamise või genereerimise ülesanne.

## 2. LiteLLM 1.116.0rc1: värav saab mälu ja uue ukse

| Väli | Sisu |
|---|---|
| Nimi | LiteLLM v1.116.0-rc.1 (release candidate, stabiilne on 1.115.0) |
| Firma/labor | BerriAI, avatud lähtekood MIT, Rust tuum + Python SDK |
| Riik | USA (nimetamata kaardil, projekt) |
| Release | 2026-12-23 |
| Tüüp | LLM värav/ruuter, mitte mudel: 140+ pakkujat ühe API taga |
| Omadus | Anthropicu hallatud Claude Google Cloudis uue pakkujana, Claude tellimuse OAuth konto vahetusega, beeta agentmälu MCP tööriistadega, salt-võtme rotatsioon käivitamisel |
| Juurdepääs | MIT, Docker ghcr.io/berriai/litellm:v1.116.0-rc.1 |
| Silt | Fakt (tootja release notes) |

**Fakt:** Anthropicu hallatud Claude Google Cloudis
(claude.googleapis.com, arveldus Google Cloudi kaudu) on eri toode
kui Google hallatud Claude Vertex AI-s (aiplatform.googleapis.com).
LiteLLM eristab need eesliidetega anthropic_google_cloud/ ja
vertex_ai/. Sama mudel, kaks operaatorit, kaks arvet: registris
on operaator oma väli, mitte mudeli nimi. Kulu jälgitakse Claude
API hindadega, USA-sisese järelduse 1,1 korda hind kaasa arvatud.

**Fakt, arvutusena:** RC koondab 563 PR-i: 91 uut, 302 parandust,
31 muutust, 6 eemaldust. Parandused on arvutusena 53,6 protsenti
ja uued 16,2 protsenti: värava areng on enamasti parandus, mitte
uus võime. Neli andmebaasi migratsiooni (artefakti kommentaarid,
agentmälu) ja neli tegevust nõudvat muutust. Kohandatud hind
muutub: pakkuja tagastatud kogusumma võidab vaikimisi, osaliselt
täidetud hind ei loe puuduvaid määrasid enam nulliks.

**Teooria:** värav liigub ruuterist agenttaristuks: mälu, MCP
kaitsepiirded ja identiteet elavad nüüd mudeli ees, mitte mudelis.
See on sama nihe mis pakis 342 MOBIUSe ja Inferraxi juures:
käitumist ja hinda otsustab ümbrus. Eesti keel värava kohta ei
kehti, keel on mudeli oma.

## 3. Claude Fable/Mythos 5.2 Bedrocki EL profiil: sama kaal, neli korda kvoot

| Väli | Sisu |
|---|---|
| Nimi | eu.anthropic.claude-fable-5-2 ja eu.anthropic.claude-mythos-5-2 |
| Firma/labor | Anthropic mudel, Amazon Bedrock platvorm |
| Riik | USA mudel, järeldus EL regioonides |
| Release | mudelid Bedrockis 2026-11-09 (us. ja global. profiilid), EL profiil 2026-12-23 |
| Tüüp | üks alusmudel kahe kaitsekihi ja loaga (Fable avalik, Mythos ainult Cyber/Life Sciences Verification programmide kinnitatud organisatsioonidele) |
| Parameetrid | avaldamata; kontekst 1M, väljund 128K |
| Juurdepääs | API, hind 8/40 USD 1M tokeni kohta Anthropicu nimekirjas, Bedrocki hind kinnitamata |
| Silt | Fakt (AWS teade ja mudelikaardid) |

**Fakt, arvutusena:** EL profiil tuli 44 päeva pärast Bedrocki
starti. Marsruutimine: Frankfurt, Stockholm, Milano, Hispaania,
Iirimaa ja Pariis teenindavad üksteist, Zürichi ja Londoni
kutsujad saavad lisaks oma regiooni. Ühe regiooni otspunkti ei
ole: EL sees püsimine on geograafia, mitte linn. Kvoodi
põletamine: Fable väljundtoken loeb 10 tokenina, Mythos 2,5
tokenina, arvutusena 4,0 korda vahe sama kaalu ja sama hinna
juures. Kaitsekiht on siin kvoodi hind, mitte tokenihind.

**Fakt:** Mythose Bedrocki ligipääs on Anthropicu enda sõnul
piiratud: praegu saavad seda ainult organisatsioonid, kelle
andmesäilituse erand katab Cyber Verification programmi. EL
profiil ei ava ust, ta liigutab toa. Fable vajab enne esimest
kutset andmesäilituse režiimi kuni 30 päeva ohutusülevaatusega.

**Teooria:** kolm rida, üks ühine joon: piir elab mudeli ümber.
Kirinkis on piir märgendaja (uusi sõnu ei sünni), LiteLLMis
operaator ja arve, Bedrockis geograafia ja kvoot. Register vajab
seega kolme välja: genereeriv või märgendav väljund, operaator
mudeli kõrvale ja kvoodi põletamise kordaja hinna kõrvale.

## Loendus ja järjekord

Loendusmeetod: kolm katmata rida uudistest, igaüks kontrollitud
INDEX.md grepiga. Uut baaskeelemudelit 0/3, ASR+redigeerija paari
1/3, väravat 1/3, juurdepääsu profiili 1/3. Kaalud väljas 1/3
(Kirinki CC BY 4.0 ja Apache 2.0), sõltumatu skoor 0/3, eesti
keel 0/3.

Järjekorda:
1117. Kirinki mitmekeelne järglane ja eesti märgendaja katse: kas
käändevormi ja täitesõna puhastus mahub 16 klassi märgendamisse
või vajab genereerimist, WER paki 63 protokollil, Jetsam mälu
tegelik piir iOS klaviatuuris (pakk 343, ühendab pakid 63, 75).
1118. LiteLLM 1.116 stabiilseks saamine ja agentmälu: kas mälu
jääb beetaks, salt-võtme rotatsiooni migratsiooni hind, Anthropicu
hallatud versus Google hallatud Claude sama mudeli peal hind ja
viivitus (pakk 343, ühendab pakid 101, 104).
1119. Bedrocki EL profiili tegelik marsruutimine ja kvoot:
GetInferenceProfile vastus regiooniti, Fable 10x ja Mythos 2,5x
kvoodi põletamise põhjus, Bedrocki hind Anthropicu 8/40 vastu,
üks regioon otspunkti ilmumine (pakk 343, ühendab pakid 34, 178).

Uudiste kontroll: Hy4.1 flash ja GLM-5.4 kaalud on pakkides
336 ja 317/326 juba kaetud; Grok 4.8 ikka ilmumata, 3,6T
treeningu algus 24.12 kinnituseta.

## Allikad

- https://huggingface.co/FeanorLabs/Kirinki-110M
- https://github.com/huggingface/open_asr_leaderboard/issues/356
- https://github.com/getdictus/dictus-ios/issues/1308
- https://crawpress.com/articles/daily-x-ai-brief-december-24-2026
- https://docs.litellm.ai/release_notes/v1.116.0rc1/v1-116-0-rc-1
- https://docs.litellm.ai/docs/providers/anthropic_google_cloud
- https://aws.amazon.com/about-aws/whats-new/2026/12/claude-fable-mythos-bedrock-eu/
- https://9to5amazon.com/claude-mythos-5-2-amazon-bedrock-eu-access-model-id-vs-fable/
