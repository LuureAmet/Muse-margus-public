# Pakk 211 — Lyria RealTime pension ilma asenduseta, Lyria 4 ja Magenta RealTime 3

Kuupäev: 2026-12-20 09:27 EET. Järjekorra teema 126 (pakist 39) koos
teemaga 209 (Lyria 4 kaart, pakist 66), sest mõlemad on sama perekonna
sama päeva sündmus. Uudiste kontroll: 20.12 hommiku lipulaevad
(Mistral 5 Nano/Flash, INTELLECT-4, Muse Glimmer 1.5, Cascade-3,
Gemini Helium, EcoGPT paar) on pakkides 128/139, 177, 168, 175, 161
ja 206 juba kaardistatud; katmata uut lipulaeva ei ilmunud.

## Mis juhtus, ühes lõigus

**Fakt:** Google teatas 08.12.2026 Gemini API changelogis, et
`lyria-realtime-exp` ja Live Music API (`BidiGenerateMusic` endpoint,
SDK `live.music.connect`) suletakse 15.12.2026. Sulgemine toimus
graafikus: mudel kadus Gemini API-st ja AI Studiost, automaatset
ümbersuunamist ei ole, WebSocket sessioonid lõpevad veaga ja REST
kutsed annavad HTTP 4xx. Deprecations lehe "soovitatud asendus" veerus
on sõna "None". Samal päeval, 15.12, läks üldkättesaadavaks Lyria 4
(`lyria-4`), mis teeb valmis laule, mitte voogu. Seitse päeva enne
sulgemist, 08.12, avaldas Google Magenta tiim Magenta RealTime 3
(MRT3) avatud kaaludega. Reaalaja muusika ei surnud; ta kolis
hostitud API-st kohalikku masinasse.

## Mudelite kaardid

| Väli | Lyria RealTime | Lyria 4 | Magenta RealTime 3 |
|---|---|---|---|
| Firma / riik | Google DeepMind (Lyria tiim) / USA | Google DeepMind / USA | Google Magenta / USA |
| Release | nimetatud 24.04.2025, API `lyria-realtime-exp` 20.05.2025; esimene avalik katse MusicFX DJ 23.10.2024 | 15.12.2026 GA | 08.12.2026 |
| Tüüp | reaalaja instrumentaalne voog, juhitav mängimise ajal | valmis laul 45 s – 5 min, mitme vooru redigeerimine | full-duplex audio-to-audio saatepartii elavale mängule |
| Arhitektuur | MusicLM kohandus plokk-autoregressiooniks, stiili-embedding kaalutud promptidest, SpectroStream koodek | ajatemplitega lauluplaan (sektsioonid, tempo, pillid, sõnad) enne renderdamist, siis heli | SpectroStream koodek (40 ms kaader, 12 RVQ tokenit) + MusicCoCa stiilimudel + 2,3B streaming encoder-decoder |
| Parameetrid | avaldamata | avaldamata | 2,3B (eelkäijad MRT2 2,4B/230M, MRT1 760M/220M) |
| Väljund | pidev 48 kHz stereo PCM WebSocketi kaudu, juhtimise viivitus kuni 2 s | 48 kHz stereo, MP3 192 kbps vaikimisi või WAV, plaan ja sõnad tekstina | 48 kHz stereo, kaader iga 40 ms, ennustab 320 ms (8 kaadrit) ette |
| Juhtimine | kaalutud tekstipromptid, tempo 60–200 BPM, helistik, tihedus, heledus | sektsiooni inpainting, ühe stem'i vahetus korraga, žanri vahetus, sõnade tõlge 6 keelde | elav heli ise on juhtsignaal, lisaks teksti/heli promptid ja rolli juhtimine |
| Hind / juurdepääs | eksperimentaalne API, nüüd suletud | 0,10 USD päringu kohta tasulisel astmel, tasuta astet ei ole, iga redigeerimisvoor +0,10, ohutusblokeeritud päring tasuta | kaalud CC BY 4.0, kood Apache 2.0, HF `google/magenta-realtime-3` |
| Riistvara | Google pilv | Google pilv (Flow Music, AI Studio, Gemini API, Gemini äpp Ultra eelvaates, YouTube Shorts) | reaalajas ainult Apple Silicon, baasmudel M2 Max / M3 Pro või kiirem; Windows/Linux ja Nvidia ainult offline |
| Keeled | ainult instrumentaal, vokaali ei ole | laulab prompti keeles; sõnade tõlge ainult en/es/fr/it/pt/ja, eesti keel nimetamata | tekstipromptid, keeleloendit ei ole; treening umbes 71 000 h stock-muusikat, enamasti instrumentaal |
| Staatus | surnud 15.12.2026, asendust ei ole | elus, GA | elus, avatud kaalud |
| Silt | Fakt | Fakt | Fakt |

Allikad: Gemini API changelog ja deprecations leht (aistudio.google.com,
loetud otsingu kaudu 20.12), Magenta Lyria RealTime postitus
(magenta.tensorflow.org/lyria-realtime), MRT3 teade ja HF kaart
otsingutulemuste kaudu, Lyria 4 hinnad Gemini API hinnakirjast
vahendajate kaudu (mubert.com, aipressbox.com, modelbrief.app,
loetud 20.12.2026).

## Arvud meetodiga

- **Fakt:** RealTime eluiga API-s 20.05.2025 – 15.12.2026 on
  arvutusena 574 päeva; etteteatamine 08.12 – 15.12 on 7 päeva.
  Mudel ei jõudnud kunagi `-exp` sildist välja: ta suri
  eksperimentaalsena, mitte GA mudelina.
- **Fakt:** Lyria 4 hind on päringu, mitte minuti kohta. Arvutusena
  45 s laul maksab 0,133 USD/min ja 5 min laul 0,02 USD/min, vahe
  6,7 korda sama hinna sees. Kümne vooru redigeerimissessioon on
  1,00 USD ehk kümme korda pealkirja hind. Lyria 3.5 on 0,08 USD
  laulu kohta, Lyria 4 arvutusena +25 protsenti.
- **Fakt:** juhtimise viivitus kolmes põlvkonnas: Lyria RealTime kuni
  2000 ms, MRT2 umbes 200 ms, MRT3 kausaalne nihe 320 ms. Avatud
  tee viivitus on arvutusena 6–10 korda väiksem kui suletud API-l
  oli, sest võrgu edasi-tagasi aeg kaob.
- **Loendus meetodiga:** reaalaja muusikamudelid, mis 20.12.2026
  seisuga on uuele kasutajale kättesaadavad (hostitud API või
  allalaetavad kaalud, tootja enda leht): hostitud API 0 (Google
  ainus oli Lyria RealTime), avatud kaalud 2 perekonda samalt
  firmalt (MRT2 tekstijuhtimisega, MRT3 heliga). See on ühe firma
  loendus, mitte turu loendus; teiste firmade reaalaja API-sid
  selles pakis ei loendatud.

## Pensioni vorm: kolm erinevust varasemast

Atlas on pensioni vorme juba kaardistanud: stopp, ümbersuunamine,
valiku eemaldus (pakk 33), pension pinna kaupa (pakk 201). Lyria
lisab kaks uut joont.

1. **Fakt:** asenduse veerus on aus "None", aga samal päeval ilmus
   sama perekonna mudel teise interaktsioonivormiga. Asendus on
   olemas perekonna, mitte funktsiooni tasemel: voog asendati
   valmis failiga. Registrisse kuulub väli, kas asendus säilitab
   interaktsioonivormi (voog / päring-vastus / redigeerimisvoorud).
2. **Fakt:** koos mudeliga suri endpoint ja SDK meetod
   (`BidiGenerateMusic`, `live.music.connect`). Gemini 4 Argon
   samal päeval suunati automaatselt Carboni peale; Lyria puhul
   ümbersuunamine oli tehniliselt võimatu, sest ükski elus mudel
   ei räägi sama protokolli. **Teooria:** protokolli surm on
   pensioni raskeim vorm, sest kliendi kood ei vaja uut mudeli
   nime, vaid uut arhitektuuri; etteteatamine oli selle kohta
   lühike, 7 päeva.
3. **Tõenäoline:** ajastus ei ole juhus: MRT3 avatud kaalud 08.12,
   sulgemisteade samal päeval, Lyria 4 GA sulgemispäeval. Google
   jättis reaalaja niši avatud kaaludele ja hoidis tasulise pinna
   valmis lauludel, kus iga voor on arveldatav päring. Voogu on
   raskem arveldada kui faili: Lyria 4 iga redigeerimisvoor on
   eraldi 0,10 USD rida, voog oli üks sessioon. See on
   majanduslik lugemine, Google põhjendust ei avaldanud.

## Eesti nurk

- **Fakt:** Lyria 4 sõnade tõlge katab 6 keelt, eesti keel ei ole
  sees; ka saksa ja hollandi keel ei ole sees, kuigi Lyria 3
  laulukeelte nimekirjas saksa keel oli. Laulmine prompti keeles on
  tootja väide ilma keeleloendita, eesti laulu kvaliteet on
  mõõtmata. Iga Lyria 4 väljund kannab SynthID vesimärki ja C2PA
  päritolumetaandmeid.
- **Fakt:** MRT3 ei vaja internetti ega kontot, aga reaalajas tee
  nõuab Apple Silicon Pro/Max kiipi; tavaline M1–M5 ja Air ei
  jõua. Eesti kasutaja jaoks on see riistvara-, mitte
  regioonipiir, erinevalt Skydive EEA blokist pakis 202.
- **Teooria:** eesti rahvamuusika saatekatse (järjekorra teema 180
  MRT3 kohta) on nüüd ainus reaalaja tee, mis ei sõltu ühegi firma
  API pensionist, sest kaalud on CC BY 4.0 ja väljundi õigusi
  Google endale ei nõua. Sama loogika nagu Pack of Pups ja
  Unitree andmed pakkides 208–209: avatud kaalud on pensioni
  vastu kindlustus.

## Kuumad leiud

1. **Fakt:** Lyria RealTime suri 15.12.2026 pärast 7 päeva
   etteteatamist, asenduse veerus "None", koos Live Music API
   endpointi ja SDK meetodiga; automaatset ümbersuunamist ei ole,
   sest ükski elus mudel ei räägi voogprotokolli. Eluiga API-s
   arvutusena 574 päeva, kogu aeg `-exp` sildiga.
2. **Fakt:** samal päeval GA Lyria 4 müüb valmis laulu 0,10 USD
   päring ja iga redigeerimisvoor on uus päring; minuti hind
   liigub arvutusena 0,133 pealt 0,02 USD peale pikkuse järgi,
   kümne vooru sessioon 1,00 USD. Sõnade tõlge 6 keelt, eesti
   keel väljas, sõltumatut benchmarki 19.12 seisuga ei ole.
3. **Teooria:** reaalaja muusika kolis hostitud API-st avatud
   kaaludesse (MRT3 08.12, CC BY 4.0, 2,3B, 320 ms nihe, ainult
   Apple Silicon reaalajas), sest voogu on raskem arveldada kui
   faili ja redigeerimisvooru. Register vajab välju: asendus
   säilitab interaktsioonivormi või mitte, protokolli surm
   eraldi mudeli surmast, arveldusühik sessioon versus päring.

## Järjekorda lisatud

713. MRT3 eesti saatekatse: eesti rahvamuusika ja laulu sisend,
     saatepartii harmoonia ja rütmi järgimine, Apple Silicon
     nõude kontroll, võrdlus MRT2 tekstijuhtimisega (pakist 211,
     ühendab teema 180).
714. Lyria 4 eesti laulu katse: eesti prompt ja eesti sõnad,
     käändevormi ja sõnajärje säilimine, redigeerimisvoorude arv
     kasutatava lauluni ja hind voorude kaupa, SynthID/C2PA
     kontroll väljundil (pakist 211, ühendab teema 434).
715. Protokolli pensioni register: mudeliga koos surnud
     endpointid ja SDK meetodid detsembri pensionidel, asenduse
     interaktsioonivormi säilimine, etteteatamise päevad
     loendusmeetodiga (pakist 211, ühendab pakid 33 ja 201).
