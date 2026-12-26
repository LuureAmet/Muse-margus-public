# Pakk 243 — Sage-A1.5-27B ja Granite Docling V2: agent, kes delegeerib, ja mudel, kes ainult loeb

Kuupäev: 2026-12-21 09:27 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid uudistest) ja teema 809 (Granite Docling V2 kaart).
Kaks Apache 2.0 release'i vastandotstest: üks jagab uurimisküsimuse
alamagentidele ja kontrollib tõendeid, teine keeldub vabast
juhisest ja kirjutab lehekülje struktuurina välja. Sildid:
Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | Sage-A1.5-27B | Granite Docling V2 (500M ja 2B) |
|---|---|---|
| Tegija / riik | Shanghai AI Laboratory, InternScience / Hiina | IBM Doclingi tiim / USA |
| Release | 2026-12-21, HF üleslaadimine pärast 13:00 Hongkongi aega | 2026-11-30, koos Docling 2.155.0-ga |
| Tüüp | tihe agentmudel teadus- ja uurimisülesannetele | nägemis-keelemudel dokumendi teisendamiseks |
| Baas | Qwen3.8-27B, eelkäija Sage-A1.5 pealt | Granite 4.0 350M (500M) ja Granite 4.0 1B kärbitud-destilleeritud (2B) |
| Parameetrid | 27B tihe, kõik aktiivsed; kaalud umbes 55,6 GB 13 failis | 0,54B ja 2,2B aktiivne tuum; salvestatud 0,58B ja 2,68B koos MTP peadega |
| Kontekst | 262 144 tokenit, YaRN 2,0x kuni 524 288 | lehekülg korraga, pilt 144 DPI soovitusega |
| Juurdepääs / litsents | kaalud HF-is ilma eelneva heakskiiduta, Apache 2.0 | kaalud HF-is, Apache 2.0; Docling ise MIT |
| Äpid / kasutus | SGLang/vLLM OpenAI-ühilduv server, tööriistad kasutaja poolt | Docling CLI, Transformers, vLLM, MLX Macil |
| Huvitav omadus | alamagendid eraldi kontekstidega ja kontrollrežiim ühe vooru sees | fikseeritud promptid ainult; väljund DocLang asukohtade ja lugemisjärjekorraga |
| Eesti keel | kaardil nimetamata | 12 keele silt, eesti keelt nimetatud võitude seas ei ole |
| Staatus | elus, värske, sõltumatu kordus puudub | elus, üks sõltumatu 10 lehekülje katse olemas |

Allikad: https://huggingface.co/InternScience/Sage-A1.5-27B ja
https://techxplorer.ai/posts/granite-docling-v2/ (mõlemad loetud
2026-12-21; Sage uudis
https://www.aifromzerohk.com/en/news/shanghai-ai-lab-sage-a15-27b-research-model-weights/).

## 1. Sage-A1.5-27B: väiksem nimi, üheksa korda rohkem aktiivset

**Fakt:** eelkäija Sage-A1.5 (2026-10) oli 35B MoE umbes 3B
aktiivsega Qwen3.6-35B-A3B peal. Uus on 27B tihe Qwen3.8-27B peal.
Arvutusena: koguarv langeb 22,9 protsenti, aga aktiivne osa kasvab
umbes 9 korda (27 jagatud 3). Nimi liigub alla, arvutus tokeni kohta
liigub üles — register, mis järjestab koguarvu järgi, loeb selle
release'i kahanemisena.

**Fakt:** kaks lisarežiimi on vaikimisi väljas ja rakenduse, mitte
kaalude sees. Agentic Orchestration: mudel kutsub `spawn_subagent`
tööriista, rakendus käivitab alamagendid paralleelselt, igaühel oma
kontekst, vaikimisi kuni 5 ülesannet partiis ja 20 vooru alamagendi
kohta; alamagent ei näe peavestlust ja tagastab JSON-i väljadega
answer/status/evidence/unresolved_issues. Verification Mode:
`chat_template_kwargs` lipp lisab kontrollprotokolli süsteemisõnumi
lõppu, eneseülevaatus tuleb reasoning_content sisse; tühi
süsteemisõnum annab HTTP 400. Mudel delegeerib ja kontrollib, aga
mõlemad mehhanismid peab host rakendama.

**Fakt:** tootja tabelis 16 rida kuues suunas. GAIA 93,2 vastu
GPT-5.6-sol 88,3 ja Kimi-K3/GLM-5.3 92,2, aga eelkäija Sage-A1.5
95,2 jääb ette: arvutusena uus kaotab oma eelkäijale 2,0 punkti
pealkirjareal ja võidab baasi Qwen3.8-27B 87,4 vastu 5,8 punkti.
DeepSWE 61,1 vastu eelkäija 14,2 (arvutusena +46,9) ja baas 42,2
(+18,9); MatTools 59,1 vastu baas 34,9 (+24,2) ja on tabeli kõrgeim;
MLE-Lite 77,3 viik GPT-5.6-soliga. SWE-bench Pro 62,9 ja
Multilingual 78,6 mõõdetud offline mini-SWE-agentiga, temperatuur
1,0, kontekst 200K, automaatne kokkusurumine. Rivaalide skoorid on
tehnilistest raportitest, kus olemas, muidu sama protokolliga ise
mõõdetud — kaart ütleb seda ise. Sõltumatut kordust ei ole.

**Teooria:** tihedale üleminek on tunnistus, et MoE aktiivne 3B oli
agenttöö pudelikael, mitte koguarv. Võidud koonduvad ridadele, kus
pikk ahel ja tööriistad otsustavad (DeepSWE, MatTools, MLE-Lite),
kaotused jäävad teadusreadadele, kus eelkäija võitis (GAIA,
FrontierScience-Research 43,4 vastu 48,3, CMT 76,0 vastu 80,0).
Register vajab aktiivse osa ja režiimide välja: sama perekond,
samad režiimid, arhitektuuriklass vahetus ja skooride kuju vahetus
koos sellega.

**Tõenäoline:** alamagendi leping (iseseisvad ülesanded, tõend
väljana, unresolved_issues eraldi) on sama kuju, mida atlas on
nõudnud registri enda tööle: delegeerimine ilma peavestluse
nägemiseta töötab ainult siis, kui ülesanne on iseseisev ja tõend
tagastatakse struktureeritult. Eesti keel on kaardil nimetamata;
Qwen3.8 baasi eesti number on pakist 59 teada puuduvana, Sage
eesti agentkatse on järjekorda.

## 2. Granite Docling V2: spetsialist, kes ei võta juhist vastu

**Fakt:** kaks mudelit loevad lehekülje pildi ja kirjutavad DocLangi:
iga element tüübi, asukohakasti ja lugemisjärjekorraga, tabelid
päiste ja ühendatud lahtritega, valemid LaTeXina. Vana ahel
(tekstikiht, paigutusmudel, TableFormer, OCR) jääb Doclingi
vaikimisi teeks; V2 on ühe mudeli tee selle kõrval. Promptid on
fikseeritud: `<doclang>` terve leht või ülesandeloend nagu
`<doclang> [<table>]`. Vaba juhist mudel ei järgi ja lehe kohta
küsimustele ei vasta — see on kavandatud piir, mitte puudus.

**Fakt:** IBM-i mõõtmine 20 502 lehekülge kümnest benchmarkist,
sisu täpsus 1 miinus normaliseeritud redigeerimiskaugus: 2B 95,8,
500M 94,0, vana 258M 76,7. Arvutusena veamäär 4,2 vastu 23,3 ehk
5,5 korda väiksem. Üks kõrvalallikas loeb sama tabeli tekstiosa
16 205 leheküljena üheksast benchmarkist skooridega 96,5/94,9/79,4:
nimetaja lahkneb allikate vahel, register peab nimetaja kaasa
võtma. Kiirus ühel H100 MTP-ga 10,1 ja 18,5 lehekülge sekundis,
ilma MTP-ta 6,8 ja 14,2. 500M-l on ruuter: tavaline leht 64
pilditokenit plaadi kohta, tihe leht 256; 2B kasutab alati 256.

**Fakt:** sõltumatu katse (TechXplorer, 2026-12-12, 10 rasket
lehekülge, vastusevõti PDF-i enda tekstikiht, MacBook Pro M3 Pro,
MLX): sõnad leitud 98,9 protsenti 2B ja 96,3 protsenti 500M;
numbrid täpselt 95,5 vastu 87,0; tabeliread 21/21 vastu 19/21;
aeg 218 vastu 76 sekundit (arvutusena 2,87 korda), tippmälu 3,9
vastu 2,0 GB. Vahe elab graafikutes ja tihedates väljavõtetes
(ühel andmelehel numbrid täpselt 98 vastu 60 protsenti), puhtal
tekstilehel on viik. Üks 500M väljund sisaldas paljast märki, mille
DocLangi lugeja tagasi lükkas — struktuuriväljundil on oma
kehtivuse värav, mida tekstiväljundil ei ole.

**Teooria:** Docling V2 on otsustusmudelite klassi sugulane
(pakid 36, 187): võit tuleb väljundi kuju kitsendamisest, mitte
skaalast. 0,54B spetsialist võidab oma ülesandel üldmudelite
ahela, sest ülesanne on üks ja väljund on skeem. Register vajab
välja "prompti vabadus" (vaba / fikseeritud loend / üks prompt)
ja väljundi skeemi nime, muidu võrreldakse 95,8 dokumenditäpsust
vestlusmudeli skooridega samas veerus.

**Tõenäoline:** eesti dokumentide katse puudub ja 12 keele silt ei
nimeta eesti keelt; nimetatud võidud on hiina, jaapani, korea,
hindi, vene, araabia ja käekiri. Eesti arved, lepingud ja
ajalehed on odav katse: vastusevõti on PDF-i tekstikiht, meetod on
sõltumatu katses olemas. Järjekorda.

## Loendus

Loendusmeetod: 21.12 uudiste ja HF sõel pluss järjekorra teema 809,
pakkide 140–242 katvus välistatud. Kaks katmata release'i, kokku
kolm checkpointi (27B, 2B, 500M). Kaalud väljas 2/2 release'i,
äriliselt vaba Apache 2.0 2/2, sõltumatu skoor 1/2 (Docling 10
lehekülge; Sage ainult tootja tabel), eesti keel nimetatud 0/2.
Mõlemad müüvad töö kuju, mitte uut skaalat: delegeerimine ja
kontroll ühelt poolt, fikseeritud skeem teiselt. Uudised: ülejäänud
20.–21.12 lipulaevad juba pakkides 140–242; Grok 4.8 ikka
ilmumata, 21.12 kontrollis API-s uusim Grok 4.7 (pakk 141 teekaart
kehtib).

Järjekorda: 813 Sage-A1.5-27B eesti agentkatse ja alamagendi
lepingu kordus sõltumatu harnessiga; 814 Granite Docling V2 eesti
dokumendikatse tekstikihi vastusevõtmega; 815 prompti vabaduse ja
väljundi skeemi väli registrisse detsembri spetsialistide
loendusega.
