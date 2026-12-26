# Pakk 153 — Gemini Live 1 ja Gemini Live Duplex 1: arveldusühik jaguneb, vaikus läheb maksma

Kuupäev: 2026-12-18 14:42 EET. Järjekorra teemad 342 / 366 / 397 (kaardid
algallikast, keeled eesti vastu, hind minuti kohta). Uudiste kontroll:
18.12 uut katmata lipulaeva ei ilmunud; 17.12 release'id on pakkides
139–152 või järjekorras (Cohere North Code teema 528).

## 1. Kaardid

| Väli | Gemini Live 1 | Gemini Live Duplex 1 |
|---|---|---|
| Firma / riik | Google DeepMind, USA | Google DeepMind, USA |
| Release | 16.12.2026, stable (GA) | 16.12.2026, v1beta |
| API ID | `gemini-live-1` | `gemini-live-duplex-1` |
| Tüüp | voorupõhine reaalaja dialoog, tootmisagent | full-duplex: näeb, kuulab, räägib korraga |
| Päritolu | Gemini 4 Live (02.12.2026) ühine alus, uuendatud | sama alus |
| Keeled | 70+ keelt, 2000+ häält (tootja) | peamiselt inglise keel, 2000+ häält |
| Kontekst | 131 072 sisend / 65 536 väljund tokenit (ülevaated tootja dokumentatsioonist) | avaldamata samal kujul |
| Juurdepääs | AI Studio, Gemini API, Gemini äpp mobiilis; tasuta + tasuline tase | AI Studio, ainult Live Interactions API (WebRTC/WebSocket); tasuta proovikvoot + tasuline |
| Kaalud / litsents | kinni, kaaludeta | kinni, kaaludeta |
| Äpid | Gemini Live mobiiliäpis, hääleagendid | arendajate reaalaja koostöö; äppi ei jõua |
| Staatus | elus, GA | elus, beeta; mitte always-on kasutuseks (tootja juhis) |
| Silt | Fakt (tootja blogi + hinnakiri ülevaadete kaudu, 17.–18.12 loetud) | Fakt, sama |

Allikad: Google'i blogi 16.12.2026
https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-live-duplex-1/
ja hinnakirja/limiitide ülevaated, mis loevad tootja dokumentatsiooni
17.12 seisuga: https://viewsandprompts.com/news/55-gemini-live-duplex-1-live-1-prices-limits
https://growthengineer.ai/news/google-launches-gemini-live-duplex-1-voice-model-that-listens-and-talks-at-once
https://tadadakcode.com/posts/gemini-live-duplex-1/

## 2. Arveldusühik on uudis, mitte ainult mudel

**Fakt:** Live 1 arveldab tokenite kaupa nagu eelkäija: heli sisend
3,00 USD / 1M tokenit (tootja teisendus umbes 0,005 USD/min), heli
väljund 12,00 / 1M (umbes 0,018 USD/min), video sisend 1,00 / 1M
(umbes 0,015 USD/min 1 FPS juures), tekst 0,75 / 4,50. Duplex 1
arveldab sessiooniaja kaupa: 0,09 USD/min heli, 0,105 USD/min heli +
1 FPS video, arvestus sekundi kaupa ühendamisest lahtiühendamiseni,
vaikus kaasa arvatud; mõtlemistokenid lisaks 1,50 / 7,50 USD 1M
kohta. Standby-tariif 0,02 USD/min on hinnakirjas märgiga "coming
soon" — praegu maksab vaikiv avatud sessioon täishinda. Mõlemal
kaudne vahemälu 95% allahindlusega, ainult implicit.

Arvutused (meetod: tootja minutiteisendused, mõlemad suunad täis):

- Live 1 heli mõlemas suunas: 0,005 + 0,018 = 0,023 USD/min ehk
  1,38 USD tunnis. Duplex 1: 0,09 USD/min ehk 5,40 USD tunnis.
  Suhe arvutusena 3,9x sama seinaaja eest, enne mõtlemistokeneid.
- 10 minuti kõne: Live 1 umbes 0,23 USD, Duplex 1 0,90 USD
  (Google'i enda näide) pluss mõtlemine; videoga 0,38 vs 1,05 USD.
- Artificial Analysis mõõdupuu hind (40 Big Bench Audio küsimust,
  normaliseeritud sisendheli tunnile): Duplex 1 8,12 USD, Live 1
  3,59 USD, suhe arvutusena 2,26x. Kaks nimetajat annavad kaks
  suhet (3,9x seinaaeg, 2,26x mõõdupuu) — registris peab hind
  kandma nimetajat, nagu pakis 140 Inklingi puhul.

**Teooria:** full-duplex mudel ei saa tokeni kaupa arveldada ausalt,
sest ta tarbib arvutust ka vaikides kuulates ja vaadates; sessiooni
kell on selle kulu peegel. Hind liigub "kui palju ta ütles" pealt
"kui kaua ta kohal oli" peale — sama nihe mis Muse Realtime Voice'il
(pakk 146, 0,02 USD/min ühendatud sessioon, vaikus sees), aga Google
paneb selle peale ka mõtlemistokenid. Register vajab arveldusühiku
välja: token / sessiooniminut / lehekülg / otsus / ülesanne.

## 3. Skoorid: tootja ja sõltumatu eraldi

**Fakt (tootja):** Live 1 Tau-Bench 3.0 Voice ülesande täitmine
88,0%, eelkäija 79,2% — vahe +8,8 punkti, ebaõnnestumine 20,8 pealt
12,0 peale ehk arvutusena -42% suhtelist viga. Duplex 1
Full-Duplex-Bench v1.5 nelja ülesande keskmine 88,4% (katkestus,
kuulamisvihjed, taustakõne, kõrvalvestlused). Google avaldas samal
päeval uue LiveAV-Benchi (kõne + elav video koos) koos paberiga;
sõltumatut kordust 18.12 ei ole.

**Fakt (sõltumatu, Artificial Analysis Speech-to-Speech Index,
16.–17.12 lugemine):**

| Mudel | Indeks | Arena Elo | Ülesande edu | Esimese heli aeg | Hind / tund (mõõdupuu) |
|---|---|---|---|---|---|
| Gemini Live Duplex 1 (Medium) | 91 (90,9) | 1112 | 94,7% | 0,58 s | 8,12 USD |
| Gemini Live 1 (High) | 90 (89,6) | 1028 | 95,8% | 0,55 s | 3,59 USD |
| Phonic 1.1 (High) | 90 | 1044 | 93,2% | 0,80 s | 4,20 USD |
| Gemini 4 Live (High), eelkäija | 87 | 1020 | 90,7% | 0,41 s | 4,15 USD |

Allikad: https://llmbriefing.com/en/posts/2026-12-17-gemini-live-duplex-1-and-live-1-benchmarks-pricing/
https://stackfutures.com/blog/gemini-live-duplex-1-aa-speech-index-91-8-12-per-hour-vs-live-1-3-59-task-success-dec-2026/

Kolm lugemist sellest tabelist:

1. **Fakt:** Duplex võidab eelistuse (Elo 1112), Live 1 võidab
   ülesande edu (95,8 vs 94,7) poole hinnaga. "Parim hääl" ja
   "parim töötegija" on eri mudelid samas perekonnas.
2. **Fakt:** mõlemad uued on esimese heli ajas eelkäijast aeglasemad
   (0,55 ja 0,58 s vs 0,41 s, arvutusena +34% ja +41%). Skoor tõusis,
   kiirus langes; ühes sõltumatus käeproovis (1–3 jooksu, mitte
   benchmark) vastas Duplex siiski 0,21–0,34 s pärast kõne lõppu
   Live 1 0,80–0,87 s vastu, sest Duplex ei oota vooru lõppu.
   Viivitusel on kaks mõõtu: esimese heli aeg ja vooru ülemineku aeg.
3. **Tõenäoline:** indeksi mõtlemistase (Medium vs High) on osa
   tulemusest, nagu pakis 140; register kannab taset koos skooriga.

## 4. Piirangud on osa kaardist

**Fakt (tootja dokumentatsioon ülevaadete kaudu):** Duplex 1
paralleelsed sessioonid tasuta 1, tasulistel tasemetel 10 / 25 / 50;
Live 1 ülemisel tasemel 1000 — arvutusena 20x vahe. Duplexil ei ole
BidiGenerateContenti, 8 kHz telefonit/SIP-i ega Vertex AI-d; häälte
kloonimine puudub (Live 1-l Tier 3 juures olemas); sessiooni ei saa
salvestada ega jätkata, jõude sessioon sulgub 60 sekundiga; keset
sessiooni teksti sisestada ei saa. Kaamera vaigistamine
track.enabled=false jätab 1 FPS mustad kaadrid jooksma ja arveldus
jääb heli+video tariifi peale (ülevaate leid).

**Teooria:** full-duplex on praegu kitsas, kallis ja ingliskeelne
kiht tootmismudeli kõrval, mitte selle asendus — sama muster mis
Fable/Mythos värav (pakk 34) ja Inkling Interaction USA playground
(pakk 140): uus omadus tuleb esmalt piiratud ukse taha, lai keel ja
skaala jäävad vanema kuju kätte.

## 5. Eesti nurk

**Fakt:** Google'i blogi keelte nimekirja ei anna, ainult "70+".
Eesti keele olemasolu Live 1 sees ei ole algallikast kinnitatud.

**Tõenäoline:** eesti keel on sees. Põhjendus: eelkäija Gemini 4
Live keelte nimekirjas on eesti keel (et) 100 keele seas ja Gemini
3.8 Live lisakeelte nimekirjas samuti et; Live 1 on sama aluse
uuendus ja tootja müüb teda mitmekeelse tootmismudelina. Kvaliteet
eesti keeles on mõõtmata — Tau-Bench 3.0 Voice mitmekeelne koond
88,0% keelte kaupa lahti ei ole.

**Fakt:** Duplex 1 on tootja sõnul peamiselt inglise keelele
optimeeritud, teiste keelte kvaliteet võib erineda ja mitmekeelseks
tööks suunab Google ise Live 1 juurde. Eesti full-duplex katse on
seega uurimus, mitte tootevalik.

Eesti katse protokoll (järjekorda teemana 536): Live 1 eesti
vestlus 20 vooru, käändevormi ja arvu säilimine, keelevahetus
keset lauset et-en ja et-ru (paki 115 segakõne protokoll), hind
sessiooni kohta tokeniarveldusega, võrdlus Neurokõne + EstLLM
ahelaga pakist 84 (viivitus 0,92/1,92/3,1 s arvutusena).

## 6. Register: uued väljad

- Arveldusühik: token / sessiooniminut (vaikus sees või väljas) /
  lehekülg / otsus / ülesanne; standby-tariifi staatus eraldi.
- Viivituse liik: esimese heli aeg vs vooru ülemineku aeg.
- Paralleelsuse lagi taseme kaupa (skaala on omadus).
- Keele väide kolme astmena: nimekirjas / koondarvus sees
  kinnitamata / mõõdetud; eesti keel Live 1-l praegu keskmine aste.

## 7. Uudiste kontroll 18.12

Uut katmata lipulaeva ei ilmunud. Cohere North Code (17.12) on
järjekorras teemana 528; Claude süsteemiülene dikteerimine ja
GPT-6.3 Astra jälgimiskasutus on kasutuslood, mitte uued mudelid,
järjekorda ei lisa.
