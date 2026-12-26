# Pakk 264 — Voxtral 3.1: neli kõnemudelit, eesti keel kuulab aga ei räägi

Kuupäev: 2026-12-22 01:12 EET run. Teema: järjekorra ülemine (13, viimaste
uudiste kontroll). Katmata release 21.12.2026: Mistrali Voxtral 3.1.
Eelmised Voxtrali jäljed atlases: TalTech Voxtral-Mini-3B-2507-estonian
(pakk 84) ja LIVoice ahel (pakk 54). Voxtral 3 (oktoober 2026) eraldi
kaarti ei saanud, seega see pakk katab 3.1 koos 3.0 keeleloendiga.

## Lühidalt

**Fakt:** Mistral pani 21.12.2026 public preview'sse neli Voxtral 3.1
kõnemudelit sama hinnaga mis Voxtral 3 (20.10.2026): kaks faili-
transkriptsiooni, üks realtime-transkriptsioon, üks TTS. Kaalud kinni,
self-hostingut mudelimaatriksis ei ole, kuigi osa kajastusest väidab
vastupidist. Eesti keel on STT 54 keele loendis sees (et), TTS 39 keele
loendis väljas. Sõltumatut eesti mõõtmist ei ole.

## Kaardid

| Mudel | Firma / riik | Release | Tüüp | Parameetrid | Keeled | Hind | Juurdepääs |
|---|---|---|---|---|---|---|---|
| Voxtral Mini Transcribe 3.1 | Mistral AI, Prantsusmaa | 21.12.2026 preview | faili-STT + diariseerimine | avaldamata | 54, et sees | 0,0035 USD/min | kinnine API, AI Studio |
| Voxtral Small Transcribe 3.1 | Mistral AI | 21.12.2026 | faili-STT, täpsuse lipulaev | avaldamata (üks kajastus: 119B/7B aktiivne, kinnitamata) | 54, et sees | 0,004 USD/min | kinnine API |
| Voxtral Mini Transcribe Realtime 3.1 | Mistral AI | 21.12.2026 | voog-STT, alla 500 ms | avaldamata | 46 keelt/murret, et kinnitamata | 0,008 USD/min | kinnine API, WebSocket |
| Voxtral Mini TTS 3.1 | Mistral AI | 21.12.2026 | TTS + häälekloonimine | avaldamata | 39, et väljas; 43 preset-häält | 13 USD / 1M märki | kinnine API |

Kontekst STT-mudelitel 64K (65 536) teisejärgulise kokkuvõtte järgi.
API ID-d: `voxtral-mini-transcribe-3-1`, `voxtral-small-transcribe-3-1`,
`voxtral-mini-transcribe-realtime-3-1`, `voxtral-mini-tts-3-1`.

## Mis muutus 3.0 vastu

- **Fakt:** kandidaatkeelte sundimine: 2–5 keelekoodi (`languages`),
  ühe keele lukustamisega (`language`) vastastikku välistav. Kandidaat-
  loend lükkab tagasi hi/ur/pa/mr/gu — piirang on sundimise, mitte
  transkriptsiooni kohta; urdu STT-loendis üldse puudub, TTS-loendis on.
- **Fakt:** kantoni keel (yue) lisandus STT-sse ja TTS-i.
- **Fakt:** kõneleja referentsid (`speaker_references`, kuni 8 klippi
  ühe kokkuvõtte järgi) mõlemal failimudelil: tuntud kõneleja näide
  aitab silte panna.
- **Fakt:** failipiir 2 GB API kaudu, 1 GB AI Studios.
- **Fakt:** realtime sai `flush_now` käsu: klient nõuab ootel teksti
  välja teadaoleval piiril, selle asemel et viivitust lühendada.
- **Fakt:** TTS sai 7 uut preset-häält (kokku 43), pausimärgendid,
  väljendusrikkuse 1,0–4,0, foneemivihjed, `voice_locale` ainult
  professionaalselt kloonitud häältele; kloonimisreferents kuni 30 s.

## Eesti nurk

**Fakt (Mistrali keeledokumentatsioon, loetud 22.12):** STT 54 keele
tabelis on Estonian (et), Latvian (lv), Lithuanian (lt), Finnish (fi).
TTS 39 keele tabelis eesti ja leedu puuduvad, läti on sees ilma
preset-hääleta (kloonimine vajalik). Preset-hääled katavad 22/39 TTS
keelt. Realtime 46 keele/murde loendit eraldi ei avaldatud, eesti
kohta kinnitust ei ole.

**Fakt:** dokumentatsiooni keeleleht kannab ikka 3-0 mudeli-ID-sid
(`voxtral-mini-transcribe-3-0` jne), kuigi release on 3.1. Loendus
54/46/39 on sama mis 3.1 teates, seega loend tõenäoliselt kehtib
mõlemale, aga leht ise seda ei ütle.

**Tõenäoline:** eesti STT töötab kandidaatsundimisega ["et","ru","en"]
paremini kui automaatse tuvastusega segakõnes — see on täpselt paki 115
segakõne protokolli katse, tegemata. Hind arvutusena: 100 h eesti heli
Mini 21 USD, Small 24 USD, Realtime 48 USD nimekirjahinnaga.

**Teooria:** kuulamine ilma rääkimiseta on väikese keele muster
detsembris korduv (vrd Inworld STT ilma et, TTS et-EE sees, pakk 197 —
seal vastupidi). Register vajab STT ja TTS keeleloendi eraldi välju,
mitte ühte "keelte arv" välja perekonna kohta.

## Skoorid ja nende piirid

- **Fakt (tootja väide):** Small Transcribe 3.1 teeb 37 protsenti vähem
  vigu kui ElevenLabs Scribe v3 kõigis 21 testitud keeles, DavidAI
  benchmarkil kolmas. Kas eesti keel on 21 seas, avaldamata.
- **Fakt (tootja väide):** Mini TTS 3.1 kolmas Artificial Analysis
  Provider Voice Arenal, umbes kuuendik Eleven v4 hinnast (arvutusena
  kaudne võrdlushind umbes 78 USD / 1M märki).
- **Fakt:** 200 ms realtime-arv, mida osa kajastusest kordab, Mistrali
  avalikest 3.1 materjalidest ei kinnitu; mudelikaart ütleb alla 500 ms.
- Sõltumatut kordust ei ole. Parameetreid ei avaldatud; ühe kajastuse
  119B/7B Smalli kohta langeb kokku Mistral Small 4 mõõtudega ja võib
  olla segadus tekstimudeliga — kaardile ei lähe.

## Juurdepääsu vastuolud

- **Fakt:** Mistrali mudelivõrdlusmaatriks näitab kõigil neljal 3.1
  mudelil: avatud kaale ei ole, self-hostingut ei ole. Osa kajastusest
  väidab self-hosted enterprise juurutust — see tuleb oktoobri Voxtral 3
  teatest, 3.1 kohta kinnitamata.
- **Fakt:** EU ja US endpoint'id (`api.eu.mistral.ai`,
  `api.us.mistral.ai`) on dokumenteeritud, aga milline 3.1 mudel ja
  funktsioon millisel endpoint'il töötab, avaldamata; Mistral soovitab
  oma kontoga kontrollida.
- **Fakt:** zero data retention ei kehti public preview mudelitele,
  kuigi transkriptsiooni ja kõne marsruudid on üldiselt ZDR-kõlblikud.
  Preview staatus tühistab privaatsuslubaduse.
- **Fakt:** kuupäev lahkneb: teade 21.12, elutsükli tabelis ühes
  lugemises 16.12 versiooni release'ina, teises 21.12. Register vajab
  mõlemat kuupäeva eraldi välja (teade / aktiveerimine), nagu pakk 255
  release'i vormi välja puhul.

## Hinnavahed arvutusena

- Small on Mini vastu ainult +14,3 protsenti (0,004 vs 0,0035 USD/min):
  täpsuse lipulaev maksab peaaegu sama, valik on mõõtmise, mitte hinna
  küsimus. 10 000 min arhiiv: 35 vs 40 USD.
- Realtime on Mini vastu 2,29x ja Smalli vastu 2,0x: voog maksab
  kahekordselt, kuigi keeli on vähem (46 vs 54).
- TTS 13 USD / 1M märki: eesti keelt ei saa osta ka kloonimisega,
  sest keel ise loendist puudub.

## Loendus

1 katmata release, 4 mudelit, kaalud 0/4, avalik API 4/4 (preview),
sõltumatu skoor 0/4, eesti keel STT 2/2 kinnitatud loendis, realtime
kinnitamata, TTS 0/1. Uudised: ülejäänud 21.12 lipulaevad pakkides
253–263, Grok 4.8 ikka ilmumata; Tripo H3.5 (22.12, pilt-3D) ja
FuseMap (21.12) järjekorda.

## Allikad

- Mistrali keeledokumentatsioon: https://docs.mistral.ai/studio/audio/specs-and-limits/languages
- Mistrali elutsükkel: https://legal.mistral.ai/ai-governance/models/voxtral-3/
- Developers Codex juurdepääsu audit: https://developerscodex.com/voxtral-3-1/
- AI Atlas kirje: https://atlas.prashish.com/launches/mistral-voxtral-3-1
- Kajastus: https://www.employus.ai/en/academy/news/mistral-releases-voxtral-3-1-transcription-and-text-to-speech-models-in-public-preview
- TalTech eesti Voxtral: https://huggingface.co/TalTechNLP/Voxtral-Mini-3B-2507-estonian
