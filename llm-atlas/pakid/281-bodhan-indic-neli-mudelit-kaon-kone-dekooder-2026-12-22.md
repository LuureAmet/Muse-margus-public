# Pakk 281 — Bodhan AI neli India keelemudelit ja Kaoni kõne-dekooder

Kuupäev: 2026-12-22 13:57 EET. Uudiste kontroll: 22.12 teated.
Katmata asjad: Bodhan AI neli mudelit (Hindu BusinessLine
22.12 esitab väljalaskena, artefaktid septembrist) ja Kaon
(stealthist väljas 09.12, atlases seni puudus). Mõlemad on
keele taristu, aga vastassuunas: Bodhan toob keele riigi
haridussüsteemi sisse avaliku hüvena, Kaon loeb kõnet
enne, kui see hääleks saab. Grok 4.8 ikka ilmumata, nädal
21.–27.12 käib.

## 1. Bodhan AI — neli mudelit, kolm kuupäeva

**Fakt:** Bodhan AI on IIT Madrase juures tegutsev
haridus-AI tippkeskus (India haridusministeeriumi toetus),
partner AI4Bharat. Neli mudelit: Indic-Transcribe (kõne
tekstiks), Indic-Speak (tekst kõneks), Indic-Translate
(tõlge) ja Indic-OCR (dokumendi lugemine). Need on Bharat
EduAI Stacki osa: suveräänne digitaalne avalik taristu
mitmekeelsele haridusele, avatud kaalud pluss hostitud API.

**Fakt:** kuupäevad kihiti, nagu pakis 276 A2Mamba juures.
Mudelid ilmusid 05.09.2026 (Deccan Chronicle, Careers360
04.09), hinnakiri avalikustati 30.11.2026 (Analytics India
Magazine, AI Post India), Hindu BusinessLine 22.12.2026
kirjutab "launches" — arvutusena 108 päeva pärast
artefaktide ilmumist. Register vajab iga vormi kuupäeva:
kaalud, hinnakiri, pressiteade on kolm eri sündmust.

| Mudel | Ülesanne | Baas / arhitektuur | Keeled | API hind |
|---|---|---|---|---|
| Indic-Transcribe Core/Flex | ASR | NVIDIA Canary 1.2B (canary-1b-v2 arhitektuur) | Core 25, Flex 27 India keelt | 0,10 ₹/min |
| Indic-Speak | TTS | Llama 3.2 3B + SNAC + Vocos, Orpheus mootor, 45 häält, 24 kHz | 22 India keelt + inglise | 6 ₹/10 000 märki |
| Indic-Translate | tõlge | Gemma 4 E4B IT fine-tune, 4B efektiivne, 32K kontekst | inglise + 22 põhiseaduslikku keelt, 44 suunda | 0,20 ₹/10 000 väljundtokenit |
| Indic-OCR | dokumendi-OCR | 33M paigutusparser (PP-DocLayoutV3) + 0,8B Qwen3.5 blokk-OCR, Paddle harness | trükk 22 + inglise, käekiri inglise + 12 | 0,20 ₹/pilt |

Allikad: mudelikaardid AI Post India 30.11 kajastuses,
Analytics Vidhya septembri ülevaade, Hindu BusinessLine
22.12. Keeleloendus lahkneb allikati: ASR 25/26/27,
OCR 22/23, TTS 22/23 — loendusmeetod (põhiseaduslikud
keeled versus kaardil loetletud) tuleb arvu kõrvale.

**Fakt:** hinnad ruupiates, arvutusena teisendatuna:
Transcribe 6 ₹ tund heli; Translate 20 ₹ miljon
väljundtokenit; Speak 600 ₹ miljon märki; OCR 0,20 ₹
lehekülg. Uus konto saab 10 ₹ krediiti. Koolid, õpetajad
ja lapsed kasutuskohas ei maksa (Bodhani enda kirjeldus);
maksab API klient. Andhra Pradeshi piloot: Bodh Tutor
6.–12. klass, üle 100 kooli enne osariigi laiendust,
SCERT õpikute peal, siht vähemalt 98 protsenti õppekava
täpsust — siht, mitte mõõdetud tulemus.

**Fakt:** piirid kaardil ausalt väljas: Transcribe
lükkab üle 45 s heli ühe läbimisega tagasi (API
dokumentatsioon ütleb 30 s — lahknevus), voogedastust
veel ei ole ja see on arenduses, OCR käekiri on kaardi
sõnul "still a work in progress", OCR API võtab ühe
PNG/JPEG pildi korraga, PDF-i ega partiid ei ole.
Core repo on avalik, aga failideni jõudmiseks tuleb
tingimustega nõustuda (gated). Translate litsents on
Indic Open Model License v1.0 — oma litsents, tekst
selles runis lugemata.

**Fakt:** päritoluahel on neljast mudelist neli eri
välismaist baasi: NVIDIA Canary, Meta Llama 3.2,
Google Gemma 4, Alibaba Qwen3.5. Suveräänsus on siin
andmete, keelte, hostimise ja hinna kiht, mitte baasi
kiht. Nemotron/NeMo/TensorRT-LLM/vLLM on treeningu ja
serveerimise taristu NVIDIA pealt.

**Teooria:** Bodhan on suveräänse mudeli kuuekihilise
registri (pakk 18) puhas näide, kus kihid lahknevad:
keel ja andmed India omad, baasid imporditud, hostimine
suveräänne, hind avaliku hüve tasemel, litsents oma.
Eesti peegel: sama vorm oleks EstLLM-i kõrval neli
väikest spetsialisti (ASR/TTS/tõlge/OCR) ühe hinnakirja
ja ühe API-ga — Eestis on need tükid olemas (TalTech
ASR, Neurokõne, TartuNLP tõlge), aga ühtset avalikku
hinnakirja ega ühtset väravat ei ole. Eesti keel
Bodhani mudelitel puudub, 0/4.

## 2. Kaon — kõne enne häält, 265 miljonit enne katset

**Fakt:** Kaon (San Francisco) tuli stealthist välja
09.12.2026, kaasasutajad UCSF-i neurokirurgia juht
Eddie Chang ja Medtronicu/Verily insener Peng Cong.
Kaasatud 265 miljonit USD kokku, juhtinvestorid a16z ja
UC Investments, lisaks Cerberus, Radical Ventures,
Blue Owl, Inteli juht Lip-Bu Tan. Voorude jaotust ega
väärtust ei avaldata. Varem tegutses nime all Echo
Neurotechnologies; oktoobris 2026 anti patent
neuronaalselt dekodeeritud teksti parandamise
kasutajaliidesele.

**Fakt:** toode on täielikult implanteeritav juhtmevaba
kõneprotees: elektroodid ajukoore pinnal (ECoG, kude
ei läbista), oma AI mudelid dekodeerivad kavandatud
kõnet ajutegevusest. Väide: väljendusrikas suhtlus
ilma iga uue kasutaja ulatusliku treeninguta — see on
disainieesmärk, mitte mõõdetud tulemus. Esimesed
kliinilised uuringud 2027, regulaatori loal; ühtegi
katset veel alustatud ei ole.

**Fakt:** teaduslik sugupuu on Chang'i UCSF labor ja
BRAVO uuring (alates 2019): 2021 esimesed terved sõnad
halvatusega inimese ajutegevusest, 2023 avatar (Ann),
2024 kakskeelne dekodeerimine, 2025 peaaegu reaalajas
oma hääle süntees, 2026-09 kõne ja žestide koos
dekodeerimine. Mudeli kaart on tühi: parameetreid,
arhitektuuri, keeli, viga (WER) ega kaale ei avaldata —
265 miljonit on hind enne ühtegi avalikku mudelinumbrit.
Võrdlus: Merge Labs alustas 2026. aastat 252 miljoni
USD-ga; Kaon lõpetab aasta 265 miljoniga. Mõlemad
ostavad sama asja: dekodeerimismudelit, mis üldistub
üle ajude, mitte üht seadet.

**Teooria:** Kaon on keelemudeli piirjuhtum, kus
sisend ei ole tekst ega heli, vaid kõnemotoorika
signaal enne artikulatsiooni. Atlase kaardile kuulub
sisendi liik oma väljana (tekst / heli / pilt / tabel /
neuraalsignaal), sest sama "kõnetuvastus" tähendab
Bodhani 0,10 ₹/min API-d ja Kaoni implantaati — hind
ja risk erinevad suurusjärkudes, ülesanne on üks.
Eesti keel Kaoni materjalis nimetamata.

## Loendus ja järjekord

Loendus: 2 katmata asja, uusi keelemudeleid 4 (Bodhan,
septembrist) + 1 dekooder ilma kaardita, kaalud avatud
4/5 gated tingimusega, API 4/5, sõltumatu skoor 0/2,
eesti keel 0/2. Uudised: Grok 4.8 ikka ilmumata.

Järjekorda: 931 Bodhani litsents ja sõltumatu skoor,
932 Eesti neli spetsialisti ühe hinnakirjaga,
933 Kaoni mudelikaart ja sisendi liik registrisse.

## Allikad

- Hindu BusinessLine 22.12.2026:
  https://www.thehindubusinessline.com/info-tech/bodhan-ai-launches-four-foundational-models-to-strengthen-ai-infrastructure-for-education/article71844501.ece
- AI Post India 30.11.2026 (hinnakiri, kaardid):
  https://aipost.in/news/bodhan-ai-iit-madras-open-models-education-dpi/
- Analytics Vidhya, september 2026 (arhitektuurid):
  https://www.analyticsvidhya.com/blog/2026/09/bodhan-ai-indic-models/
- Business Wire 09.12.2026 (Kaon algteade):
  https://www.businesswire.com/news/home/20261209592296/en/Kaon-Emerges-From-Stealth-With-%24265-Million-to-Decipher-the-Brains-Neural-Code
- MedTech Dive 10.12.2026:
  https://www.medtechdive.com/news/kaon-raises-265m-to-decode-brain-signals-and-restore-communication/876920/
- Inside BCI 11.12.2026 (Echo, patent, ECoG):
  https://insidebci.com/market/2026-12-11-kaon-eddie-chang-peng-cong-265-million-a16z-uc-investments-speech-implant
