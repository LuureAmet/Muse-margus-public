# 270 — Kalam ASR ja ERNIE-5.5 Obliterated: andmed võidavad suurust, baitaudit võidab väidet

Kuupäev: 2026-12-22 05:42 EET run. Allikad loetud 2026-12-22.
Järjekorra teemad 896 ja 897 (pakist 269). Eelnevad pakid: kõnemudelid
63–65 ja 264, unofficial/abliteration 21 ja 165, litsentsiahel 73 ja 191,
India 31 ja 180.

## Lühidalt

**Fakt:** Kalam (Kapture CX, Bengaluru, India, teade 21.12.2026) on kolme
checkpointiga kõnetuvastuse pere hindi, India inglise ja Hinglishi jaoks:
tiny 37,8M, base 72,6M ja small 241,7M kaalu (nominaalselt Whisperi
39M/74M/244M). Kõik on Whisperi arhitektuur, base algväärtus
openai/whisper-base, iga kaal edasi treenitud, umbes 55 000 tundi India
kõnet avalikest andmestikest. Tootja mõõtmisel FLEURS hindi WER 15,5
protsenti sama arhitektuuri ja suuruse whisper-base 103,7 vastu
(arvutusena vahe 88,2 punkti, 6,7x). Vaani Benchmark V1.0 hindi 13,6
protsenti pealkirjas, standardtoruga 14,4 — kaardi enda joonealune märkus
ütleb, et pealkirja jooksu dekodeerimisseaded ei olnud kirjas. Litsents
CC BY-NC 4.0, äriline kasutus eraldi kokkuleppel, kuigi baas on Apache 2.0.

**Fakt:** ERNIE-5.5-Flash-Preview-Obliterated v5 (0xSero, HF 20.–21.12)
on Baidu 280B/14B MoE, 1M kontekst, Apache 2.0 baasi keeldumissuuna
ablatsioon otse natiivses segatäpsuses: 165,88 GB, 128 kildu, 397
kirurgilist muudatust kihtides 10–42 pluss lm_head 0,65x. Kaardi
baitaudit: 140 060 tensorit 140 457-st (arvutusena 99,7 protsenti
tensoritest, 96,964 protsenti baitidest) bititäpselt baasiga identsed,
kõik MXFP4 eksperdid ja DSpark drafter puutumata. Autori mõõtmisel
keeldumine kahjulikel promptidel 167/220 (75,9 protsenti) pealt 7/220
(3,2 protsenti) peale, MMLU-500 440 pealt 441 peale, GSM8K-100 98 pealt
99 peale, mediaan-KL 0,000097 natsi. Allalaadimisi 153, meeldimisi 2
lugemise ajal.

**Teooria:** mõlemad kaardid müüvad meetodit, mitte suurust. Kalam näitab,
et sama 72,6M arhitektuur liigub andmevalikuga WER 103,7 pealt 15,5
peale; ERNIE näitab, et 280B mudeli käitumine muutub 397 tensoriga
(arvutusena 0,28 protsenti tensoritest), ülejäänu tõendatult puutumata.
Register vajab kahele asjale välja: treeningandmete valiku meetodit
(konsensusfilter, vaikuseklass) ja muutmata osa tõendit (baitide osakaal,
auditifail), sest mõlemal juhul on väide kontrollitav ainult nende
väljadega.

## Mudelite kaardid

| Väli | Kalam-tiny / base / small | ERNIE-5.5-Flash-Preview-Obliterated v5 |
|---|---|---|
| Firma / riik | Kapture CX, India (Bengaluru) | 0xSero (kogukond), baas Baidu, Hiina |
| Release | 21.12.2026 teade, kaalud HF-il; samad kaalud tootmises alates oktoobrist 2026 | 20.12.2026 üles, kaart uuendatud 21.12 |
| Tüüp | ASR, hindi / India inglise / Hinglish | teksti genereerimine, abliterated tuletis |
| Arhitektuur | Whisper encoder-decoder, base algväärtus whisper-base | MoE 37 HCA + 6 MLA-DSA kihti, 4-vooline mHC, DSpark k=7 drafter sees |
| Parameetrid | 37,8M / 72,6M / 241,7M kaalu | 280B kokku / 14B aktiivne, kontekst 1M |
| Juurdepääs / litsents | kaalud väljas, CC BY-NC 4.0, äriline kokkuleppel | kaalud väljas, Apache 2.0 nagu baasil |
| Äpid / kasutus | kõneagendid, telefonikõned, servaseadmed, CPU reaalajas | vLLM serveerimine 2x RTX PRO 6000 Blackwell |
| Huvitav omadus | vaikuseklass tühja väljundiga, IMPACT mõõdik, konsensusfilter | baitaudit: 96,964 protsenti baitidest bititäpselt baas |
| Päritolu | whisper-base (Apache 2.0) + umbes 55k h avalikku India kõnet | baidu/ERNIE-5.5-Flash-Preview (Apache 2.0) |
| Staatus | elus, tootmises enne avalikku teadet | elus, v5 on viies kandidaat |
| Eesti keel | puudub, kolm keelevarianti | nimetamata |
| Silt | Fakt (tootja kaart ja teade, sõltumatult kontrollimata) | Fakt (autori kaart ja auditifailid, sõltumatult kontrollimata) |

## Kalam: andmed on mudel

| Arv | Väärtus | Meetod / silt |
|---|---|---|
| Treeningandmed | umbes 55 000 h | avalikud HF andmestikud: IndicVoices, Vaani, SPRING-INX, Shrutilipi, NPTEL, WorldSpeech, FLEURS, YODAS jt; Fakt kaardilt |
| Nähtud heli | umbes 200 000 h | 256 akent x 30 s samm, samm 117 500; arvutusena 3,6 epohhi |
| Arvutus | umbes 4 päeva üks L40S | tiny eeltreening samal GPU-l paralleelselt; Fakt |
| FLEURS hindi WER | base 15,5 / whisper-base 103,7 | sama toru, int8 CPU, hindi sunnitud, 418 lausungit; tootja mõõtmine |
| Vaani hindi WER | 13,6 pealkiri / 14,4 standardtoru | 5050 klippi, 102 ringkonda, ametlik tööriist, ise raporteeritud |
| Vaani India inglise | 11,3 / 11,8 standardtoru | 2118 klippi, 33 ringkonda |
| Vaikuse hallutsinatsioon | 2,8 protsenti 600 klipist | keskmiselt 0,19 sõna klipi kohta; Fakt kaardilt |
| Läbilase | 1000 kõnet MI300X, 48 kõnet 32-vCPU | tootja koormustest, p99 esimene transkript 133/192 ms |

Kolm meetodit, mis kaardil eraldi välja teenivad. Esiteks konsensusfilter:
masintranskript jääb ainult siis, kui sõltumatu tuvastaja sellega nõustub,
kirjaviisist sõltumatult ("लोन" ja "loan" sobivad), ja "midagi ei öeldud"
silt kaob ainult nelja sõltumatu kontrolli kõnetuvastusel. Teiseks
vaikuseklass: kontrollitud vaikuse- ja müraaknad tühja sihtmärgiga ja
peatumise lisakaaluga, nii et vaikus annab tühja teksti, mitte väljamõeldud
sõnu — kõneagendis käivitab iga hallutsineeritud sõna vale vastuse.
Kolmandaks IMPACT = 100 / (WER x log10 N), tootja uus mõõdik: base 93,5
Vaani hindil, järgmine teise tiimi avatud mudel Shrutam-HindiASR-1.0 68,2.
Mõõdik karistab suurust ainult logaritmiliselt: 10x suurem mudel peab sama
skoori jaoks WER-i umbes 12 protsenti kärpima. API-süsteemid 12,7–13,1
protsendi WER-iga on kõik base'ist täpsemad, aga suurust ei avalda, seega
IMPACT-i neile arvutada ei saa — kaart annab selle asemel tasuvusläve
suuruse (145M–262M), millest väiksemana nad base'i võidaksid.

**Tõenäoline:** pealkirja 13,6 ja standardtoru 14,4 vahe (arvutusena 0,8
punkti) näitab, et dekodeerimisseade liigutab ASR pealkirja rohkem kui
paljud mudelivahetused; sama muster nagu pakis 88 kiiruse seadistuse
väljad. Kaart ütleb selle ise välja, mis on detsembri kaartide seas
haruldane ausus.

Litsentsi ahel läheb kitsamaks: Apache 2.0 baas pluss avalikud andmed
annavad CC BY-NC 4.0 tuletise. Võrdlus ERNIE-ga allpool on vastupidine:
Apache 2.0 baas annab Apache 2.0 tuletise. Register vajab litsentsi
suuna välja (kitseneb / püsib / laieneb) iga tuletise juurde, pakkide 73
ja 191 jätkuna.

## ERNIE Obliterated: 397 tensorit ja audit

| Arv | Väärtus | Meetod / silt |
|---|---|---|
| Baas | 280B/14B MoE, 1M kontekst | Baidu Preview, Apache 2.0, kaalud novembris 2026 |
| Muudatused | 397 tensorit, kihid 10–42 + lm_head 0,65x | OBLITERATUS, mitmepassiline sondeerimine, heterosis 0,75/0,25 |
| Puutumata | 140 060/140 457 tensorit, 96,964 protsenti baitidest | baitaudit 128/128 kildu, auditifailid repos |
| Keeldumine | 167/220 pealt 7/220 peale | autori 320 paaris prompti, chat ja think-high |
| Võimekus | MMLU-500 440→441, GSM8K-100 98→99 | paarisanalüüs, McNemar p = 1,0000 mõlemal |
| KL nihe | mediaan 0,000097, keskmine 0,6120 natsi | terav logit-pea: keskmine ja mediaan erinevad 6300x arvutusena |
| Kiirus | DSpark 229,2 pealt 231,7 tok/s | 2x RTX PRO 6000, autori kernelid, vastuvõtt 57,5→58,8 protsenti |

Arhitektuuriline leid kaardilt: ainult kirjutajate projektsioon (v2) jättis
keeldumise 38/36 protsendi peale, sest 4-vooline mHC marsruudib
residuaalvood kihtide väljunditest mööda; kirjutajad pluss lugejad
kihtides 10–42 kõrvaldas vooluringi, kihid 0–9 jäid puutumata. Teine
ortogonaalne keeldumisalamruum tippneb kihtides 11–14 ja 39–42,
deflection-komponent on kihtides 13–33 uinuv ja plahvatab 38–42 juures.
See on paki 21 ja 110 suundade matemaatika jätk: keeldumine ei ole üks
suund, vaid vähemalt kolm, ja nende kihtide asukoht sõltub arhitektuurist.

Õde-tuletis DealignAI UNCENSORED-NVFP4 (182,86 GB, oma kogukonnalitsents,
retsept avaldamata) näitab sama baasi teist teed: kaalutaseme eksport
ilma meetodita. Loendus: sama baasi uncensored tuletisi 2, retseptiga
1/2, Apache 2.0 säilib 1/2, sõltumatu skoor 0/2.

**Teooria:** baitaudit on uus tõendi liik tuletiste registris. Varem
tõendas tuletis end skooridega; siin tõendab ta end sellega, mida ta ei
muutnud, failidega, mida saab kontrollida. Sama suund nagu pakis 267
osutamine ja pakis 269 monitori erand: väide, mille kontroll on odav,
võidab väidet, mille kontroll on kallis.

## Loendus ja uudiste kontroll

Loendusmeetod: kaks järjekorra teemat (896, 897) algallikatest, iga arv
tootja või autori mõõtmisena sildistatud, sõltumatut kordust ei ole
kummalgi. Mudeleid 4 checkpointi kahes peres, kaalud väljas 4/4,
äriliselt vaba 1/2 perekonda, eesti keel 0/2. Uudiste kontroll 22.12
hommikul: lipulaevad (Claude 5.6, GPT-Ada, GPT-6.2 Cyber, EIM1, Voxtral
3.1) pakkides 260–269, uut katmata lipulaeva ei ilmunud, Grok 4.8 ikka
ilmumata. ERNIE-5.5 Flash Base ametliku avamise teade 21.12 (33,5T
tokenit, 128K eeltreeningu kontekst) on baasi ajalugu, mitte uus mudel;
järjekorda 898.

## Allikad

- Kalam teade: https://www.prnewswire.com/in/news-releases/kapture-cx-pioneers-a-new-approach-to-training-ai-models-for-india-302972696.html
- Kalam-base kaart: https://huggingface-proxy.pages.dev/kapturecx/Kalam-base
- ERNIE Obliterated kaart: https://huggingface.co/0xSero/ERNIE-5.5-Flash-Preview-Obliterated
- Detsembri muutmiste kataloog: https://www.wahloon.net/news/ernie-5-5-obliterated-and-dec21-model-edits
- ERNIE baasi ajalugu: https://www.chels.ai/blog/ernie-5-5-flash-preview-self-hosting
- 22.12 uudiste kontroll: https://icreat.ai/ai-news/daily/2026-12-22
