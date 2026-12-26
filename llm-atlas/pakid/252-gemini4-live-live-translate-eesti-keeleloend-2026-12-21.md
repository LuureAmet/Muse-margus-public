# Pakk 252 — Gemini 4 Live ja Live Translate: eesti keel sees, lipulaeva elu 15 päeva

Kuupäev: 2026-12-21 16:12 EET. Järjekorra teema 145
(Gemini 4 Live keeleloend eesti keele vastu, pakist 45;
Skydive osa tehtud pakis 202). Kaks 02.12.2026 release'i,
mida atlas polnud kaardistanud: vestlusmudel ja
tõlkemudel. Järglane Gemini Live 1 ilmus 17.12 (pakk
153), seega oli 4 Live lipulaev arvutusena 15 päeva.
Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | Gemini 4 Live | Gemini 4 Live Translate |
|---|---|---|
| Tegija / riik | Google DeepMind, USA | Google DeepMind, USA |
| Release | 02.12.2026, `gemini-4-live` | 02.12.2026, `gemini-4-live-translate` |
| Tüüp | reaalaja häälevestlus, heli+pilt+video+tekst sisse, heli+tekst välja | kõne-kõnesse tõlge voona, ainult heli sisse |
| Kontekst | 128K sisse (131 072), 64K välja | mudelikaart 128K/64K, mudelite leht 16K/32K — lahknevus |
| Parameetrid | avaldamata; kaart: Gemini 3 Pro põhi + Gemini 4 Hydrogen võimed | avaldamata, sama pere |
| Juurdepääs | kinnine API + Gemini äpp, Search Live, Antigravity; kaale ei ole | kinnine API + Translate äpp, Meet, prillid USA/Korea |
| Hind | heli 3,00 / 12,00 USD 1M tokenit (0,005 + 0,018 USD/min), tekst 0,75 / 4,50 | heli 3,50 / 21,00 USD 1M tokenit, kokku umbes 0,0368 USD/min |
| Keeled | 70+ nimetatud, eesti keel nimekirjas sees | 70+ nimetatud, API nimekiri 78 kirjet, eesti keel sees |
| Huvitav omadus | üks endpoint kiire dialoogi ja taustamõtlemise jaoks, `thinking_level` valib | ei oota pause, kajavähendus, hääle kopeerimine või 2000+ eelseadistatud häält |
| Staatus | eelkäija 17.12 järel, API elus; esimese heli aeg 0,39 s tootja, 0,41 s AA tabelis (pakk 153) | elus; alguse ooteaeg üle 3 s pealt alla 2 s, tootja mõõtmine |

Allikad: https://storage.googleapis.com/deepmind-media/Model-Cards/Gemini-4-Audio-Model-Card.pdf
ja https://aitamer.news/posts/gemini-4-live-and-live-translate-realtime-voice-models/
ja https://www.trustthebench.com/news/gemini-4-live-translate-launch
ja https://pre.trtc.io/blog/details/gemini-4-live-translate-guide
ja https://aistudio.google.com/docs/live-api?hl=en
(kõik loetud 2026-12-21).

## 1. Eesti keel: sees kolmel pinnal, mõõdetud nullil

**Fakt:** eesti keel on sees kõigis kolmes loendis, mis
kontrolliti: Live API tõlke 78 kirje nimekirjas (koos
läti ja leedu keelega Kesk-/Ida-Euroopa plokis),
konversatsioonimudeli keeleloendis (`et`) ja
kolmanda osapoole Tõlk platvormi 81 keele loendis, kus
Gemini Live Translate on nimetatud laiemaks loendiks
ja eesti keel on sees koos läti/leeduga. Pakis 153 oli
eesti keel Live 1 puhul "70+ sees tõenäoline
kinnitamata"; eelkäija puhul on see nüüd nimekirjaga
kinnitatud.

**Fakt:** keeleloend sõltub pinnast: API 78 kirjet,
Translate mobiiliäpp 73, Google Meet 63. Üks mudel,
kolm loendit. "70+ keelt" on seega pinna, mitte
mudeli omadus. Eesti keele kohta Meet pinna loendit
ei kontrollitud — auk.

**Fakt:** kvaliteedinumber eesti keele kohta puudub
kõigil pindadel. Tootja tõlkekatse oli 1500
kõnesegmenti 12 keelepaari peal, arvutusena 125
segmenti paari kohta; eesti paar nende seas
nimetamata. Nimekirjas olemine ja mõõdetud kvaliteet
on eri väljad — sama muster nagu pakkides 87 ja 159.

## 2. Paaride arvutus ei klapi 70 keelega

**Fakt:** tootja väide on "üle 70 keele, 4900+
keelepaari". Arvutusena: 70 keelt annab suunatud
paare 70 x 69 = 4830, mis on alla 4900. Väide peab
paika alles 71 keele juures (71 x 70 = 4970) või kui
loetakse ka samakeelsed paarid (70 x 70 = 4900
täpselt). API nimekirja 78 kirjet annaks arvutusena
78 x 77 = 6006 suunatud paari. Seega on 4900
turundusarv, mis ei tule ühestki avaldatud
nimekirjast: ei 70, 73, 78 ega 81 kirje loendus ei
anna 4900 suunatud paari ilma lisatingimuseta.

**Teooria:** paaride arv loetakse tõenäoliselt
ruuduna (keeled x keeled) või vanema nimekirja
pealt. Register vajab keelepaari välja juurde
loendusmeetodit: suunatud või ruut, milline pind,
milline kuupäev. Sama reegel nagu mudelite
loendusel pakis 11.

## 3. Konteksti lahknevus ja hind tunni kohta

**Fakt:** Live Translate konteksti kohta on Google'i
enda materjalis kaks arvu: mudelikaart ütleb kuni
128K sisse ja 64K välja nagu vestlusmudelil,
mudelite leht ja API dokumendid ütlevad 16 384
sisse ja 32 768 välja. Vahe on arvutusena 8x
sisendil. Kolmandad kataloogid salvestavad 16K.
Kumb kehtib tegelikus sessioonis, on kontrollimata;
sessiooni pikkuse lagi on dokumenteeritud 60
minutit.

**Fakt:** hind ei muutunud eelkäija vastu: Live heli
3,00/12,00 USD 1M tokenit on sama mis Gemini 3.8
Live. Arvutusena maksab täisduplex vestlusminut
0,005 + 0,018 = 0,023 USD ehk 1,38 USD tunnis;
tõlkeminut 0,0368 USD ehk 2,21 USD tunnis. Tõlge on
arvutusena 1,6x vestluse hind, kuigi tõlkemudel
teeb üht ülesannet ja vestlusmudel mõtleb, kutsub
tööriistu ja näeb videot. Väljundtoken on tõlkel
kallim (21,00 vastu 12,00), sest väljund on
katkematu kõnevoog.

## 4. Üks endpoint, kaks kiirust; eluiga 15 päeva

**Fakt:** Gemini 4 Live ühendas ühe endpointi alla
kaks eelkäijat: kiire dialoogi (`gemini-3.8-live`) ja
pikalt mõtleva variandi (`gemini-3.8-live-extended-
thinking`). `thinking_level` valib: MINIMAL on
madalaima viivitusega vaikimisi, LOW/MEDIUM/HIGH
annab taustamõtlemise kõneliste vahekommentaaridega.
Esimese heli aeg 0,39 s tootja väitel, üle 3x kiirem
kui 3.8 Live üle sekundi; AA tabelis 0,41 s (pakk
153), järglased Live 1 ja Duplex 1 on aeglasemad
(0,55/0,58 s). Kiireim mudel peres on seega
eelkäija, mitte lipulaev.

**Fakt:** hääli on arendajale üle 2000 eelseadistatud,
kohandatud hääle kopeerimine ainult Tier 3 API
projektidele kõnelise nõusoleku kontrolliga.
Gemini äpis on kohaliku aktsendiga hääled kuuest
riigist (USA, Ühendkuningriik, India, Indoneesia,
Lõuna-Korea, Brasiilia); eesti aktsendiga häält ei
ole. 2000 häält API-s ja 6 aktsendiriiki äpis on
sama pinna-jaotuse muster nagu keeleloendid.

**Teooria:** 15-päevane lipulaeva elu (02.12 kuni
17.12) koos muutmata hinnaga tähendab, et Live
liin liigub nüüd nädalate, mitte kvartalite rütmis
ja hind ei ole enam signaal põlvkonnast. Register
vajab mudelile lipulaeva eluea välja (release kuni
järglase release) ja pinna välja iga keele/hääle
loendi juurde. Eesti nurk: eesti keel on API-s
sees ja hinnastatud nagu iga teine, aga ühtegi
eesti mõõtmist, aktsendihäält ega Meet kinnitust ei
ole — järjekorda eesti tõlkekatse protokoll.

Loendus: 2 katmata mudelit, kaalud väljas 0/2,
eesti keel nimekirjas 2/2, eesti mõõtmine 0/2,
sõltumatu skoor 0/2 (AA esimese heli aeg on ainus
sõltumatu number). Uudised: ülejäänud 20.–21.12
lipulaevad pakkides 140–251, Grok 4.8 ikka
ilmumata.
